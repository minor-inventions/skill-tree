---
name: design-loop
description: Take one piece of an already-decided product through five stages: `design-discover` (prior art), `design-define` (a one-paragraph brief with an acceptance line), `design-develop` (2 to 4 concepts on one sheet), the owner's pick, `design-refine` (build and self-critique until clean) and `design-deliver` (PR plus a design note). Use when someone asks how a screen, component or state should look, wants an existing surface polished ("this still feels off"), or asks which of two shipped versions is right. Not for features whose interaction model is still open; use `concept-loop` for those.
---

# Design loop

Planning skills settle what to build. This settles what one piece of it looks like, and
gets it shipped. It is a router: it picks the stages, runs them in order and holds the
gates. The stages do the work.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People, Design and Pull requests sections. If it's missing or
a field is empty, read the code and ask.

## Open with the scope

One line before anything else: the surface, the elements in play, what's out. Then carry
on; it's a chance for correction, not a gate, so a clear request doesn't wait for a yes.
If a later request widens the scope, write the new line before doing the new work. Stating a
boundary takes a line; restoring one after the work has wandered takes days.

## Pick the route

Read the route from the request. Don't ask which one; the wrong route shows up fast and is
cheap to switch.

| The request | Stages |
|---|---|
| A new piece with no settled pattern | discover, define, develop, **pick**, refine, deliver |
| An existing pattern; does it meet the bar? (polish) | define, refine, deliver |
| Two implementations of one job disagree | discover, define, refine the side that moves, deliver |
| Only a verdict on what's there | refine, review-only |

For polish, run `design-discover` only when the question is comparative ("is ours as good
as what others do?"), not when it's about following the rules.

For a disagreement, the output is which side is canonical, why, and what changes on the
other side. Check first for a written reason for the split (a design note, a decision
record, a comment beside the code). A difference someone already argued for isn't drift.
Rules decide these more often than taste does.

## The stages

| Stage | Produces | Done when |
|---|---|---|
| `design-discover` | A shortlist of prior art with take and avoid, and "the read" | The repo, past notes and outside references are searched, or named as unavailable |
| `design-define` | A one-paragraph brief, an acceptance line, the rules that apply, quoted | The acceptance line came from the issue, the code or the requester, not from you |
| `design-develop` | One HTML sheet with 2 to 4 structurally different concepts, each with its cost | The sheet was rendered and looked at |
| `design-refine` | The built change, critiqued against the rules and acceptance line until clean | No blocker or major finding left, checked on the rendered surface |
| `design-deliver` | A PR via `pr`, and a short design note where the house file says | The PR is open and the note is written |

Pass each stage's output to the next one. Show the result of each stage in one short
message before moving on, except where a gate says to wait.

## The pick gate

After `design-develop`, stop and wait for the design decider named in the house file to
pick. Every stage before the pick makes the choice informed; every stage after carries out
a choice already made. Reaching code without a human picking skips the reason the loop
exists. Presenting a single direction as "a proposal" looks like a choice but leaves the
owner nothing to choose between.

When the risk is whether the pick survives real data and real neighbours, run `prototype`
between the pick and `design-refine`.

## The two-round ceiling

Count rounds per element. A round is one change followed by the owner's reaction or your
own critique. When round two on one element still falls short, put the code down.
Return that element to `design-develop` for 2 to 4 structurally different directions,
say plainly that this is what's happening, and let the new pick restart `design-refine`.
Nudging a failing direction a third time costs more than any other move available.

## Where this loop stops

At an open PR with a design note left behind. Merging follows the house file's Pull
requests section.

## Traps

- **Running the full loop on implementation work.** Adding a state or a variant to an
  existing component is building plus a review at the end. Go straight to
  `design-refine`.
- **Skipping develop because the answer looks obvious.** The sheet is cheap and the pick
  is the owner's.
- **Judging from source.** Contrast, wrapping, motion and missing states only show up
  rendered.
- **Inventing a rule mid-pass.** If a fix would need a new design rule, say so and stop
  for the taste owner. Rules change by editing the rules file with its owner, never from
  inside a polish pass.

## Authority

The house file's Design section names the design rules, the taste notes and the tokens.
Every stage reads those files directly instead of carrying its own copy, so changing taste
stays one edit in one place.
