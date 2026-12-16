---
name: design-define
description: Turn a design request into a one-paragraph brief with a single acceptance line, the house design rules that apply quoted word for word, and a check for the same pattern elsewhere in the product. Use before drawing or editing any UI, when a polish request has no clear bar ("make this feel better"), or when someone asks what "done" looks like for a screen. Second stage of `design-loop`; every later round is judged against the acceptance line it writes.
---

# Design define

Writes down what this piece is for and what would make it right, before anyone draws or
edits. Short on purpose: one paragraph, one sentence, a few quotes.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People, Product and Design sections. If it's missing or a
field is empty, read the code and ask.

## 1. The brief

One paragraph, five things:

- **Who** uses this piece, and in what moment.
- **What it must do** for them, in plain words.
- **What's out**: the neighbours and states this work doesn't touch.
- **Constraints** from the house file: platform limits, product beliefs that apply.
- **Inputs** from `design-discover`, if it ran: the read, in a clause.

If the paragraph needs two paragraphs, the scope is two pieces. Say so and split.

## 2. The acceptance line

One sentence that says what would make this right. Example: "A first-time user can see
which items are shared, and with whom, without opening anything."

Take it from, in order:

1. the tracker issue for this work;
2. the comment or docs beside the component;
3. the requester, asked directly.

Don't infer one. A criterion you made up becomes the thing every round is judged against,
and it may be the wrong thing. When the issue and the code are both silent, get the sentence
from the requester before touching anything.

Every later round is judged against this line, not against the last reaction.

## 3. The rules that apply, quoted

Open the design rules, taste notes and tokens the house file names. For each rule this
piece touches:

- Quote the rule's text, not your memory of it.
- If it depends on a value, give the resolved value from the tokens file, for each theme
  if it differs.
- A copy, motion or principle rule may have no value. Say "no value" rather than hunting
  for one.

If the work seems to need a rule that doesn't exist, write "proposes a new rule:" and the
rule, then stop for the taste owner named in the house file. Rules grow by editing the
rules file with its owner, never from inside a design pass.

## 4. The counterpart check

Is the same pattern already solved elsewhere in the product? Another platform's version,
a sibling component, a shared definition both sides read from, or a written reason for a
deliberate split.

Write one line either way:

- "Counterpart: <path or component>; matches | differs in <what>."
- "No counterpart; searched <folders>."

No counterpart is a result, not a failure. Skipping the check is how two versions of one
pattern drift apart.

## Output template

```markdown
## <Piece>: design brief

<One paragraph: who, moment, what it must do, what's out, constraints.>

**Acceptance:** <one sentence> (source: <issue link | file:line | asked <who>>)

**Rules that apply:**
- "<quoted rule>" (<file>) -> <resolved value, per theme>
- "<quoted rule>" (<file>) -> no value

**Counterpart:** <one line>

**Proposes a new rule:** <rule, or "none">
```

## Done when

The brief fits in one paragraph, the acceptance line has a named source, every rule that
applies is quoted with its value, and the counterpart line is written.
