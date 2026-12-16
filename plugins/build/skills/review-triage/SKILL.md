---
name: review-triage
description: Sort code review feedback into must fix, worth fixing, push back and follow-up before changing any code, then stop for approval. Works on PR comments, pasted reviewer notes, AI review output and `code-review` findings together. Approved follow-ups are filed in the repo's tracker. Use when a PR has review comments, after `code-review` finds something, or when someone says "address the review", "go through the comments", "triage this feedback" or "what should we fix from the review".
---

# Review triage

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Tracker** section (tracker, repo or team key, labels) and
**People** (*How they like to be asked*). If it's missing or a field is empty, read the
code and ask.

Sort first, change code second. The aim is a better PR, not doing whatever every comment
says.

Ground rules:

- Until the owner approves the sort, don't edit files, resolve threads, commit or push.
- Judge the underlying problem, not the fix the reviewer proposed. A reviewer can be right
  about the problem while the fix belongs in another PR, or while a better fix exists.
- Don't post replies on the PR. The code change answers a fix; a resolved thread answers a
  push back; a tracker link answers a follow-up.

## 1. Collect everything

Gather all feedback already in the conversation: `code-review` output, pasted reviews,
human notes. Fetch from GitHub only if asked, or if nothing was provided and the branch has
an open PR:

```sh
n=$(gh pr view --jq .number --json number)
# gh fills in {owner} and {repo} from the current checkout
for kind in comments reviews; do      # inline comments, then top-level reviews
  gh api --paginate "repos/{owner}/{repo}/pulls/$n/$kind"
done
```

No PR and nothing pasted? Ask for the feedback.

Number every item. Keep where it came from, who wrote it, file and line, and the comment
id if there is one. Split long notes into separate points. If one issue shows up in several
comments, make it a single row and note all the comment numbers it stands for.

## 2. Read how strongly the reviewer meant it

Tag each item:

- **Optional** if it says so: "nit", "minor", "suggestion", "you could", "consider",
  "non-blocking".
- **Blocking** if it uses must-language or names a risk: "must", "this will break",
  "security", "data loss", "blocking".
- **Unclear** otherwise. A "changes requested" review makes that reviewer's unclear items
  lean blocking, but never overrides explicit "nit".

This is a hint, not the answer. A nit can point at a real bug.

For `code-review` findings, use what it already says: "must fix" leans blocking, "should
fix" leans optional, and the axis (spec, standards, bugs) tells you the kind of problem.

## 3. Sort

| Bucket | When | After approval |
|---|---|---|
| **Must fix** | Wrong behavior, security, data loss, breaks the build, or the PR's own goal isn't met without it | Fix, verify, then resolve |
| **Worth fixing** | Real, small, low-risk and within this PR's purpose | Fix, verify, then resolve |
| **Push back** | Wrong, treats a symptom, over-built, against the repo's direction, or right but not worth the churn here | Resolve with no change; one line of why in the summary |
| **Follow-up** | Real and worth doing, but this PR is complete without it | File in the tracker, leave the thread open until filed |

Questions that decide the bucket, in order:

1. **Is the PR done without it?** If not, it's must fix, however big.
2. **Would you merge with it unaddressed?** If not, must fix.
3. **Is it this PR's business?** Small in-scope improvements land now.
4. **Is it the cause or a symptom?** Fix the cause, or say why not.
5. **Does it earn a ticket?** Follow-up only if it's verified, useful on its own, and you
   can write a "Done when" for it. Size doesn't move required work into follow-up.
6. **Is it a pure style nit?** Usually push back, unless the fix is trivial and safe.

For design comments, prefer the smallest change that improves this PR. Push back on
options nobody uses yet, one-implementation abstractions, and "we might need this later".
Accept comments that point at real duplication, dead code or muddled ownership.

## 4. Report and stop

```
| # | Source | Point | Signal | Bucket | Why |
|---|---|---|---|---|---|
| 1 | code-review | Total ignores discount on empty cart | blocking | Must fix | ... |
| 2, 5 | reviewer, AI review | Rename `x` in three places | optional | Worth fixing | ... |

2 must fix, 1 worth fixing, 1 push back, 1 follow-up.
```

Then ask the owner to confirm which fixes to make, which push backs to close as-is, and
which follow-ups to file. They can move or skip any item. Do nothing until they answer.

Ask specifically, rather than folding it into the table, when comments contradict each
other, when someone suggests a large refactor, when your better fix differs from the
reviewer's, or when a comment conflicts with the repo's written rules.

## 5. After approval

- Make only the approved changes. Run the house file's full check.
- Resolve fix threads only after the check passes and the push succeeds. Resolve push
  backs once the summary records why. If anything fails, leave the thread open and say so.
  The GitHub steps are in [the thread-resolving notes](references/resolve-threads.md).
- File each approved follow-up in the house tracker with the `follow-up` label (or the
  house file's name for it). Include the source comment link, the finding, a "Done when"
  line and why it can wait. GitHub default:

  ```sh
  gh issue create --title "<short outcome>" --label follow-up --body-file <tmp>
  ```

  For Linear, use the available Linear tool with the house file's team key. Then resolve
  the thread and list the new issue links in the PR description under "Follow-ups".
- Leave skipped items' threads open.

End with a short summary: what was fixed, what was pushed back and why, which issues were
filed, and anything still open.
