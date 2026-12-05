---
name: pull-requests
description: Use when writing or updating a GitHub pull request description, adding a demo to a PR, or addressing PR review comments.
---

# Pull requests

## Description

Write for a reviewer who doesn't know the code: behavior, not implementation. Under `Fixes <issue link>` if there is one:

- `## Current behavior`: what happens today, and the number that shows it.
- `## What changes`: what users get after.
- `## What doesn't change`: only if a reviewer would reasonably worry about it.

A few plain sentences per section. Link everything you mention. Quotes go in blockquotes. People are GitHub `@username`s. Testing steps, internals, and reviews go in a PR comment. Long blocks go in `<details>`. Claim as working only what was actually used.

## Demo

End with `## Demo`: the real case before and after, and evidence it's better for users, not just different, or N/A when there's nothing to run. Show each changed case the way its user meets it: captures of every state (and a video if it moves) for a visual interface, otherwise the input and its output. Several screenshots go in a table, one per cell with a short caption above each, not stacked one under another. Harnesses and logs go after, labeled. Upload media with `gh`'s `--attach`, never by committing it, then check it renders.

## Review comments

Addressed means every review thread is resolved, bots' included: fix it or reply why not, then resolve. Check `reviewThreads.isResolved` via GraphQL across all pages, again after each push.
