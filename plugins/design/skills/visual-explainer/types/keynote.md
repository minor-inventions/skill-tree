# Keynote

Slides meant to be presented rather than read. Each slide fills the screen and carries one
point; the presenter steps through them in order. Fonts and colors come from the theme.

Choose this type when someone will walk an audience through the material, or when the
user asks for slides or a deck.

## Turning the argument into slides

The section plan becomes the slide order directly:

- **Opening slide**: the page's sentence, set large on its own, with a brief subtitle and
  nothing more.
- **A slide for each claim**: the claim is the headline, and the claim's single visual
  sits beneath it.
- **Final slide**: the sentence repeated, with the one thing the audience should take away
  or do.

If a claim needs two visuals, give it two slides. Read top to bottom, the slide headlines
alone should carry the argument.

## On each slide

- A single point and a single focal element: a big headline in the display font plus one
  visual, with generous margins around both.
- Around six lines of text at most. A paragraph on a slide means page content leaked in.
- Body text no smaller than 24px, headlines far larger, so the back row can read it.

## Build

- Everything in one HTML file. Either full-viewport sections (`height: 100dvh`) using
  scroll snapping on the y axis, or a short script that displays one slide and hides the
  rest.
- Controls: arrow keys, click or tap to go forward, previous and next buttons on screen,
  and a position counter such as `3 / 8`. Add a slim accent-colored progress bar on one
  edge.
- In `@media print`, break pages between slides so the deck saves cleanly as a PDF.
- Under `prefers-reduced-motion`, switch slides with a cut or a brief fade only.
