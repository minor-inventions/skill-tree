# Logic prototype

A small terminal app the owner drives by hand, for rules, states and data changes that
look fine written down but go wrong on real cases. If the question is about how something
looks, use `ui.md` instead.

## Build

1. **Language.** Whatever the repo already uses, with its existing tooling. Don't add a
   runtime or package manager. If the repo has no obvious runtime, ask.

2. **Put the logic in a small pure module**, separate from the terminal code, shaped so it
   could move into production code later with little change. Pick the shape the question needs:
   - a reducer, `(state, action) -> state`, for discrete events on one state value;
   - an explicit state machine, when "what's allowed right now" is part of the question;
   - plain functions over a plain data type, for transformations with no current state;
   - an object with a few methods, when the logic really owns ongoing state.

   The module does no I/O and prints nothing. The terminal app calls into it; nothing
   calls back out.

3. **Write the smallest terminal loop that shows the state.**
   - Keep one in-memory state object.
   - Each turn: clear the screen, redraw the whole frame, read one key or line, call the
     module, repeat until quit. Redraw, don't append, so the view stays put.
   - The frame, top to bottom: the current state, one field per line or as formatted
     JSON, with field names in bold and derived values dimmed; then the available keys,
     e.g. `[a] add item  [c] cancel order  [t] advance clock  [q] quit`.
   - Plain ANSI codes are enough (`\x1b[1m` bold, `\x1b[2m` dim, `\x1b[0m` reset). Only use
     a styling library if the repo already has one.
   - The whole frame fits on one screen.

4. **Hand it over** with the run command. Watch for "that shouldn't be possible" and "I
   thought it would do X". Those are flaws in the idea, which is what you're looking for.
   Add actions when asked.

## Example frame

```
ORDER
  status:     cancelled
  items:      2
  discount:   SPRING10 (held)
  refund due: 18.00
  (hours since cancel: 3)

[r] restore  [t] +1 hour  [n] new order  [q] quit
```

## Avoid

- Building for later. It answers one question.
- Letting terminal code leak into the module. If the module prints or prompts, it's no
  longer liftable.
- Keeping the terminal app. Only the module might be worth a second look.
