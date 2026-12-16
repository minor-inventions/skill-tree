---
name: diagram
description: Draw one clean diagram as inline SVG (boxes and arrows, a sequence, or layers), saved as a standalone `.svg` file or an HTML snippet, readable in both light and dark mode with no brand fonts or colors. Picks the diagram type from the question, keeps it under about 12 nodes and labels every arrow with a verb. Use when someone asks to "draw a diagram", "sketch the architecture", "show how these talk to each other", "draw the request flow", "show the layers", or needs one figure for a README, PR, doc or explainer. For a whole explainer page use `visual-explainer`.
---

# Diagram

One picture that answers one question about structure or flow. Hand-written SVG, no
library, no external files.

## 1. Name the question

Write the question the diagram answers in one line: "What happens between the user
pressing Pay and the order being saved?" If there are two questions, draw two diagrams.

## 2. Pick the type from the question

| The question asks | Type | Shape |
|---|---|---|
| What are the parts and how do they connect? | **Boxes and arrows** | Nodes laid out left to right or top to bottom, arrows between them |
| In what order do things happen between parties? | **Sequence** | One vertical lifeline per party, horizontal arrows in time order, top to bottom |
| What sits on top of what? What can call what? | **Layers** | Stacked horizontal bands, top layer depends on the ones below |

If none fits, a boxes-and-arrows diagram with a clear reading direction usually works.
For data (trends, amounts) don't use this skill; draw a chart.

## 3. Cut it down

- **At most about 12 nodes** (parties, for a sequence; bands, for layers about 6). More
  than that means the diagram answers several questions, or some nodes should be grouped
  into one box with a note.
- Keep only what the question needs. A database nobody in the question touches stays out.
- One reading direction: left to right or top to bottom. No arrow should point back
  against it unless it's a real return path, drawn dashed.

## 4. Label

- **Nodes are nouns**: "Checkout page", "Payments API", "Orders DB".
- **Arrows are verbs**: "sends card token", "creates charge", "writes order". An unlabelled
  arrow makes the reader guess. In a sequence diagram number the steps too: "1. submit".
- Sentence case, short. No acronyms the reader might not know without spelling them once.
- A title above the diagram that states the takeaway ("The card number never reaches our
  servers"), not the topic.

## 5. Style for light and dark

- No brand fonts or brand colors. Use `font-family: system-ui, sans-serif` and the
  neutral palette in [references/svg-kit.md](references/svg-kit.md).
- Colors come from CSS variables defined inside the SVG's `<style>`, with a
  `@media (prefers-color-scheme: dark)` block that swaps them. Lines and text use
  `currentColor` or a variable, never a fixed black.
- **One accent at most**, for the one path or node the title is about. Everything else
  is neutral.
- Node fill is a faint tint of the text color; strokes are 1.5px; corner radius 6.
- Text is at least 13px at the diagram's real size. Leave 24px or more between nodes so
  labels never touch lines.
- Add `role="img"`, a `<title>` and a `<desc>` that says in a sentence what the diagram
  shows, for screen readers.

## 6. Build

Start from the skeleton in [references/svg-kit.md](references/svg-kit.md). Lay nodes out
on a simple grid (for example columns every 200px, rows every 100px) so things line up;
compute positions rather than eyeballing them. Route arrows straight or with one right-angle
bend; avoid crossings, and if one can't be avoided, cross at a right angle.

Output one of:

- **A standalone `.svg` file** for a README, doc or PR. Save it where the user says, or
  beside the doc it belongs to.
- **An HTML snippet** (the `<svg>` element alone) to paste into a page or into
  `visual-explainer`.

## 7. Check

Open it in a browser and look at it rendered, in light and in dark mode (flip the OS
setting or use browser emulation):

- Every arrow has a verb label, and no label overlaps a line or another label.
- Nothing is clipped by the `viewBox`.
- Text is readable in both schemes; no element disappears on the dark background.
- Reading the title and following the arrows answers the question from step 1.
- Node count is about 12 or fewer.

Then give the user the file path (or the snippet) and the one-line question it answers.
