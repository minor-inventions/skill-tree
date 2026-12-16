---
name: grill
description: Interview the owner about an idea, feature, plan or design until nothing about it is ambiguous, before anything is written up or built. Asks in rounds, each question with a recommended answer; looks up facts itself and only asks about decisions; pushes back when an answer breaks the product's beliefs or scope; offers a prototype when only running code can settle a question. Use when someone describes a feature or change ("I want the app to...", "what if we..."), says "grill me", "stress-test this", "poke holes in this plan", "talk this through before we build", or when another skill needs open decisions settled. Assumes the idea is worth doing; whether it is belongs to `product-compass`, and comparing whole interaction models belongs to `concept-loop`.
---

# Grill

Turn a loose idea into a set of settled decisions. Ask until you and the owner agree on
exactly what gets built and what doesn't. Write no spec and no code while grilling.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People, Product, and Decisions and docs sections. If it's
missing or a field is empty, read the code and ask.

From the house file, note:

- who decides product questions and how they like to be asked (People);
- the beliefs to push back with, and the vision, plan and scope docs (Product). Read
  those docs now, before the first question;
- the decision records folder and glossary (Decisions and docs), so you don't reopen
  something already settled.

## Map the decisions

Picture the idea as a tree. Each decision, once made, opens the decisions that hang off
it. The **frontier** is the set of open decisions whose prerequisites are already
settled, so asking them now doesn't require assuming any reply the owner hasn't given.

## Ask in rounds

Each round, put the whole frontier to the owner at once, usually 3 to 6 questions.
For each one:

- number it;
- state the choice in terms of what the user sees or feels;
- give the options and the cost of each, briefly;
- give your recommendation, phrased so "yes" accepts it.

```
**Q2. What happens to a todo's due date when it's moved to another list?**
Options: keep it, or clear it.
Keep it: nothing lost, but stale dates follow the item around.
Clear it: tidy, but silently drops data the user typed.
Recommend: keep it. Yes?
```

If a question only makes sense once some other open question is answered, it waits for
a later round.

Once the owner replies, fold the answers into the tree, work out which decisions are
now askable, and start the following round. Keep a short running list of what's settled so the owner can see progress.

## Facts are your job, decisions are theirs

Never ask the owner something you can find out: what the code does today, which library
or API exists, how fast something is, what a config file says. Read it, run it, or send a
subagent. A lookup in progress blocks only the questions that need its result; everything else
on the frontier goes to the owner now.

When a technical choice changes the user's experience (speed, privacy, a new permission,
an extra step, cost), don't ask about the mechanism. Translate it into the effect and
ask about that.

## Push back

Say so plainly, with the reason, when an answer:

- breaks one of the beliefs in the house file's Product section;
- contradicts the vision doc or an accepted decision record;
- belongs to a later stage than the plan or scope doc puts us in now;
- adds a setting, toggle, badge or onboarding step where a good default would do;
- grows the scope without anyone saying so.

Recommend, then let the owner decide. If they overrule you, record the decision and move
on. Don't relitigate it.

## When only running code can answer

Some questions can't be settled by talking or by reading code: "does this flow feel
slow?", "which of these layouts reads better?", "is this state model too fiddly?". At one
of these:

1. Name the question and say why discussion won't settle it.
2. Recommend whether to prototype it now or later.
3. Let the owner choose.

- **Now:** run the `prototype` skill, then fold its answer back in as a settled decision.
- **Later:** add it to a "needs prototype" list and keep grilling. Only the questions
  that depend on it stay blocked. Offer it again as the rest of the tree closes.

## Finish line

You're done when the frontier is empty and the "needs prototype" list is empty (each item
prototyped or decided outright), with nothing silently assumed.

Then play it back in 15 lines or fewer:

- what it does;
- what it deliberately doesn't do;
- how we'll know it works;
- anything still parked, and why.

Ask the owner to confirm. Don't act on the result until they do.

## Next step

- Shape is settled: suggest `to-spec`.
- The overall shape is still open (several quite different ways the feature could work,
  none clearly right): suggest `concept-loop` instead.
- The session settled a term, a boundary, or a hard-to-reverse trade-off: offer
  `decisions` to record it.
