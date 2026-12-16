---
name: resolving-merge-conflicts
description: Resolve a merge or rebase conflict by working out what each side was trying to do, keeping both intentions where they fit, running the repo's checks, and handing product or design calls back to a person instead of guessing. Use when a merge, rebase or cherry-pick stops on conflicts, when `git status` shows unmerged paths, or when someone says "fix the conflicts", "resolve this merge" or "rebase onto main".
---

# Resolving merge conflicts

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Code** section (*Full check before a PR*, *Run the
tests*) and **People** (*Decides product questions*). If it's missing or a field is
empty, read the code and ask.

Behind every conflict sit two deliberate edits with a purpose. Work from those purposes,
not from whichever hunk reads cleaner.

## 1. See where things stand

```sh
git status                      # merge, rebase or cherry-pick? which files?
git diff --name-only --diff-filter=U
git log --oneline --left-right --merge   # commits on each side touching the conflicts
```

For a rebase, note which commit is being replayed. "Ours" and "theirs" swap meaning
during a rebase; name the sides by branch, not by those words.

## 2. Work out each side's intent

For every conflicted hunk, find out why each side changed it: read the commit messages,
and the PR and issue behind each commit (`gh pr list --search <sha>`, `gh issue view`).
Look at the code around the hunk, not just the markers.

Write one line per side: "main renamed `total` to `subtotal` so tax can be added later;
this branch added a discount to `total`." If you can't write that line for a hunk, don't
resolve it yet.

## 3. Resolve hunk by hunk

- **Both intents fit together:** keep both. In the example, apply the discount to
  `subtotal`.
- **They can't both hold:** keep the side that matches the goal of this merge, and note
  what the other side loses.
- **Never invent behavior** that neither side had.
- **It's a product or design call** (which price wins, which copy, which flow): stop on
  that hunk. Don't finish or abandon the operation; report to the person on the house
  file's *Decides product questions* line: the file, the two intentions, and the decision
  needed. Carry on with other hunks if they're independent.

Don't abort the merge or rebase yourself; that's the person's call.

Also check code that merged cleanly but now disagrees: a renamed function still called by
its old name in a file only one side touched, or a test the other side changed.

## 4. Run the checks

Run the full check command from the house file. A resolution that doesn't build or pass
tests isn't a resolution. Fix what the merge broke, then run it again.

## 5. Finish

Stage the resolved files and complete the operation normally:

```sh
git add <files>
git merge --continue      # or: git rebase --continue (repeat until all commits replay)
```

If another tool or skill started the merge and owns continuing it, hand back the staged
state instead.

Report: each conflicted file, how it was resolved in one line, anything one side lost,
and any hunks waiting on a person.
