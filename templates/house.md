# House file

The skills in this marketplace are generic. This file tells them how *this* repo works.
Copy it to `docs/agents/house.md` in your repo (or anywhere, and point to it from
`CLAUDE.md` / `AGENTS.md`), then fill in what applies. Delete sections you don't need.
A skill that finds a section empty falls back to reading the code and asking you.

## People

- **Decides product questions:** <name or role, e.g. "the product owner">
- **Decides design / taste questions:** <name or role>
- **Reviews code:** <name or role>
- **Decides engineering calls:** <name or role, if not the reviewer>
- **How they like to be asked:** <e.g. "numbered questions with a recommended answer">

## Product

- **What it is, in one line:** <...>
- **Who uses it:** <...>
- **Beliefs to push back with:** <the 3 to 6 product principles an idea must not break,
  e.g. "works offline", "never surprises the user with a prompt">
- **Vision, plan and scope docs:** <paths, e.g. `VISION.md`, `docs/plan.md`, or "none">

## Code

- **Languages and stack:** <...>
- **Run the tests:** `<command>`
- **Run one test file:** `<command>`
- **Full check before a PR (lint, types, tests):** `<command>`
- **Run the app:** `<command>`
- **Where tests live / the usual seam:** <e.g. "the public API of `core/`">
- **Standards docs reviewers check against:** <paths, e.g. `CONTRIBUTING.md`, `docs/style.md`>
- **Hooks / guardrails file:** <e.g. `.claude/settings.json`, or "none">
- **Gate for dev-only UI:** <e.g. a flag or env check, or "none">
- **Known review false positives:** <path, or "none">
- **Never log:** <e.g. "user content, tokens, file paths under the user's home">

## Tracker

- **Tracker:** GitHub Issues <or: Linear>
- **Repo (GitHub) or team key (Linear):** <owner/repo or TEAM>
- **Labels:** `spec`, `ready-for-agent`, `needs-human`, `follow-up` <rename if yours differ>

## Pull requests

- **Base branch:** `main`
- **Commit style:** <e.g. "plain imperative subject, no trailers">
- **Who merges and how:** <e.g. "the owner merges after review; squash">
- **Proof expected in a PR:** <e.g. "screenshot for any UI change, test output otherwise">

## Decisions and docs

- **Decision records folder:** <e.g. `docs/decisions/`, or "none yet">
- **Glossary:** <e.g. `docs/glossary.md`, or "none yet">
- **Where briefs go:** <path, or "the tracker issue">
- **Where handoff notes go:** <e.g. `.handoff/`, or "print in chat">
- **Where retro fixes land:** <checklist path, hooks file, `CLAUDE.md`>

## Design

- **Platform and UI kit:** <e.g. "web, React + Tailwind", "macOS, SwiftUI">
- **Design rules:** <path, e.g. `DESIGN.md`, or "none">
- **Taste notes / tie-breakers:** <path, or "none">
- **Tokens (type, color, spacing):** <path>
- **Platform limits to respect:** <e.g. "no custom window chrome", "must work at 320px">
- **Where design notes from past loops live:** <path>

## Local disk

- **Rebuildable caches in this repo:** <e.g. `node_modules`, `.build`, `target`, `dist`>
- **Worktrees live in:** <path, or "default">
- **Scratch and prototype folder:** <path, or "the OS temp folder">
