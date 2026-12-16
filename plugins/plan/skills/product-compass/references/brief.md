# The brief

A brief is the handoff companion to a decision: short enough to read in three to five
minutes, clear enough that design and engineering can start planning. Default to the
shortest version that still makes the decision legible. Not a long PRD.

## Sections

Compress hard. Sections don't need equal weight, and a one-line section is fine.

1. **Summary:** the recommendation in two or three sentences.
2. **Problem:** who, in what moment, what it costs them today.
3. **Outcome:** the result we want, the signal that shows it, and what must not get worse.
4. **Recommendation:** what to do and why it beats the alternatives.
5. **Options considered:** a small table works well (option, upside, cost, verdict).
6. **In scope / out of scope.**
7. **Risks and open questions.**
8. **Next steps:** what has to be decided or prototyped before building, and which skill
   comes next (`grill`, `to-spec`, `concept-loop`).

If AI is central, add: what the AI does and doesn't do, where the person takes over,
known failure cases, and how we'll check it behaves (example inputs with expected
results).

## Pictures over prose

When structure matters, show it: a comparison table, a flow, a rough screen layout, a
sequence of steps. If the owner wants a polished page to share, offer `visual-explainer`
for it, and keep that page out of the repo unless asked.

## Writing rules

- Lead with the point.
- Mark what's shipped, what's planned, and what's open. Never blur them.
- Bullets over paragraphs. No filler.
- Written for product, design and engineering alike: no unexplained jargon.
