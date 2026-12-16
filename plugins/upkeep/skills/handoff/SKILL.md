---
name: handoff
description: Write a one-page note that lets a fresh agent session pick up the current work cold, with no scrollback: the goal, where things stand, the next concrete steps, dead ends already tried, and which skills to reach for. Use when a session is getting long, before switching tasks or machines, when passing finished thinking to another agent, or when someone asks to "hand off", "pass the work on", "continue in a new session" or "write a note for the next agent". If the owner names the next session's purpose, build the note around it.
---

# Handoff

The next session starts blank. It has no memory of this conversation, no scrollback and
no sense of what you tried. Write the note so it can open it, read it once and start
working without exploring.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Decisions and docs, Tracker and Code sections. If it's
missing or a field is empty, read the code and ask.

From the house file, take:

- **Where handoff notes go** (Decisions and docs). If it names a folder, save there as
  `handoff-<short-topic>-<yyyymmdd-hhmm>.md` and print the path. If it says "print in
  chat", or the field is missing, print the note in chat and offer to save it.
- The tracker, so issue and PR links point at the right place (Tracker).
- The full check command, so the note can say whether it passed (Code).

## 1. Gather the state

Collect facts, don't restate history:

- Branch, worktree path and last commit (`git branch --show-current`,
  `git rev-parse --show-toplevel`, `git log -1 --oneline`).
- Uncommitted files (`git status --short`).
- The issue, spec and PR this work belongs to, by number or URL.
- What was verified and how: which check ran, whether it passed, where any screenshot or
  log lives.
- Approaches tried and dropped, with the reason each failed.
- Questions only the owner can answer.

If the owner gave a purpose for the next session ("finish the tests", "review only"),
cut anything that doesn't serve it and make the first item under Next point at it.

## 2. Write the note

Use this shape. Drop a section only if it would be empty.

```markdown
# Handoff: <one-line goal>

**Where:** branch `<branch>` at `<path>`; last commit `<sha>` "<subject>"
**Links:** issue <#N or URL>, spec <#M>, PR <#P or "none yet">
**Status:** <finished | underway | stuck>, plus a short reason

## Verified
- Each thing that now works, with the evidence (check command result, screenshot path)

## Next
1. First action: concrete enough that the reader can begin immediately
2. After that...

## Pitfalls
- Approaches that failed, each with the reason
- Uncommitted files, listed
- Gotchas a newcomer would hit (a flaky test, a slow build, an env var)
- Open questions for the owner

## Suggested skills
- `tdd` to finish the slice, `code-review` before opening the PR, `pr` to ship it
```

Suggest only skills that exist in this session's skill list, and say what each is for
in this case.

## Rules

- **Point, don't copy.** Specs, plans, decision records, issues, commits and diffs
  already hold their content. Link them by path, number or URL.
- **One page.** If it runs longer, you are pasting instead of pointing.
- **Redact.** No API keys, tokens, passwords, signing secrets, or personal data pulled
  from logs, screenshots or notifications.
- **Leave the tree alone.** Don't commit, stash, switch branches or clean up to make the
  note look tidy. Uncommitted work is a fact for the next session, not a problem for you
  to hide.
- **Cold read.** Reread the note as a stranger to this work. Add a sentence wherever that
  stranger would get stuck.

## Done when

The note names the goal, the exact location of the work, its verified state, a first
step that needs no exploring, every failed approach, and the skills to use; it holds no
secrets; and it is saved where the house file says (with the path printed) or printed in
chat with an offer to save.
