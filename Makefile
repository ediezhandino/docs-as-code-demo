# Build the documentation site, the API reference and the handbook.
#   make lint      check Markdown and the OpenAPI file
#   make all       build everything into build/site
#   make clean     remove build output

DOCS    := docs/index.md docs/instant-payment-flow.md docs/recall.md docs/release-notes.md
API     := api/instant-payments.yaml
SITE    := build/site
FILTERS := --lua-filter=filters/mermaid.lua --lua-filter=filters/links.lua

.PHONY: all site api handbook lint clean

all: site api handbook

site: $(DOCS) assets/style.css assets/nav.html
	mkdir -p $(SITE)/diagrams
	cp assets/style.css $(SITE)/
	for f in $(DOCS); do \
	  DIAGRAM_DIR=$(SITE)/diagrams DIAGRAM_HREF=diagrams \
	  pandoc $$f --standalone $(FILTERS) --css=style.css \
	    --include-before-body=assets/nav.html \
	    -o $(SITE)/$$(basename $$f .md).html; \
	done

api: $(API)
	mkdir -p $(SITE)
	npx redocly build-docs $(API) -o $(SITE)/api.html

handbook: $(DOCS) handbook.yaml assets/style.css
	mkdir -p $(SITE) build/diagrams
	HANDBOOK=1 DIAGRAM_DIR=$(abspath build/diagrams) \
	  pandoc $(DOCS) --metadata-file=handbook.yaml $(FILTERS) --toc --toc-depth=2 \
	  --css=$(abspath assets/style.css) --pdf-engine=weasyprint -o $(SITE)/handbook.pdf
	HANDBOOK=1 DIAGRAM_DIR=$(abspath build/diagrams) DIAGRAM_FORMAT=png \
	  pandoc $(DOCS) --metadata-file=handbook.yaml $(FILTERS) --toc --toc-depth=2 \
	  -o $(SITE)/handbook.docx

lint:
	npx markdownlint-cli2 "docs/**/*.md" README.md CONTRIBUTING.md
	npx redocly lint $(API)

clean:
	rm -rf build
