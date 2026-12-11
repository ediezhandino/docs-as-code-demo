# Docs-as-code demo: instant payments

A small documentation set that shows a docs-as-code toolchain from end to end. The content explains, at overview level, how an SCT Inst payment moves through TIPS, and includes a demo REST API. It is sample content only and is not official documentation of any organisation.

## What it shows

- **Markdown** pages in `docs/`, edited in VS Code and reviewed in pull requests.
- **Mermaid** sequence diagrams written as code inside the pages. GitHub renders them, and the build turns them into images.
- **Pandoc** builds an HTML page for each Markdown file, and the whole set as one handbook in PDF and Word.
- **OpenAPI** (`api/instant-payments.yaml`) as the single source of the API reference, built into HTML with Redocly.
- **GitHub Actions** (`.github/workflows/docs.yml`) lints and builds every pull request, and publishes to GitHub Pages on every merge into `main`.
- **Git reviews**: a pull request template and a review workflow, described in [CONTRIBUTING.md](CONTRIBUTING.md).

## Repository layout

```text
docs/                 Markdown pages, with Mermaid diagrams inside
api/                  OpenAPI file for the demo API
filters/              Pandoc Lua filters (Mermaid rendering, link rewriting)
assets/               Stylesheet and site navigation
handbook.yaml         Title page metadata for the PDF and Word handbook
Makefile              Build targets
.github/workflows/    The pipeline
```

## Build it locally

You need Pandoc, WeasyPrint and Node.js.

```sh
npm ci          # installs mermaid-cli, Redocly and markdownlint
make lint       # checks Markdown and the OpenAPI file
make all        # builds everything into build/site
```

Open `build/site/index.html` in a browser to see the result.

## How the pipeline works

| Event | What runs |
| --- | --- |
| Pull request | Lint, then the full build. The built site is attached to the run as an artifact, so reviewers can download it and check it. |
| Merge into `main` | Lint, the full build, and deployment to GitHub Pages. |

The site is published at `https://<user>.github.io/docs-as-code-demo/`.
