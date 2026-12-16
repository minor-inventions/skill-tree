---
name: design-develop
description: Draw 2 to 4 structurally different concepts for one UI piece side by side on a single self-contained HTML sheet, built from the product's real type, tokens, icons and copy, each with a one-line cost, then render it and look at it before asking the owner to pick. Use when someone wants to see options before building, asks for mockups, comps, wireframes or "a few directions", or when a polish pass has missed twice on the same element. Third stage of `design-loop`.
---

# Design develop

A quick, disposable sheet of options for one piece of UI, made before any wiring exists so
the owner can choose between real alternatives.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Design section (rules, taste notes, tokens, platform
limits). If it's missing or a field is empty, read the code and ask.

**Render, then ask.** Listing directions in prose makes the owner picture each one, and
what they picture won't match what you meant. Send the rendered sheet and your question
together. Drawing things out also reveals problems prose hides, such as a column that
turns out blank for most rows.

## Anchor on the acceptance line

Head the sheet with the acceptance line `design-define` produced. Without it, the owner
tends to choose the prettiest card, which is a different question from the one asked. When
a concept meets the line best but looks weaker, point that out explicitly.

## What makes a concept

- **Two to four of them, differing in structure**: layout, hierarchy, or the main control
  the user touches. Recolouring one layout three ways yields variants of a single concept;
  label them that way rather than offering them as a real choice.
- **A cost under each**: what the concept gives up, in one line. "The total stays pinned
  while scrolling, at the price of a header with two modes" is a cost. "Modern and
  minimal" is not. If you can't name a cost, the concept is probably a tweak.
- **Legal under the house rules.** A concept that breaks a hard rule is simply a defect
  drawn nicely. If one depends on bending a rule, label the card with that rule and
  "requires an amendment".
- **Made from existing parts where possible.** Prefer the repo's components. Any part that
  doesn't exist yet gets a "new component" tag, so nobody signs off on a new primitive
  without noticing.

## Build with HTML and CSS

Absolutely positioned drawings drift: each card gets its own eyeballed geometry and the
text gets paraphrased along the way. Use real markup and let grid or flex layout handle
alignment.

- **Real copy, real values.** Paste text exactly as the app shows it. Pull colors from the
  tokens file for the theme being drawn, which may not be the theme you're working in.
  Use the actual SVG paths from the app's icon library.
- **Real fonts.** Load the product's fonts the same way the app does, reading that setup
  fresh each time instead of recycling an old sheet's font block. A fallback font makes the
  sheet unrepresentative and impossible to judge for craft.
- **Real width.** Use the space the piece actually gets: device width for a phone, column
  width for a panel. Wrapping and density are usually what's under review. If you scale the
  sheet down to fit, print the scale factor beside it.
- **Real states.** Show the normal state plus the toughest one (empty, overlong, failing)
  whenever the acceptance line touches it.
- **A single file.** All concepts on one self-contained page, next to each other. Split
  across files, they get viewed in sequence and the most recent tends to win.

## Look at the render

Show the sheet where the owner will see it: inline when the session can display HTML,
otherwise in a browser with a screenshot. Then inspect the picture itself:

- Fonts loaded, and in weights the product actually ships? A browser-faked weight looks
  noticeably off.
- Any unwanted wrap, overflow or truncation?
- Same scenario and wording on every card?

Correct and re-render before sending.

## Getting the pick

Send the sheet with no more than two questions; the choice belongs to the owner. If they
want a mix of two concepts, put the mix on the existing sheet as an extra card and render
again, instead of opening a fresh file.

When the open risk is how the pick behaves with real data and real surroundings, suggest
`prototype` ahead of the build.

## Where files go

Scratch sheets live in a git-ignored folder (the house file's Scratch and prototype folder, else `.context/`). If a sheet needs to
travel, attach its screenshot to the tracker issue. Sheets don't belong in the repo.
Remove scratch renders after the pick.

## Done when

One sheet holds two to four structurally distinct concepts with a cost each, drawn in the
product's real fonts and tokens at true width, and you've looked at the rendered result.
