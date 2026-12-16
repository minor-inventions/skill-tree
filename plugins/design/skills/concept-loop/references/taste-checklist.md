# Taste checklist

Unguided, a model produces the statistical middle of every interface it has absorbed.
Any single default is defensible. A screen built entirely from them looks unowned, as if
no one made a call. Prevent that in two moves: make the visual decisions explicitly before
drawing, and afterwards audit the result against the list of usual suspects below.

## 1. One reference product

- The owner chooses a single main reference whose feel they want. Capture four to six
  traits from it in specific terms ("a single serif line per screen, never bold" beats
  "elegant").
- Other products can each contribute a named detail or two, no more. An even blend of
  many references is a giveaway in itself.
- Borrow ideas only. Logos, illustrations, exact palettes and licensed fonts stay where
  they are.
- Study actual screenshots rather than recollection.

## 2. Tokens come first

Save `tokens.md` alongside the other working notes. Drawings may use these values and
nothing else. When the house file already names a tokens file, build from it.

```markdown
## Color: four to six roles
- surface: <hex>  page background, faintly tinted (avoid #FFFFFF)
- ink:     <hex>  main text, a tinted near-black (avoid #000000)
- muted:   <hex>  secondary text, 4.5:1 or better against surface
- line:    <ink, low alpha>  dividers, used only where grouping needs help
- accent:  <hex>  reserved for a single purpose: <primary action | live state>
- dark theme: identical role names; elevated layers get lighter rather than shadowed

## Type: two voices
- display: <family>, <weight>, <size>, <tracking>; appears once per screen at most
- ui: <platform or product UI family> at body, secondary and heading sizes; tabular figures
- display at least 2.5 times body size, so the contrast is unmistakable

## Shape and spacing
- corner radius per role (container, group, control), nested corners concentric
- spacing steps 4, 8, 12, 16, 24, 32, 48; gaps between groups visibly wider than inside them
- elevation: <flat within the page | platform material for anything floating>

## Hand-made mark
<the one crafted element on this screen, and its location>
```

## 3. Usual suspects

Fix any of these before the owner looks.

| Suspect | Replacement |
|---|---|
| The standard startup sans, or a trendy serif with one italic word in the headline | The platform or product UI font. A display font only when `tokens.md` names one and gives a reason |
| Centered hero with tagline, grey sub-line and two buttons | Left-aligned layout: sidebar plus content, or an asymmetric split |
| Each block boxed in an identical bordered card | Group by spacing, alignment and a heading; box only things the user acts on |
| Small all-caps tracked labels everywhere | Sentence-case headings distinguished by weight, or no label at all |
| Check-mark circles, numbered rings, status badges | Words at the spot where the action happened ("Sent"), plus a small icon if useful |
| Initial-letter squares standing in for avatars or app icons | The real picture, or nothing; the name identifies the row |
| Ornament with no meaning: blobs, glows, patterned backgrounds, gradients, icon tiles | Keep an ornament only if one word explains what it means |
| Indigo or violet accent spread across everything; grey text on grey | A single accent with a single purpose; neutrals warmed or cooled toward the surface |
| Uniform size and weight throughout | One focal point; reach for weight and color before size |
| "Welcome to", "Get started", "Unlock", "Supercharge" | State the screen's purpose plainly, in the product's own voice |
| Happy path only | Draw empty, loading, overflowing, failure and first-use states too |
| Conventions from a different platform | The host platform's controls, menus and pointer behaviour |
| Everything fades up, or nothing ever moves | A single purposeful moment of motion |
| Shadows under in-page cards | Separate layers by tone; floating panels use platform material |

## 4. Finishing details

- Figures that line up (tabular numbers) for times, money and counts. Proper ellipsis (…)
  and typographic quotes.
- Build dividers by lowering the ink's opacity instead of introducing another grey.
- Body copy between 45 and 75 characters per line.
- Keep corners concentric: an inner radius is the outer radius less the padding.
- Trim copy by about a third and see if it improves; if so, trim again.
- Treat dark theme as its own design, not a color inversion. Each elevated layer should be
  visibly lighter than the one beneath, with a fine line marking the boundary. Raise the
  accent's brightness only enough for its text to read, holding the hue steady. Secondary
  text takes the muted token, never a default system grey.
- Use native windows, controls and menus. Put the product's personality into content
  instead: the display line, what the accent is for, the hand-made mark, the empty state.

## 5. Audit loop

1. Render each frame and capture a screenshot.
2. Give a subagent with no hand in the drawing three things: the screenshots, `tokens.md`
   and the suspects table above. Ask it to list every suspect it finds (frame, element,
   table row), every value absent from the tokens, and every element whose purpose it
   cannot sum up in a word.
3. Correct, re-render and audit again. Stop when the list comes back empty, or when each
   leftover item has a written justification.
4. Present the frames to the owner with a sentence per screen explaining what makes it
   recognisably theirs.
