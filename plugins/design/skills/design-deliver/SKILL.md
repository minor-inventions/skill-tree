---
name: design-deliver
description: Ship a finished design change: run the repo's full check, hand the change to `pr` with before/after captures and the acceptance line, and leave a short design note where the house file says so the next loop starts from what was learned. Use when a refined UI change is ready to go out, or someone says "ship the design", "open the PR for this screen" or "write up what we decided". Last stage of `design-loop`.
---

# Design deliver

Gets the change into review and leaves a trail for next time. Two outputs: an open PR and
a design note.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Code, Pull requests, Decisions and docs, and Design sections.
If it's missing or a field is empty, read the code and ask.

## 1. Pre-flight

- `design-refine` ended clean: no blocker or major left, acceptance line met.
- The house file's full check (lint, types, tests) passes.
- Before/after captures exist for every touched surface, every theme, same viewport.
- No scratch sheets or captures are staged for commit.

If any of these fails, go back to the stage that owns it.

## 2. Hand to `pr`

Run `pr`. Give it:

- the acceptance line and where it came from;
- the before/after captures;
- the rules the change touched, and any marked as needing an amendment;
- any states that couldn't be reached during review, and why.

The PR follows the house file's Pull requests section for base branch, commit style and
proof. Merging is the owner's, as that section says.

## 3. Leave a design note

Write a short note at the path the house file gives under "Where design notes from past
loops live". If no path is set, ask once; if there's still no answer, put the note in the
PR description and say so.

```markdown
# <Piece>, <yyyy-mm-dd>

**Acceptance:** <the line>
**Picked:** <the concept, in one sentence> (by <decider>)
**Why:** <one or two reasons, tied to the acceptance line or a rule>
**Not picked:**
- <concept>: <one-line reason>
**Rules touched:** <quoted rule names; any proposed amendment>
**Took from:** <the prior art that shaped it, with links>
**Still open:** <anything deferred, with a tracker link>
**PR:** <link>
```

Keep it short. A note nobody reads next time is wasted; one nobody can find is worse,
which is why it goes where the house file says and nowhere else.

## 4. Lasting rules

If the work showed that a rule should change or a new one should exist, don't edit the
rules file. Propose it to the taste owner named in the house file, and if they agree, file
it in the decision records folder or open a `follow-up` issue for it.

## Done when

The PR is open with captures and the acceptance line, the design note is written where the
house file says (or its absence is noted in the PR), and any proposed rule change is with
its owner.
