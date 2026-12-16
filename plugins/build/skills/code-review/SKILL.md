---
name: code-review
description: Review a branch or PR with parallel subagents on separate axes (does it match the spec, does it follow the repo's written standards, does it have real bugs), then drop low-confidence findings before reporting. Tidy code that solves the wrong problem gets caught instead of waved through. Use as a gate before a PR opens or merges, or for requests like "review this", "review my branch", "review since <commit>", "check the PR" or "is this ready to merge".
---

# Code review

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Code** section (*Standards docs reviewers check against*,
*Full check before a PR*, *Never log*), **Tracker** (where specs live) and **Pull
requests** (*Base branch*). If it's missing or a field is empty, read the code and ask.

Three reviewers look at the same diff, each with only its own material:

- **Spec:** is everything the ticket asked for here, with nothing extra slipped in?
- **Standards:** does it follow the repo's written rules?
- **Bugs:** will it break, lose data or leak something?

They stay separate so one axis can't excuse another. Then a scorer throws out what isn't
well supported. Fewer, solid findings beat a long list.

## 1. Pin the diff

Base is the PR's base, or the house file's base branch (default `main`). Make sure the base
exists locally and that there is something to review:

```sh
git fetch origin <base>
git diff origin/<base>...HEAD --stat
git log origin/<base>..HEAD --oneline
```

For an open PR: `gh pr diff <N>` and `gh pr view <N>`.

Read each changed file in full, not just the hunks.

## 2. Gather each reviewer's material

- **Spec.** Look for issue numbers in the branch name, commits and PR body (`#12`,
  `Closes #12`), then fetch the issue with its comments from the house tracker
  (`gh issue view <N> --comments`, or the Linear tool if the house file says Linear). Add
  the parent spec if the ticket points to one. Can't find one? Ask the owner. If no spec
  exists, run without the spec reviewer and note its absence in the report.
- **Standards.** The files on the house file's *Standards docs* line, plus root and
  per-folder `CLAUDE.md` / `AGENTS.md` for folders the diff touches. Add the *Never log*
  line as a rule.
- **Bugs.** Just the diff and the full changed files.

## 3. Run the reviewers in parallel

Launch all three subagents in one go; none of them sees this conversation. Give each the diff command,
the commit list, the changed files, its own material, and its prompt from
[references/reviewers.md](references/reviewers.md). Each must return findings with file,
line, what's wrong, evidence and a suggested fix, or an empty list.

The evidence bar is part of each prompt:

- Spec findings quote the spec line.
- Standards findings quote the rule and where it's written.
- Bug findings describe a concrete trigger: what input or state, what happens, who sees it.

A finding without its evidence isn't reported.

Out of scope for all three: anything the full check command already enforces (lint,
types, formatting), generic "add more tests" requests, and problems the diff didn't
introduce or make worse.

## 4. Score and filter

Start one more subagent, the scorer, with every finding, the diff, the full files and
[references/false-positives.md](references/false-positives.md), plus the repo's own list if
the house file names one (Code: Known review false positives). For each finding it
checks: does the trigger hold given the whole file, did this diff cause it, is something
already guarding against it, does it match a known false positive, would a senior engineer
want to hear it. It scores 0 to 100.

| Score | Keep? |
|---|---|
| 90 to 100 | Keep as **must fix** |
| 76 to 89 | Keep as **should fix** |
| 75 or less | Drop |

Rule citations from the standards reviewer that quote a written rule skip scoring. Judgment
calls from that reviewer (naming, duplication, needless abstraction) are scored and can
never be "must fix" on their own.

Don't inflate a finding because it sounds scary, or drop one because the fix is small.

## 5. Report

```
## Summary
<two plain lines: safe to merge or not, and what must change first>

## Must fix
- file:line, what's wrong (axis, confidence)
  Fix: ...

## Should fix
- ...

## Spec notes
- deviations the PR or ticket already explains (informational)

## Filtered
- Spec: N found, M kept. Standards: ... Bugs: ...
```

Each finding names its axis so the reader can tell "wrong thing built" from "built the
right thing badly".

If there are findings, offer to run `review-triage` on them. If triage pushes back on a
finding as a false alarm, suggest adding the pattern to the repo's false-positive list,
but don't edit it without a yes.
