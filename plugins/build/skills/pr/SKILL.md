---
name: pr
description: Open a pull request a non-engineer can judge without reading code - what changes for the person using the product, proof it works, which docs were touched, and a one-line easy-to-undo or hard-to-undo risk call. Runs the repo's full check and a review first, commits in the repo's style, pushes and opens the PR. Use once a branch is finished and needs review, or for requests like "open a PR", "make a PR", "ship it", "write the PR" or "send this for review".
---

# PR

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Code** (*Full check before a PR*, *Run the app*), **Pull
requests** (*Base branch*, *Commit style*, *Proof expected in a PR*), **Tracker** and
**Decisions and docs** sections. If it's missing or a field is empty, read the code and
ask.

Assume the reviewer won't open the code. The PR has to tell them, on its own, what a user
will notice, what shows the change is working, and what happens if it goes wrong.

Running this skill means the owner wants a PR: commit, push and open it without asking
again. Stop only if the check fails or something needs a decision.

## 1. Before opening

1. **Base.** Use the open PR's base if one exists, else the house file's base branch
   (default `main`). `git fetch origin <base>` and diff against `origin/<base>...HEAD`.
2. **Full check.** Run the house file's full check command. Don't open a PR on red. If it
   fails, fix and rerun, up to twice; then stop and report.
3. **Review.** Run `code-review` on the diff. Each finding gets fixed, or the PR body
   explains why it was left.
4. **Docs.** List docs the change makes wrong (README, decision records, the glossary,
   setup steps, `CLAUDE.md` / `AGENTS.md`) and fix them in this PR. If the change makes a
   decision worth recording, say so in the Docs section.
5. **Proof.** Gather what the house file's *Proof expected* line asks for. For anything
   visible, run the app and take before and after screenshots or a short recording. For
   speed changes, a before and after number. Never capture private data, notifications
   or someone else's content.
6. **Ticket.** Find the issue from the branch name or commits (`#12`, `ABC-12`). If none,
   ask once; if there is none, say so in the PR.

## 2. Commit and push

- Group uncommitted work into sensible commits in the house file's commit style. Keep
  formatting-only and docs-only changes in their own commits.
- Push the branch: `git push -u origin <branch>`. Never push to the base branch, never
  force-push a shared branch.

## 3. Open it

```sh
gh pr create --base <base> --body-file <tmp> \
  --title "<the outcome, in user terms>"
```

If a PR already exists, update its body with `gh pr edit --body-file <tmp>` and check its
base is right.

Use this body. Keep every heading; an empty one gets "None".

```markdown
## For the person using it
<A short paragraph, at most four sentences, on what users will see or feel differently.
Keep code names out of it.>

## How we know it works
- Before: <screenshot, recording, number, or what used to happen>
- After: <the same, now>
- Checks: <full check passes; new tests cover "<behavior in plain words>">

## Docs touched
<list them, or "No docs affected">

## Risk
<**Easy to undo** or **Hard to undo**>, because <reason>.
Most likely failure, as a user would notice it: <one sentence>.

Closes #<ticket>
```

Upload images to the PR rather than committing them, unless the owner has agreed to a
folder for them.

## 4. Writing it

- Lead with the user. "Overdue tasks now show at the top of Today", not "Add
  sortForToday comparator".
- Plain words. If a technical term can't be avoided, explain it in half a sentence.
- Small changes still get flagged when they touch privacy, payments, permissions,
  network calls or performance.
- Keep it short. The reviewer should get the point in thirty seconds.
- If a writing-style skill is installed, run the body through it.

The risk call is the line reviewers rely on most. How to make it:
[references/risk.md](references/risk.md).

## 5. After opening

Print the PR link and the risk line. That's this skill done.

To watch CI and review comments through to merge, the owner can type `/ship` or
`/steward` in Claude Code. For review comments that come in, use `review-triage`.
