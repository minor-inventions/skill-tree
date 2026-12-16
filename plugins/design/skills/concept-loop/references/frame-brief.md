# Brief template

Every drawer works from this one file and nothing else. Copy the template into the
working folder as `brief.md` and complete each heading. Whatever you leave blank, each
drawer will fill in differently.

```markdown
# <Flow name> brief, round <n>

## Canvas
Size and form: <e.g. 390x844 phone portrait | 1280x800 browser>, theme <light | dark>.
Start every frame by duplicating `<reference frame file>`; alter only what your model
section calls for.

## Scenario (fixed across all frames)
- Signed-in person: <display name, avatar or none>
- Starting point: <screen, scroll position, selection>
- Visible data: <exact rows, totals, prices, dates>
- Input: "<exact text typed or spoken>"
- Keys and gestures: <e.g. Enter submits, Esc dismisses, swipe left removes>
- Times on screen: <e.g. "Saved 2 min ago", 1.2 s upload>
- Status bar: <clock, battery, connection>

## Rules in force
<Pull each relevant rule from the house file's Design section and resolve it to concrete
values: font sizes, colors, radii, which icon set, copy and motion rules. Breaking any of
these counts as a defect.>

## Shared parts
<Numbered list of every element more than one model uses (header, row, primary button,
input, sheet, toast), each with size, padding, radius, color and type. Drawers use these
verbatim.>

## Models
### <n>. <Model name> -> <frame-1>, <frame-2>, <frame-3>
Summary: <what the person looks at, what they do, what remains afterwards>.
- **<frame-1>** (start): <precise state: what's tapped or pressed, what's visible>
- **<frame-2>** (result): <...>
- **<frame-3>** (aftermath): <...>

## Instructions to drawers
Save only your own model's frames, into <absolute path>. Duplicate the reference frame and
change only what your section describes. Treat the scenario and shared parts as fixed.
When a value you need is missing, send back a question instead of guessing. Finish by
listing the files you saved and any instruction above you couldn't meet.
```

## A filled-in scenario, for a todo app

Flow: sharing a list.

- Person: "Ana Ruiz", photo avatar.
- Starting point: list "Groceries", six items (milk, eggs, rye bread, lemons, olive oil,
  coffee), with "eggs" ticked.
- Input: the address "sam@example.com" typed into the invite field.
- The invite reads "Invited, waiting" until Sam accepts.

## Stress cases for final drawings

Before the spec drawings (or when drilling one undecided detail), choose the stress cases
up front and push every variant through each: a short case, an extreme case (60 items, a
200-character title), a failure, first use with nothing saved, and the moment straight
after the action. Variants that only shine in the easy case get exposed here.
