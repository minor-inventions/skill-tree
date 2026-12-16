# One-page HTML view of candidates

Use when candidates are easier to judge as pictures: call graphs, before and after
structure, several candidates side by side. Otherwise a markdown memo is enough.

Save it somewhere gitignored the repo already uses for scratch work, or the OS temp
folder. Give the owner the absolute path.

## Layout

A single static HTML file. Loading a diagram library from a CDN is fine if the machine is
online; hand-drawn boxes or inline SVG are fine too.

- **Header:** repo, date, and a small legend (module box, seam line, leak arrow,
  merged module).
- **One card per candidate:** name, rating badge, dependency kind, files, a before and
  after diagram, then short lines for evidence, problem, direction, test impact, risk, and
  any recorded decision it would reopen.
- **Footer:** the candidate to start with, why, and a link to its card.

Put before and after side by side on wide screens, stacked on narrow ones. Give diagrams
fixed sizes so labels don't shift the layout.

## Which diagram

- **Call graph:** callers know too much, or dependencies flow the wrong way.
- **Size comparison:** surface nearly as big as the inside.
- **Layer stack:** several thin layers that only pass calls down.
- **Merge:** several shallow modules that could become one.
- **Seam placement:** the question is where behavior should vary.

Graph-shaped things suit a diagram library. Size, layers, merges and seams read better as
drawn boxes.

## Style

One accent color. Red for leaks, amber for decision conflicts. Monospace for paths. Plenty
of white space, no dashboard chrome, nothing interactive beyond rendering diagrams.

If a diagram needs a paragraph to explain it, redraw it.

## Tone

Say what you saw. "Three callers each clear the cache after saving" beats "this is messy".
"The test fakes four internal helpers to check one rule" beats "needs refactoring". Never
argue from file size alone, and never propose "add a service layer" without saying what
it would remove.
