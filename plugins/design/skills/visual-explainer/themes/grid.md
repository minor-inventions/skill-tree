# Grid theme

Strict, geometric, confident. A modular grid, very large type, flat blocks of primary
color, thick rules. Every element has a job. Good for one bold claim or a set of
principles.

## Variables

Light (on `:root`):

```css
--bg:          #FFFFFF;
--surface:     #FFFFFF;
--surface-2:   #EFEFEC;
--text:        #121212;
--text-muted:  #121212;  /* no grey text; separate by size and weight */
--border:      #121212;  /* structural rules, 4 to 8px */
--accent:      #D7322A;  /* red */
--accent-2:    #1F3F7A;  /* blue */
--ok:          #1F3F7A;
--warn:        #F2C200;  /* yellow */
--err:         #D7322A;
--on-accent:   #FFFFFF;  /* text on red or blue blocks */
--on-warn:     #121212;  /* text on yellow blocks */
--font-display: "Jost", "Helvetica Neue", Arial, sans-serif;
--font-body:    "Helvetica Neue", Arial, sans-serif;
--font-mono:    "Space Mono", ui-monospace, monospace;
--radius:      0;
--shadow:      none;
```

Dark (inside `@media (prefers-color-scheme: dark)`): black and white trade places; the primaries
stay, lifted a little for contrast.

```css
--bg:          #121212;
--surface:     #121212;
--surface-2:   #1F1F1F;
--text:        #FFFFFF;
--text-muted:  #FFFFFF;
--border:      #FFFFFF;
--accent:      #EE4A3F;
--accent-2:    #5584D0;
--ok:          #5584D0;
--warn:        #F2C200;
--err:         #EE4A3F;
--on-accent:   #FFFFFF;  /* same in both schemes */
--on-warn:     #121212;  /* same in both schemes */
```

Text on a colored block always uses `--on-accent` or `--on-warn`, never a hard-coded
black or white.

## Look

- **Grid**: 12 or 6 columns with consistent gutters, sometimes shown as thin rules.
  Asymmetric spans; balance by weight, not mirroring. Break the grid only to make a point.
- **Type**: very large versus very small, little in between. Display type at 96px or more
  acts as structure. Headings line-height about 1; body 1.5. A section label may run
  vertically.
- **Color**: large flat blocks, no gradients, no tints. One primary per section, at most
  two colors per layout. Black and white do the structural work.
- **Shapes and rules**: circles, squares and bars as structure; overlaps for depth. Thick
  rules divide zones; 1px rules only in tables.
- **Controls**: rectangular color blocks; hover inverts or switches primary.
- **Motion**: almost none. A section may slide in once; nothing loops.

## Voice

Short declarative sentences. Active voice. No hedging. "Cache first. Then measure."
