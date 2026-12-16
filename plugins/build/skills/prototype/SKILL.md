---
name: prototype
description: Write throwaway code that answers one open question, then hand back the decision and delete or park the code. Two shapes - a tiny terminal app for logic, state or data-shape questions, and several structurally different UI variants with a switcher for "what should this look like" questions about one piece whose interaction model is already settled (if the model itself is still open, use `concept-loop`). Use when someone says "prototype", "spike", "try it out first", "sanity-check this behavior", "show me a few layouts", or when only running code can settle a design or product question.
---

# Prototype

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Code** (*Languages and stack*, *Run the app*, *Gate for dev-only UI*),
**Design** (*Platform and UI kit*), **Local disk** (*Scratch and prototype folder*) and
**Tracker** sections. If it's missing or a field is empty,
read the code and ask.

A prototype is code you plan to throw away. It exists to answer one question. The answer
is what you keep.

## 1. Name the question and pick a shape

Write the question in one sentence, then choose:

- **Logic:** "Do these rules, states or data changes behave right across real cases?"
  Build a tiny terminal app. See [references/logic.md](references/logic.md).
- **UI:** "What should this screen, panel, empty state or step look like?" Build 3 to 5
  structurally different variants with a switcher. See [references/ui.md](references/ui.md).
  This is for one piece inside a settled interaction model. If how the feature works is
  still open (several whole flows, none agreed), use `concept-loop` instead; it calls
  back here for any single question only running code can settle.

Picking the wrong shape wastes the prototype. If it's unclear and nobody is around to ask,
let the location decide: server-side or library code gets a logic prototype, a page or
component gets UI variants. Note the guess at the top.

## 2. Rules for both shapes

1. **Question first.** Before writing anything else, open with a comment or short README
   stating the question. Logic prototypes also list the states they model.
2. **Look disposable.** Put it next to the thing it's for, named so nobody mistakes it for
   production (`checkout-flow.prototype.ts`, `_proto/`). Follow the repo's existing layout;
   don't invent new top-level folders.
3. **One way in.** One command for a logic app; clear steps to open the app and the
   switcher for UI. Add a script entry only if the way in isn't obvious.
4. **Memory only.** No real storage, unless the question is about storage; then use a
   scratch store that's obviously safe to wipe.
5. **No polish.** No tests, no production abstractions, no error handling beyond keeping
   it running. A small clean boundary around the logic is fine.
6. **Show the state.** After every action or variant switch, show all of the state that
   matters.
7. **Plan the exit** before you start: what gets deleted, what might be kept.

## 3. Hand it over

Give the run command or the switcher steps and let the owner play. Their reaction is the
data. Expect a mix ("B's header with C's list", "wait, that shouldn't be allowed"), not a
single pick.

## 4. Hand back the decision

1. **Write it down** paired with the question it answers: "Q: should a cancelled order
   keep its discount code? A: no, release it, unless the order is restored within 24
   hours." An answer stripped of its question is useless after the code is deleted.
2. **Route it:**
   - If another skill called this one, return the question, the answer, and any logic
     module worth keeping. That skill decides where it goes. Don't write anything durable
     yourself.
   - If the owner is here, give them the question and answer and suggest a home: a commit
     message, a decision record, or an issue in the house tracker. Let them choose; don't
     file anything without a yes.
3. **Clean up.** Delete the shell: switcher, throwaway routes, terminal app, fake data,
   losing variants, setup helpers. If the owner wants to keep it a while, park it on a
   branch or in a clearly named folder and say where.

## What can survive

- The decision, always.
- For logic, the pure module behind the terminal app, if it captures the chosen behavior
  cleanly. Hand it back as a candidate to review and test properly with `tdd`, never
  merged as-is.
- For UI, the winning structure, rewritten properly into the real component.

Nothing prototype-only reaches the main branch. A live switcher or a leftover variant in a
PR is a review finding.
