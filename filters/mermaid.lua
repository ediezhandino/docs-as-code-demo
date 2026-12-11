-- Renders ```mermaid code blocks to images with mermaid-cli (mmdc).
--
-- Environment variables:
--   DIAGRAM_DIR     folder where the images are written (default: build/diagrams)
--   DIAGRAM_HREF    path the output document uses to reach that folder
--                   (default: same as DIAGRAM_DIR)
--   DIAGRAM_FORMAT  svg or png (default: svg)
--
-- The alt text comes from the diagram's own accTitle line, so the same text
-- serves screen readers on GitHub and in the published output.

local dir = os.getenv("DIAGRAM_DIR") or "build/diagrams"
local href = os.getenv("DIAGRAM_HREF") or dir
local fmt = os.getenv("DIAGRAM_FORMAT") or "svg"
local mmdc = os.getenv("MMDC") or "node_modules/.bin/mmdc"

local function file_exists(path)
  local f = io.open(path, "r")
  if f then f:close() return true end
  return false
end

function CodeBlock(block)
  if not block.classes:includes("mermaid") then
    return nil
  end

  local name = pandoc.sha1(block.text)
  local image = dir .. "/" .. name .. "." .. fmt

  if not file_exists(image) then
    os.execute("mkdir -p '" .. dir .. "'")
    pandoc.system.with_temporary_directory("mermaid", function(tmp)
      local source = tmp .. "/diagram.mmd"
      local f = assert(io.open(source, "w"))
      f:write(block.text)
      f:close()
      local args = { "-i", source, "-o", image, "-b", "white",
                     "-p", "puppeteer-config.json" }
      if fmt == "png" then
        table.insert(args, "-s")
        table.insert(args, "2")
      end
      pandoc.pipe(mmdc, args, "")
    end)
  end

  local alt = block.text:match("accTitle:%s*([^\n]+)") or "Diagram"
  local img = pandoc.Image({ pandoc.Str(alt) }, href .. "/" .. name .. "." .. fmt)
  return pandoc.Para({ img })
end
