# Contributing

This repository follows the review workflow below. It is written for a small team of writers working with engineers and subject-matter experts (SMEs).

## From issue to published page

1. Every change starts as an issue with one owner. The owner is the writer who will do the work.
2. The owner creates a branch from `main` named `docs/<issue-number>-<short-name>`.
3. When the change is ready, the owner opens a pull request and fills in the template. The pipeline lints the Markdown and the OpenAPI file and runs the full build; a pull request with a failing check does not go to review.
4. Another writer does the peer review: structure, clarity and the style guide. The target is to review within two working days.
5. The engineer or SME who owns the component gives the technical sign-off: the content matches the actual behaviour of the system, and the diagrams match the messages it sends.
6. With both approvals in place, the lead merges the pull request. The pipeline then publishes the site and the handbook.

## Escalation

The owner raises a blocker with the lead as soon as it appears. Typical blockers are an SME who has not answered within three working days, a disagreement between reviewers, or a mismatch between the specification and the behaviour of the system. The lead resolves it with the product owner, or takes it to the weekly planning meeting if it affects a release.

## Conventions

- One topic per page, with the page title as the only level-1 heading.
- Diagrams are Mermaid code inside the page. Every diagram has an `accTitle` line, which becomes its alt text.
- Every merged change that readers will notice gets an entry in the release notes.
