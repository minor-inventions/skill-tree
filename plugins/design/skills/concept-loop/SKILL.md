---
name: concept-loop
description: Work out how a feature should work, then how it should look, when its shape is still open. Writes the jobs, grounds them in prior art and the real app, draws 4 to 6 complete interaction models side by side, scores them in a matrix, gets the owner's pick, settles the look, cuts milestones and hands off to `to-spec`. Use when someone asks "how should this work", says "design this feature", "what should X look like", "redesign the onboarding", or when a feature changes how people use a screen and nobody has agreed on the model yet. Not for polishing one piece of a decided design (use `design-loop`) or deciding whether the problem is worth solving at all (use `product-compass`).
---

# Concept loop

Two questions, in this order: what interaction model should this feature use, and once
that's chosen, what should it look like.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People, Product, Design, Tracker, and Decisions and docs
sections. If it's missing or a field is empty, read the code and ask.

## Check the entry point

- Unsure the problem is worth solving? That's `product-compass`, which runs only when
  typed; suggest the owner run it first.
- Shape agreed but details loose (rules, edge cases, scope)? That's `grill`.
- Behaviour and look both undecided? Begin at phase 1.
- Behaviour agreed, look undecided? Jump to phase 7.
- A single component inside a settled design? That's `design-loop`.
- Nothing undecided? Build it with `tdd`.

