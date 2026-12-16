---
name: design-discover
description: Gather prior art for one UI problem before designing it: the components the repo already has for it, what earlier design notes and decisions concluded, and how other products handle it. Ends with a take-and-avoid shortlist and a short read of where the answer probably lies. Use before drawing a new screen or component, when someone asks "how do others handle this", wants examples or a scan of competitors, or wonders whether an idea goes against common practice. First stage of `design-loop`.
---

# Design discover

Finds out what a good answer to this UI problem already looks like, before anyone draws.
Critiquing finished work belongs to `design-refine`.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Design and Decisions and docs sections. If it's missing or a
field is empty, read the code and ask.

Look in three places, in order. Most of the time the first two are enough.

## 1. The repo's own components

Something the repo already ships for this job outranks any outside example: it exists,
it's tested, and it already matches the product.

- Locate the component inventory. The house file's tokens or rules docs often link it; if
  not, search the UI source. Note anything covering this job, fully or partly.
- **Read the comments, not only the exports.** Teams often explain a design choice right
  beside the code: which situation a style is meant for, the reasoning behind a number,
  other screens that met the same problem. If a shared component's comment describes your
  exact case, you're done searching.
- **Watch for private copies.** When one screen carries its own version of a shared
  component, someone tuned it for a goal the shared one doesn't serve. That gap is often
  the actual defect.

## 2. Earlier decisions

Check these before looking outside, so settled questions stay settled.

- Design notes from past loops, at the path the house file gives.
- Decision records for this area, in the house file's decision records folder.
- The tracker issue that requested this work, and issues linked from it.

## 3. Other products

Helpful, not required. Use whatever is on hand: a screenshot-library tool, web search,
or references the owner keeps. If nothing is available, note that the outside search
didn't happen and continue; sections 1 and 2 still make a complete pass.

- Query **a single, concrete pattern at a time**. Break a broad request into two to four
  separate patterns (say, "shared-list empty state", "inline email invite", "pending
  invite row") and look each one up.
- Phrase patterns in the requester's words, not internal jargon they never used.
- Link every screen you mention; colleagues may not be able to rerun the search.
- Include how the platform itself handles the same job. It's frequently the best example.

## Output

A shortlist. Each item gets a link or path, a note on what's worth borrowing, and a note
on what to steer clear of. If an item has nothing to steer clear of, study it again.

Finish with **the read**: a few sentences on where common practice agrees, where it's
still unsettled, which of the repo's components come closest, and what options remain as a
result. `design-define` and `design-develop` start from it.

## Where the shortlist goes

Outside examples are the hardest part for anyone else to find again. When the read
influenced a decision, post the linked shortlist as a comment on the tracker issue. Record
the decision itself in the design note from `design-deliver`, or in a comment by the code,
and keep it separate from the list of links.

## Done when

- Components, past notes and decision records have been checked.
- The outside search ran, or the report says it couldn't.
- Every item has something to borrow and something to avoid.
- The read narrows the options, or states clearly that it can't.
