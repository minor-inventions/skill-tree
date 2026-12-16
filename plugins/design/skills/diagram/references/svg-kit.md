# SVG kit

A minimal starting point. Copy the skeleton, then add nodes and arrows from the parts
below.

## Skeleton

```svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240"
     role="img" aria-labelledby="t d" font-family="system-ui, sans-serif" font-size="14">
  <title id="t">The card number never reaches our servers</title>
  <desc id="d">The checkout page sends the card to the payment provider, which returns a
  token; only the token goes to the orders API.</desc>
  <style>
    svg   { --ink: #1f2328; --muted: #59636e; --fill: #f2f3f5; --line: #8c959f; --accent: #0969da; color: var(--ink); }
    @media (prefers-color-scheme: dark) {
      svg { --ink: #e6edf3; --muted: #9198a1; --fill: #1c2128; --line: #6e7681; --accent: #4493f8; }
    }
    .node  { fill: var(--fill); stroke: var(--line); stroke-width: 1.5; }
    .hot   { stroke: var(--accent); }
    .label { fill: currentColor; text-anchor: middle; dominant-baseline: middle; }
    .verb  { fill: var(--muted); font-size: 12px; text-anchor: middle; }
    .edge  { stroke: var(--line); stroke-width: 1.5; fill: none; marker-end: url(#arrow); }
    .edge.hot { stroke: var(--accent); marker-end: url(#arrow-hot); }
    .back  { stroke-dasharray: 4 4; }
    .head  { fill: var(--line); }
    .hot-head { fill: var(--accent); }
    .lifeline { stroke: var(--line); stroke-dasharray: 2 4; }
  </style>
  <defs>
    <marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5"
            markerWidth="7" markerHeight="7" orient="auto-start-reverse">
      <path class="head" d="M0,0 L10,5 L0,10 z"/>
    </marker>
    <marker id="arrow-hot" viewBox="0 0 10 10" refX="9" refY="5"
            markerWidth="7" markerHeight="7" orient="auto-start-reverse">
      <path class="head hot-head" d="M0,0 L10,5 L0,10 z"/>
    </marker>
  </defs>

  <!-- nodes and edges go here -->
</svg>
```

The `<style>` block keeps every color in one place, and the dark-mode block swaps them.
If the SVG is pasted inline into an HTML page that already defines these variables, delete
the `<style>` rules for `svg` and keep the class rules.

## A box with a label

Center of the box is (x + w/2, y + h/2); put the label there.

```svg
<rect class="node" x="20" y="90" width="140" height="56" rx="6"/>
<text class="label" x="90" y="118">Checkout page</text>
```

Highlighted node: add `hot` to the rect's class.

## An arrow with a verb

Run the line from the right edge of one box to the left edge of the next, and put the
verb centered above it.

```svg
<path class="edge" d="M160,118 H240"/>
<text class="verb" x="200" y="108">sends card</text>
```

One bend: `d="M90,146 V190 H330"`. Return path: add `back` to the class.

## Sequence parts

A lifeline per party, then arrows in time order, 40px apart.

```svg
<text class="label" x="100" y="20">Browser</text>
<line class="lifeline" x1="100" y1="36" x2="100" y2="220"/>
<path class="edge" d="M100,60 H300"/>
<text class="verb" x="200" y="52">1. submit order</text>
```

## Layer band

Full-width bands stacked top to bottom, 12px apart; the name on the left.

```svg
<rect class="node" x="20" y="20" width="600" height="48" rx="6"/>
<text class="label" x="80" y="44">UI</text>
```

## Neutral palette

| Variable | Light | Dark | Used for |
|---|---|---|---|
| `--ink` | `#1f2328` | `#e6edf3` | Node labels, title |
| `--muted` | `#59636e` | `#9198a1` | Arrow verbs, notes |
| `--fill` | `#f2f3f5` | `#1c2128` | Node background |
| `--line` | `#8c959f` | `#6e7681` | Strokes and arrowheads |
| `--accent` | `#0969da` | `#4493f8` | The one highlighted path or node |