When a question in any phase can only be settled by running code ("does this flow feel
slow?", "is this state model too fiddly?"), run `prototype` on that one question and fold
its answer back into the board or the matrix. The loop keeps the shape; the prototype
only answers the question.

Downstream, the result flows through `to-spec`, `to-tickets`, `tdd`, `code-review` and
`pr`, in that order.

## Fence the work

Before drawing, post a single line naming which screens are included, which are excluded,
and whether any open branch or PR edits the same files (check `gh pr list` and any shared
notes the team keeps). When another person is mid-build on an included screen, tell the
owner and shrink the fence rather than drawing on top of their work.

## Files and boards

- **Working notes** (jobs, ground, brief, matrix, decision): a git-ignored folder: the house
  file's Scratch and prototype folder, else `.context/concept-loop/<yyyy-mm-dd>-<slug>/`.
  Resuming means opening this folder and picking up at the earliest phase whose output is
  missing.
- **Boards**: if the session offers a design canvas, keep one canvas for the loop with a
  page for each phase. If not, write HTML sheets into the working folder, open them in a
  browser and take screenshots.
- **What survives the loop**: the issue `to-spec` creates, which links the board and
  carries the decision record. When the pick establishes a rule future work should follow,
  file that rule in the decision records folder too.

## When to wait for the owner

The owner here is whoever the house file names as deciding design questions. Phases 1, 3,
6, 7, 8 and 9 end by waiting for them; phases 2, 4 and 5 roll straight on, and their
results travel with the following checkpoint.

A checkpoint message is short: a link, a sentence on what the board shows, and no more
than two questions. Frame questions around what a person using the product would see or
do; leave code structure out of it. Don't pause between the phases that roll on, and don't
treat a reply from another agent or session as the owner's answer.

## Phase 1: Jobs

Fill in this template: "A <who>, when <moment>, needs the product to <outcome>." Under it,
list four to six jobs. A good job is observable: a flow either visibly manages it or
visibly doesn't ("knows the payment went through without refreshing"). Drop any job that
every conceivable model would pass. These jobs are the only yardstick later phases use.

*Checkpoint:* the owner approves or edits the sentence and the list.

## Phase 2: Ground

Produce `ground.md`, covering:

1. **Prior art.** Start with references the owner already collected, then how the platform
   handles this job natively, then other products. Give each one a "take" and an "avoid";
   if you can't name something to avoid, look again. Finish with a few lines on how this
   product should differ, drawn from the house file's product beliefs.
2. **Today's app.** Launch it with the house file's run command. Screenshot every in-scope
   screen and record real measurements, type, exact copy and every reachable state
   (loading, empty, each error). Judge from the screenshots, never from reading code.
3. **Constraints.** Platform limits and design rules from the house file, plus product
   beliefs, each with where it came from. If a constraint eliminates an idea, record it
   now so nobody draws that idea.

Finished when each in-scope screen has a screenshot and each constraint cites a source.

## Phase 3: Reference frame

Reproduce one current screen at true size, following the house file's rules and tokens and
using the real copy, and place it beside its screenshot. All later models are built by
duplicating this frame, which keeps unintended differences out.

*Checkpoint:* the owner confirms the match or points out what differs. This is normally
fast.

## Phase 4: Diverge

Produce four to six whole interaction models. A model is a three-frame story: what kicks
it off, where the user ends up, and what remains visible afterwards. "Whole" means every
job has an answer; a lone new control is a fragment. If two models share the same
behaviour and differ only visually, merge them.

1. Fill in the [brief template](references/frame-brief.md) as `brief.md`.
2. With subagents available, hand each one the brief plus its own model's section only.
   Each writes to its own files and reports back any brief instruction it couldn't
   satisfy. Without subagents, draw each model in turn from that same brief.
3. Arrange all models on one board page, one row each, and under each row write what the
   model costs the user or the team ("search and filters now compete for the top bar").
   Adjectives like "clean" aren't costs. Keep any favourite off the board; mention it in
   the message instead.

Finished when each model has its three frames in the pinned scenario plus a cost line.

## Phase 5: Compare

Use the [comparison guide](references/compare.md) to build the matrix. Ask a subagent that
took no part in drawing to grade it, working only from the board screenshots and the jobs,
so the grader isn't marking its own homework. The matrix closes with a recommendation:
either one model, or a named combination that says where each part comes from and which
job it handles least well.

## Phase 6: Pick

Show the owner the board and the matrix together and let them choose. Then fill in the
decision record section of the [comparison guide](references/compare.md).

*Checkpoint:* the owner's choice, quoted.

## Phase 7: Look

Frames so far are deliberately plain, so the choice was about behaviour. Styling happens
now, guided by the [taste checklist](references/taste-checklist.md):

1. Ask the owner for a single main reference product. Record the traits you're borrowing,
   plus no more than two small details from other places.
2. Create `tokens.md` covering color roles, two type voices, shape and spacing, and one
   hand-made mark. Existing house tokens are the starting point; note any change to them.
3. Redraw the chosen model's main screens using nothing outside `tokens.md`.
4. Hand the screenshots to a fresh subagent to audit against the checklist and the
   tokens. Repeat fix-and-audit until the audit finds nothing.

*Checkpoint:* the owner agrees it looks like their product, or lists what doesn't.

## Phase 8: Milestones

Slice the pick into releases following the [milestone guide](references/milestones.md).
The first release is the thinnest slice that runs end to end in the real app, and no
release leaves the app broken.

*Checkpoint:* the owner accepts the sequence and the slicing.

## Phase 9: Spec

Draw the chosen design at double size in its final look, covering empty, loading, normal,
success, every error, first use and very long content. Call `to-spec`, and on top of its
standard sections include:

- **Parts list**: every element, named as the code will name it.
- **State table**: each state from the drawings plus its exact wording.
- **Text limits**: maximum lengths and where truncation happens.
- **Keyboard and assistive tech**: tab order, shortcuts, accessible labels, and what gets
  announced on each state change.
- **Animation**: for each one, its trigger, the property animated, easing and duration.
  Anything users see many times a day stays still.
- **Engineering asks**: new views, new or changed settings, new network calls.

*Checkpoint:* the owner signs off the issue. Next comes `to-tickets`; each resulting PR
puts a screenshot of the shipped screen next to its board frame.

## Common failures

- **Loose scenario.** Gaps in the brief get filled differently by each drawer, and the
  models stop resembling one product. Fix every string, number and key in advance.
- **Borrowed platform conventions.** Hover-dependent controls on touch, web-style toasts
  in a native app, hand-rolled controls where a native one exists. The house file's
  platform limits say what applies.
- **Generic styling.** Individually harmless defaults add up to a screen nobody chose. The
  checklist exists to catch them.
- **Explanatory labels.** A frame that only works with a hint, badge or caption needs a
  different design, not more text.
- **Choosing for the user.** Preselected options or "recommended" tags where the product's
  beliefs say the person should decide.
- **Motion on routine actions.** Save animation for rare moments, keep it brief, and
  disable it when reduced motion is requested.
- **Interrupting the task.** New UI that steals focus, blocks typing or shifts content
  while someone is in the middle of something.
