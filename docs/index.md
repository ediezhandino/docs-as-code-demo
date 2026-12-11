# Instant payments: documentation sample

This site is a docs-as-code sample. It documents, at overview level, how a euro instant credit transfer (SCT Inst) moves between payment service providers (PSPs) when it settles in TARGET Instant Payment Settlement (TIPS).

The content stays at the level of the public scheme documentation, because the purpose of the sample is to show the toolchain. It is not official documentation of the EPC, the ECB or any PSP.

## Pages

- [Instant payment flow](instant-payment-flow.md): the accepted path and the rejected path, with the ISO 20022 message at each step.
- [Recall of a settled payment](recall.md): how the originator PSP asks for the money back and how the beneficiary PSP answers.
- [API reference](../api/instant-payments.yaml): a demo REST API for a PSP that initiates instant payments, generated from its OpenAPI file.
- [Release notes](release-notes.md): what changed in each version of this documentation.

## How the site is built

Every page is a Markdown file in the `docs` folder, and every diagram is Mermaid code inside the page that uses it. GitHub renders both directly, so a reviewer sees the diagram change in the pull request itself.

On every pull request, a GitHub Actions workflow lints the Markdown and the OpenAPI file and runs the full build. When the pull request is merged into `main`, the same workflow publishes the result to GitHub Pages:

- an HTML page for each Markdown file, built with Pandoc;
- the API reference, built from the OpenAPI file with Redocly;
- the whole set as a single handbook in PDF and Word, also built with Pandoc.
