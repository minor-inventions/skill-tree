# Notebook theme

A page that looks drawn by hand in a good notebook: warm paper, ink lines that wobble a
little, highlighter fills. Friendly and human. The default theme.

## Variables

Light (on `:root`):

```css
--bg:          #FBF6EC;  /* warm paper */
--surface:     #FFFDF8;  /* a sheet laid on the page */
--surface-2:   #F3ECDD;  /* recessed wash */
--text:        #24201B;  /* pencil */
--text-muted:  #5E574D;  /* soft graphite */
--border:      #24201B;  /* ink; borders are dark, not grey */
--accent:      #B8471B;  /* rust */
--accent-2:    #2E5AA8;  /* ink blue */
--ok:          #2F7A3E;
--warn:        #A86A12;
--err:         #B8471B;
--font-display: "Caveat", cursive;
--font-body:    "Kalam", "Patrick Hand", cursive;
--font-mono:    ui-monospace, "SF Mono", Menlo, monospace;
--radius:      12px;     /* vary it per corner for wobble */
--shadow:      2px 3px 0 rgba(0,0,0,0.14);  /* hard offset, no blur */
```

Dark (inside `@media (prefers-color-scheme: dark)`): the same notebook at night, chalk on
dark paper.

```css
--bg:          #1F1B16;
--surface:     #29241D;
--surface-2:   #322C24;
--text:        #EEE6D8;  /* chalk */
--text-muted:  #B3A896;
--border:      #EEE6D8;
--accent:      #F0874E;
--accent-2:    #86A9EE;
--ok:          #73C98A;
--warn:        #E2AE4E;
--err:         #F0876A;
--shadow:      2px 3px 0 rgba(0,0,0,0.55);
```

Load the two hand fonts from Google Fonts. Keep body text in the most legible hand; use
the display hand for headings and margin notes only.

## Look

- **Strokes**: lines a touch uneven, never a crisp 1px rule. Use SVG paths with slight
  jitter, or vary `border-radius` per corner (for example
  `240px 14px 220px 16px / 16px 220px 14px 240px`). Dashed outlines read as sketched.
- **Fills**: highlighter washes, the hue at 30 to 50% opacity in light mode and 12 to 20%
  in dark mode, made with `color-mix()` from the variables.
- **Layout**: loose, not grid-locked. Cards may tilt between -1 and 1 degree. Asymmetry is
  welcome at the top of the page.
- **Decoration**: hand-drawn arrows between elements, small margin notes ("<- this one"),
  line icons with uneven stroke. A faint paper grain from an SVG noise filter.
- **Motion**: strokes may draw in once on load (`stroke-dashoffset`); a tiny wobble on
  hover at most. All of it off under `prefers-reduced-motion`.

## Voice

Conversational and short, like notes to a friend. "Here's the trick: it only runs once."
Not "Leverage a single-execution paradigm."
