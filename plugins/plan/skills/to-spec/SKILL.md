---
name: to-spec
description: Write an agreed feature up as one tracker issue with a plain-language top half (problem, what we're building, a "Done when" list a person can check by hand, what we're not doing) and a short section for agents. Shows the draft and publishes only after a yes. Takes the result of `grill`, `concept-loop` or `product-compass`. Use right after one of those, or when someone says "spec this", "turn this into a spec", "write it up", or "make an issue for this".
---

# To spec

Condense a feature that's already been agreed into one issue. You're writing down
decisions, not making new ones. One loose end left? Ask about it directly. More than
one? Send the owner back to `grill`.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People, Product, Code, Tracker, and Decisions and docs
sections. If it's missing or a field is empty, read the code and ask.

## Steps

1. **Check against the code.** Read the parts of the code the feature touches, so the
   spec describes how things work today. Use the names the code and the glossary already
   use. Skim the decision records folder for anything the feature depends on or bends.
2. **Pick the seam.** Choose the highest-level public interface where the behavior can be
   tested (the house file's "Where tests live / the usual seam" is the default). One seam
   is ideal; fewer is better. Describe it in plain words, e.g. "given a cart with an
   expired coupon, checkout returns the full price and a warning".
3. **Draft.** Fill in the layout below. The upper sections are for whoever decides
   product questions, so keep them free of jargon and code. The last section is for the
   agents who will build it.
4. **Show the draft.** Print it in chat and invite edits. Nothing gets published until
   the owner clearly agrees.
5. **Publish** to the tracker (see below).
6. **Hand off.** Share the link to the new issue, and point to `to-tickets` as the next
   step.

## Layout

```markdown
## The problem today
A short account, from the user's point of view, of where things go wrong now.

## The change
Two to four short paragraphs describing how using the product will feel once this ships.

## Done when
- [ ] Checks a person can do by hand, or see in a screenshot or recording
- [ ] Speed or size limits where they matter ("500 todos load in under a second")
- [ ] The failure cases (offline, empty state, no permission, bad input)

## Out of scope
Things we chose to leave out, listed so no one builds them by accident.

## Agent notes
- Modules involved: which parts change, and the interfaces between them.
- Test seam: the seam picked in step 2, plus what the tests assert there.
- Settled choices: technical calls made while grilling, each with its reason.
- Risky edges: anything touching privacy, permissions, network calls, money or data
  that can't be recovered.
```

## Publishing

Take the tracker and repo from the house file's Tracker section. The spec label is
`spec` unless the house file names it differently.

**GitHub Issues (default):** save the body to a temporary file (inline bodies tend to
lose their formatting), then:

```sh
gh issue create --repo <owner/repo> --label spec \
  --title "<the user-visible result, in everyday words>" --body-file <tmpfile>
```

A missing label makes that command fail, so create it beforehand with
`gh label create spec --repo <owner/repo>`.

**Linear:** use whichever Linear tool or MCP is available to file it in the house file's
team, with the same title, body and label. With no such tool, print the finished issue
for the owner to paste in, and tell them that's what you did.

## Rules

- **Describe behavior, not files.** Paths and code snippets rot quickly; refer to
  modules and what they do instead.
- **Each "Done when" line has to be something you can verify.** "Feels fast" fails that
  test. "Typing `milk` and pressing Enter puts 'milk' at the top of the list" passes.
- **Costly things go where the decider reads.** A new network call, a new permission, a
  paid service, or a clash with one of the house file's product beliefs belongs in the
  upper sections, not buried in the agent notes.
- **Name the issue after the user's gain.** "Undo a deleted todo" rather than "Add
  soft-delete column".
- **A yes comes before publishing.** Changing a draft in chat costs nothing; filing an
  issue sends notifications.
