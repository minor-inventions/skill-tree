# UI prototype

Three to five structurally different versions of one piece of UI, shown in the real app,
with a small switcher to flip between them. The owner compares, picks or combines, and
the rest is deleted. If the question is about rules or state, use `logic.md` instead. If
the interaction model itself is still open, stop and use `concept-loop`.

## Where the variants live

Variants only make sense next to the real app: its header, navigation, real data, real
density. On a blank page every option looks fine.

- **Default: inside the real screen.** Render the variants where the thing actually
  lives. Data loading, routing and auth stay as they are; only the rendered part swaps. A
  brand-new section or flow step still goes where it would live.
- **Buried states count.** An empty state, an error, a loading state or a panel you can't
  link to directly still lives in a real screen. Add a little setup to reach it (step 4)
  rather than building a separate page.
- **Last resort: a throwaway page.** Only if the thing truly isn't part of any existing
  screen. Keep it inside the app's normal layout unless it must be seen on its own.

## Build

1. **Draft the variants.** Default three, at most five. Each must differ in structure:
   layout, what comes first, the main action. Colors and copy alone don't count. Each
   uses the screen's real purpose and data and the repo's own components and styles. Give
   each a key and a short name (`A: list first`, `B: summary card`, `C: two columns`). If
   two come out alike, redo one with a different layout as the brief.

2. **Switch inside the real component.** The real component reads the active variant and
   renders it. When nothing is selected, it renders exactly what ships today. Switching
   where the real code lives means the winner folds in naturally.

3. **Build the switcher.** A small floating control that sets the active variant in
   memory (it resets on reload) and shows the current key and name.
   - Make it look obviously separate from the design: high contrast, its own shadow, and
     a button to move it to another corner if it covers something.
   - Show it only in development or behind the repo's internal-only flag. That way users
     never see it even if the prototype is merged by mistake.

4. **Get to the state.** If turning the prototype on doesn't already show the right
   screen, add the smallest setup that does (seed an empty list, force the error). Undo it
   afterwards only if it would confuse later use. Never make the owner type console
   commands or seed data by hand.

5. **Hand it over** with how to open the switcher and the list of keys. The most useful
   answer usually mixes variants: "B's summary with C's actions".

6. **Fold in the winner.** Rewrite the chosen structure properly into the real component.
   Delete the losing variants, the variant read, the switcher and any setup. If you used a
   throwaway page and it won, turn it into a real one properly.

## Avoid

- Variants that differ only in color or wording. That's a tweak, not a prototype.
- Sharing too much between variants. A shared button is fine; a shared layout defeats the
  purpose.
- Wiring variants to real writes. Keep them read-only; point any action at a stub.
- Shipping prototype code as-is. It was written without tests or error handling; rewrite
  it when folding in.
