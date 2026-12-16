---
name: design-refine
description: Build the picked design through the repo's normal path, then critique the rendered result against the house design rules, tokens and the acceptance line, fix, and repeat until no blocker or major finding is left. Also runs review-only to give a design verdict on a diff or a running screen. Use after the owner picks a concept, when a UI change needs a design check before merge, or when someone asks "does this meet the bar?". Fourth stage of `design-loop`.
---

# Design refine

Build, look, critique, fix, look again. Judged on the rendered surface, never from the
source alone.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Code, Design and Pull requests sections. If it's missing or a
field is empty, read the code and ask.

## Modes

- **Build and refine** (default in `design-loop`): build the pick, then critique until
  clean.
- **Review-only**: report findings on a diff or a running screen; don't change code.
  With explicit permission, apply only fixes that change exactly one value: swapping in
  the right token, or correcting one spacing or radius.

Say which mode ran.

## 1. Build

Build the pick through the repo's usual path, from the house file's Code section. Use
`tdd` where there is logic to pin down. Reuse the components `design-discover` found.

## 2. Gather evidence

- **Diff**: the change against the base branch (`git diff <base>...HEAD`, or
  `gh pr diff <n>`). Shows duplicated components, raw values, drifted tokens.
- **Running**: the real screen, started with the house file's run command. Shows contrast,
  wrapping, motion and states that never render.

Neither is enough alone; use both when you can, and say which ran.

A running capture owes:

- **The full screen**, top to bottom, plus a tight crop where a detail is too small to
  read.
- **Every theme.** Contrast often fails in light while dark looks fine.
- **The hard states, named**: loading, empty, error, very long content, the narrowest
  supported width, and any signed-out or permission variants. Name any you couldn't reach
  and why.
- **Before and after** for each touched surface, same viewport, every theme. Produce
  these with the review, not on request; they're what the owner decides from and what
  the PR carries.

## 3. Critique

Ground truth, in this order: the design rules, the taste notes, the tokens (all from the
house file), then the nearest `CLAUDE.md` / `AGENTS.md` to each changed file. A finding
that cites none of these is taste, and gets labelled as taste.

Look for:

- **Acceptance**: does the rendered result meet the acceptance line from `design-define`?
- **Token discipline**: raw colors, spacing or radii where a token exists; a fill color
  used for text where the tokens define a separate text variant.
- **Color roles**: a color doing a job its role doesn't cover (a brand color as a link, a
  success green as decoration).
- **Duplication**: a new component that repeats an existing one, or a private copy of a
  shared one.
- **Rule conformance**, within each rule's stated scope.
- **Undocumented divergence**: a departure from a default rule with no written reason,
  even if the departure is right.
- **Copy**: wrong product terms, wrong casing, text that explains what the design should
  make obvious.
- **The defaults**: the checklist in `concept-loop`'s
  `references/taste-checklist.md` if that skill is installed.

## 4. Severity

Severity follows the status the rule itself carries, not your impression, which keeps
repeat reviews consistent:

- **Blocker**: a hard rule broken, the acceptance line missed, or a state that can't
  render.
- **Major**: an undocumented divergence from a default, a duplicated component, a theme
  or state with no coverage.
- **Minor**: rough edges worth fixing, though no written rule covers them.
- **Taste**: a judgement call. Say so and leave it to the owner. Labelling these honestly
  is what makes the other three trusted.

One line per finding: what's wrong, the rule or token it breaks, the fix with the value
inline (`gap: 12px (space-3)`, not `space-3`).

## 5. Fix and repeat

Fix blockers and majors, re-render, re-capture the same targets, and critique again. Stop
when no blocker or major is left and the acceptance line holds.

Count rounds per element. Two rounds that still miss on the same element hit the ceiling:
stop and go back to `design-develop` for that element, as `design-loop` describes.

## Traps

- **A settled choice isn't a finding.** Read the comment beside an odd value, the design
  notes and decision records before calling it wrong. If a reason exists, the question
  becomes "should this exception become a named rule?", which belongs to the owner.
- **A permission isn't a mandate.** A rule that allows something doesn't require it.
  Declining a permission isn't a divergence.
- **Generated tokens.** If the tokens file is generated, fix the source it's generated
  from and regenerate; editing the output is itself a finding.
- **Contrast on tints.** A text color that passes on the plain surface can fail on a
  tinted background. Measure the actual composited background.

## Done when

Every changed surface was judged rendered and against all ground-truth sources, every
finding names its rule or token, taste findings are labelled, unreached states are named,
the mode and evidence that ran are stated, and before/after captures exist.
