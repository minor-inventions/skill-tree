---
name: decisions
description: Decide whether a choice deserves a decision record, then write it (numbered file, status, superseding an older record, index) and keep the project glossary straight (one name per concept, words to avoid). Ships a script that prints the next record number. Use when a change adds a dependency, a network call, a permission, a storage or privacy rule, or deliberately goes against the obvious approach; when someone says "record this decision", "write a decision record", "write an ADR", "add this to the glossary", or "what do we call this"; or when `grill` or `product-compass` settles something durable.
---

# Decisions

Two jobs that sit together: recording why a hard-to-undo choice was made, and keeping the
words the project uses for its own concepts consistent.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People and Decisions and docs sections. If it's missing or a
field is empty, read the code and ask.

From the house file you need the decision records folder, the glossary path, and who
decides product questions versus engineering ones. If the folder or glossary is "none
yet", ask before creating one, and suggest `docs/decisions/` and `docs/glossary.md`.

## Does it deserve a record?

Write one only when all three hold:

1. **Hard to reverse.** Changing your mind later costs real work.
2. **Surprising without context.** Someone reading the code later would ask "why on
   earth is it done this way?"
3. **A real trade-off.** At least two workable options existed, and one won for stated reasons.

Miss any one and skip the record; the issue or PR carries it. Typical qualifiers: a
dependency that's costly to swap, a new network call or permission, a rule about what's
stored or logged, a boundary between modules, a deliberate break from the obvious
approach, a constraint the code can't show, an alternative rejected for non-obvious
reasons.

If you weren't asked to record decisions, propose it and wait for a yes.

A **hazard** isn't a decision: nothing was weighed, the ground is simply dangerous ("this
API returns 200 on failure"). That belongs as a warning line in `CLAUDE.md` / `AGENTS.md`
or a code comment, not a record.

## Writing a record

1. **Read what's there.** List the folder, read the index, and open any accepted record
   in the same area. A change that goes against one needs a fresh record replacing it, and
   the decider has to sign off before any code is written.
2. **Number it.** Run the bundled script against the folder:
   ```sh
   <this skill's folder>/scripts/next-number.sh <decisions folder>
   ```
   It prints the next four-digit number (e.g. `0007`). Never guess.
3. **Name it** `NNNN-short-kebab-slug.md`.
4. **Fill it in** using `references/record-format.md`. Keep it short: what forced the
   choice, what was decided, what it costs.
5. **Status** starts as `proposed`. It becomes `accepted` only when the right person
   agrees (product calls: the product decider; engineering calls: whoever the house file names for engineering calls, else the code reviewer, per
   the house file). Say in the PR who agreed and where.
6. **Update the index** (see the format reference).

### Superseding

Accepted records aren't rewritten. To change one, write a new record with
`supersedes: NNNN`. In the old one, change only the status to `superseded` and add
`superseded-by: MMMM`. Leave its body alone.

### Number collisions

A number is only safe against the tree you scanned. Two branches open at once can pick
the same one. Before merging, rebase, rerun the script, and rename if your number was
taken. If a duplicate reaches the base branch, the one merged first keeps it; the other
is renamed and every link to it updated. Numbers are never reused, and gaps are fine.

## Keeping the glossary straight

The glossary holds the project's own nouns: the concepts specific to this product, not
general programming terms. Format and rules are in `references/glossary-format.md`.

While designing or reviewing:

- **Conflict:** a term used in conversation or code contradicts the glossary. Stop and
  settle which is right before going on.
- **Overload:** one word means two things, or two words mean one thing. Propose a single
  name and list the others as words to avoid.
- **Fuzzy edge:** invent concrete edge cases that force the boundary between two close
  concepts ("is a draft order an Order?").
- **Check the code.** When someone says how the system works, confirm the code agrees.
  Code shows what happens, not why; capture the reason from people, not from guesses.

Write a term down as soon as it's settled. Don't save them up.

## Also update

- `CLAUDE.md` / `AGENTS.md` if a record changes a rule stated there.
- User-facing docs if users would notice the change.
- The PR description: list the record and its status.
