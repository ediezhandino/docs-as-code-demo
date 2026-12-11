-- Keeps links working in every output.
--
-- In the HTML site, links to other Markdown pages point to the matching
-- .html page, and links to the OpenAPI file point to the API reference.
-- In the handbook (HANDBOOK=1), links between pages become plain text,
-- because all the pages are in the same document.
-- Each HTML page also takes its browser title from its first heading.

local handbook = os.getenv("HANDBOOK") == "1"

function Link(link)
  if link.target:match("^%a+:") then
    return nil
  end
  if handbook then
    return link.content
  end
  if link.target:match("%.ya?ml$") then
    link.target = "api.html"
  else
    link.target = (link.target:gsub("%.md$", ".html"):gsub("%.md#", ".html#"))
  end
  return link
end

function Pandoc(doc)
  if not doc.meta.title and not doc.meta.pagetitle then
    for _, block in ipairs(doc.blocks) do
      if block.t == "Header" and block.level == 1 then
        doc.meta.pagetitle = pandoc.utils.stringify(block.content)
        break
      end
    end
  end
  return doc
end
