---
name: reclaim-disk
description: Recover disk space taken by stale git worktrees and by build caches that can be regenerated, without losing anyone's work. Runs a read-only scan, labels each candidate (cache, removable worktree, or hands-off), offers options biggest first, and deletes one item at a time after an explicit yes. Uncommitted work is never touched. Use when the machine is low on space, when an install or build errors on a file that clearly exists, or when someone asks to "free up space", "clean up worktrees", says "disk is full" or "reclaim disk".
---

# Reclaim disk

Each worktree drags along its own build output (`node_modules`, `.next`, `target`,
Xcode's DerivedData, virtualenvs), so they add up quickly. Often one cache outweighs
several checkouts. Measure first, then plan.

Low disk tends to masquerade as something else: a package install that stops halfway, a
compiler complaining about a file you can see. If an error like that looks impossible,
check `df -h` before debugging.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Local disk section. If it's missing or a field is empty,
read the code and ask.

Local disk tells you the repo's own extra cache folders and where its worktrees are
kept. Hand each extra cache to the scan as `--extra <path>`.

## 1. Scan

From inside the repo, run the script in this skill's folder:

```bash
scripts/scan.sh [--fast] [--extra <path> ...]
```

It only reads. Its report covers: free space; shared caches in your home folder; and,
for every worktree git knows about, the stacks it detects, each cache folder and its
size, how many files are uncommitted, how far it is ahead of the base branch, whether
any commits are unreachable from every ref, and a verdict. With many worktrees, `--fast`
skips the sizing so the report comes back quickly.

The scan has no idea which worktrees other sessions are sitting in. Find out (list
sessions if a tool allows it, otherwise ask). Deleting a directory out from under an
active session wrecks that session.

## 2. Label every candidate

| Label | Meaning | Allowed |
|---|---|---|
| **Cache** | Generated output with no source in it; the next build or install recreates it. | Delete after a yes. Fine even in a worktree with uncommitted edits, because git tracks none of it. |
| **Removable** | A worktree with zero uncommitted or untracked files, and every commit reachable from some branch, tag or remote. Git keeps the branch and history in the shared `.git`, so only the directory goes, pushed or not. | Delete after a yes. |
| **Hands off** | Any uncommitted or untracked file. Or a detached HEAD whose commits no ref reaches: it looks tidy, yet only the reflog holds those commits. | Never. Ask the owner to commit, or to create a branch, first. |

Never offer these, and don't ask about them: the primary checkout, the worktree you are
running in, and anything an active session uses. Don't stash a worktree to clear it
either; every worktree shares one stash list, so a `pop` somewhere else can grab it.

You decide only whether data would be lost. Whether the work is still wanted is for the
owner to say.

For an idle worktree, deleting its caches usually recovers most of the space at the cost
of a reinstall, which beats removing it. [references/caches.md](references/caches.md)
lists each cache and how to regenerate it.

## 3. Offer options

Sort by measured size, largest first. Show each item's label and the exact command you
would run. If the top cache alone solves the problem, say so and stop. Wait for a clear
yes per item, or for a list the owner spells out.

Below 1 GB free, warn that even writing a small file can fail now, and give the owner the
commands to run by hand instead of running them yourself.

## 4. Delete, one item per step

For each approved item:

1. Inside a worktree, re-run `git status --porcelain` immediately before acting, since
   things can change while the owner thinks. If anything new shows up, stop and ask.
2. Delete it:
   - a worktree via `git worktree remove <path>` (plain `rm -rf` leaves stale metadata
     in `.git`);
   - a cache folder via `rm -rf <exact path>`, never a parent or a glob that could
     reach source;
   - a tool's cache via its own command (`npm cache clean --force`, `cargo clean`).
3. Check the path no longer exists. If it still does, report a failure; don't quietly
   try again.

At the end, run `git worktree prune`, then `df -h`. Report the freed space from `df`
rather than from estimates, and list anything you skipped with the reason.

Removing a worktree leaves its branch in place. Deleting branches is its own step and
needs its own yes.

## Done when

Each entry from `git worktree list --porcelain` carries a label, each cache the scan
reported is sized or confirmed missing, every approved path is verified deleted or
flagged as a failure, and the space recovered is a number read from `df`.
