# Decision record format

One file per decision, in the decisions folder from the house file, named
`NNNN-short-kebab-slug.md`. If the folder already has records, match their style over
this one.

## Template

```markdown
---
status: proposed          # proposed | accepted | superseded | deprecated
date: 2026-03-14
deciders: [product owner] # roles from the house file's People section
supersedes:               # NNNN, if this replaces an earlier record
superseded-by:            # filled in later, on the old record only
---

# Todo sync stores lists on the device and syncs diffs, not whole lists

**Context.** What forced the choice. Real numbers if you have them.

**Decision.** What we do, stated plainly. For a network call, spell out the data sent,
the recipient, the timing, the default (on or off), anything written to logs, and the
controls the user has.

**Consequences.** What it costs, what it rules out, and what would make us revisit it.
```

The heading is the decision written as a sentence, not a topic. "Use SQLite for local
storage", not "Storage".

A one-paragraph record is fine when that's all it needs. Add these only when they earn
their place:

- **Options considered:** when a rejected alternative is likely to be suggested again.
- **Revisit when:** a concrete trigger ("if lists exceed 10k items").

Write only what's true at this commit. Parts not yet built are marked as proposed.

## Index

Keep a table in the folder's `README.md` (create it with the first record):

```markdown
| # | Decision | Status |
|---|---|---|
| [0001](0001-local-first-storage.md) | Store todos on the device first | accepted |
| [0002](0002-diff-sync.md) | Sync diffs, not whole lists | superseded by 0004 |
```

Add the new row when you add a record, and update the status column when a record is
superseded.

## Linking

From code and docs, link the record by relative path rather than citing a bare number.
A bare number stops being unique the moment a collision slips through.
