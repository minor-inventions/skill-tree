---
name: visual-explainer
description: Build one self-contained HTML page that explains a single argument mostly in pictures (charts, diagrams, tables, timelines, before/after panels) from a conversation, plan, document or dataset. Scrolling page by default, or a keynote-style deck to present. Also draws one standalone diagram (boxes and arrows, a sequence, or layers) as inline SVG for a README, PR or doc. Use when someone asks for an explainer, a one-pager, an infographic, a visual summary, "make this easy to understand", "turn this into slides", or a walkthrough of how something works; or to "draw a diagram", "sketch the architecture", "show how these talk to each other", "draw the request flow" or "show the layers". For UI mockups use `design-loop`.
---

# Visual explainer

An explainer argues **one point, mainly through pictures**. It is not a place to unload
everything you know. Aim to move the reader from indifference to understanding using as
little text as the idea will bear.

## Pick the mode

- **Explainer** (default): an argument in pictures, as a page or a deck. Follow the rest
  of this file.
- **Single diagram**: the request is for one figure about structure or flow (parts and
  how they connect, who calls whom in what order, what sits on top of what), not a page
  making a case. Follow [the diagram guide](references/diagram.md) instead of the steps
  below, and output a standalone `.svg` file or an `<svg>` snippet.

If the request says "diagram" but needs several figures plus a point to prove, it's an
explainer; draw its figures with the diagram guide.

In explainer mode you always produce **a single self-contained HTML file**. Save it to the
house file's Scratch and prototype folder, else `.context/`, unless told where, and open
it in a browser.

When the caller specifies a type or theme, follow it. Otherwise choose from the defaults
below and don't pester the user about it.

## 1. Settle the argument first

No HTML until these are written down:

- **The sentence the page proves.** Lift it from the discussion, and ask the user only
  when the discussion doesn't contain it. Not being able to write it in one sentence means
  it's too early to draw.
- **Answer up front.** Privately, sketch the short story behind it: the common ground,
  what changed or broke, the question that follows, and the answer. That answer is your
  sentence and belongs on the opening screen. The story itself is planning only and never
  appears as page structure.
- **Three to five sections**, each making one claim in support of the sentence. Headings
  are the claims written as statements ("Batching halved the bill"), not subject labels
  ("Batching"). Skimming the headings alone should deliver the full argument.
- **A single point per section.** Two points means two sections. Resolve every thread
  inside the section where it starts.

Ready when you can write the sentence with its supporting claims listed below it.

## 2. Type and theme

These two choices don't depend on each other. Type controls navigation; theme controls
appearance. All themes provide the same set of CSS variables in light and dark variants,
and types refer to those variables by name only.

| Type | Guide | Fits |
|---|---|---|
| **Page** (default) | this file | A document you scroll; the usual case |
| **Keynote** | [keynote guide](types/keynote.md) | Slides for presenting, one point each |

| Theme | Guide | Character |
|---|---|---|
| **Notebook** (default) | [notebook](themes/notebook.md) | Hand-drawn, warm, friendly |
| **Grid** | [grid](themes/grid.md) | Geometric, large type, flat primaries |

Default to Notebook. Switch to Grid for a single bold thesis or a list of principles, or
when the user asks. Read the chosen theme's guide before building and apply all of it;
never combine themes.

## 3. Prefer pictures

Walk through the material and give each item the simplest form that makes it clear,
leaning toward a visual. Prose is for things that can't be drawn: definitions, caveats,
step-by-step reasoning.

- Something with a **shape** (a trend, a ranking, a share of a total, a comparison):
  chart.
- Something about **connections** (what links to what, what flows where, what contains
  what): diagram, following [the diagram guide](references/diagram.md) for type, labels
  and layout, with colors taken from the theme's variables.
- **Precise numbers**: table.

Also consider timelines, labelled cutaway drawings, before/after or side-by-side panels,
2x2 grids and step strips, whenever one fits better.

Build every visual with HTML, CSS and inline SVG, which keeps the page self-contained and
on theme without a charting library. Pull in a CDN library only if a particular visual
really needs it.

Every visual gets a headline stating its conclusion rather than its subject, emphasis on
the single element the conclusion depends on with everything else toned down, and labels
placed directly on the marks instead of in a key. Keep to one point per visual.

## 4. Build

- One HTML file, with inline CSS that uses only the theme's variables. Fonts may come
  from a CDN; nothing else external.
- **Match the reader's light or dark setting.** Include
  `<meta name="color-scheme" content="light dark">`. Declare the light variables on
  `:root`, and redeclare the dark ones in a `@media (prefers-color-scheme: dark)` block.
- **Route every color through a variable.** In CSS and SVG alike, colors are `var(--...)`
  or `currentColor`. Hex codes appear only inside the two variable blocks. Derive tints
  from a variable with `color-mix()` or opacity.
- Honour `prefers-reduced-motion`.

## 5. Before handing over

- **Headings only**: reading nothing but the headings (or slide titles), in order,
  conveys the argument.
- **No planning vocabulary** on the page: terms like "complication" or "through-line"
  never show up as headings or labels.
- **Blur check**: with the page out of focus, hierarchy and each section's main visual
  still stand out.
- **Text check**: anything that could have been a picture is one, and no long blocks of
  prose remain.
- **Theme check**: the page is plainly in the chosen theme, and loads without console
  errors, missing fonts or overflow.
- **Light and dark check**: switch the color scheme (browser emulation or OS setting).
  Both versions look right, with no stuck colors and no text lost against a changed
  background.

Hand the user the file path and one sentence summarising what the page argues.
