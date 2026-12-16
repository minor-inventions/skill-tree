# Skill Tree

Agent skills for planning, building, designing and looking after a software project,
packaged as a Claude Code plugin marketplace. Made by Minor Inventions.

The skills are generic. Anything specific to your product (who decides, how to run the
tests, which tracker, where the design rules live) goes in one short **house file** in
your repo, and every skill reads it.

## Install

```
/plugin marketplace add minor-inventions/skill-tree
/plugin install plan@skill-tree
```

Install `build@skill-tree`, `design@skill-tree` and `upkeep@skill-tree` the same way, or
only the ones you want. From a shell: `claude plugin marketplace add minor-inventions/skill-tree`
then `claude plugin install plan@skill-tree`. Skills show up with the plugin as a prefix,
for example `/plan:grill`.

## What's in each plugin

**plan**: settle what to build.

| Skill | What it does |
|---|---|
| `grill` | Settles the open decisions of an idea worth doing, in rounds, each question with a recommended answer |
| `product-compass` | Is this the right problem, and should we do it at all? Frames it, weighs trade-offs, recommends. Runs only when typed |
| `to-spec` | Writes the agreed feature up as an issue with a plain-language "Done when" |
| `to-tickets` | Splits a spec into thin tickets, each sized for one agent session |
| `decisions` | Writes decision records and keeps the glossary straight; ships a numbering script |

**build**: make it and ship it.

| Skill | What it does |
|---|---|
| `tdd` | Test-first, one red-green slice at a time, at an agreed seam |
| `diagnosing-bugs` | Reproduce first, rank guesses, fix with a regression test |
| `code-review` | Reviews a diff against the spec and the repo's standards, then drops low-confidence findings |
| `review-triage` | Sorts review comments into must fix, worth fixing, push back and follow-up, then waits for a yes |
| `pr` | Opens a PR a non-engineer can read: what changes, proof, and how easy it is to undo |
| `resolving-merge-conflicts` | Resolves each conflict from what both sides meant |
| `architecture` | Finds modules that could do more behind a smaller interface, and talks it through first |
| `prototype` | Throwaway code that answers one question only running code can settle, then gets out of the way |

**design**: shape and polish the interface.

| Skill | What it does |
|---|---|
| `concept-loop` | For a feature whose shape is open: several complete interaction models, compared, the owner picks |
| `design-loop` | One piece of a decided design through discover, define, develop, the owner's pick, refine and deliver; also a review-only design verdict |
| `visual-explainer` | One self-contained HTML page that explains an argument mostly in pictures, or one clean inline-SVG diagram |

**upkeep**: keep the work moving.

| Skill | What it does |
|---|---|
| `handoff` | A one-page note a fresh session can pick up cold |
| `retro` | After a rough session, adds checks or notes so the same slip can't happen twice |
| `reclaim-disk` | Finds old worktrees and rebuildable caches, removes one at a time with a yes |
| `writing-for-agents` | How to write skills and CLAUDE.md files agents follow the same way every run |

## From idea to concept

Each skill does one step and hands to the next:

```
idea → product-compass → grill → concept-loop → to-spec
                           │          │
                           └──────────┴→ prototype
```

- `product-compass`: is this the right problem, and should we do it at all? Skip it when
  the answer is obvious.
- `grill`: settle the open decisions of an idea already worth doing.
- `concept-loop`: when how the feature works is still open, compare whole interaction
  models and get a pick. Skip it when the shape is already agreed.
- `prototype`: called from `grill` or `concept-loop` for a single question only running
  code can settle.
- `to-spec`: write the result up as one issue.

From there the usual path runs `to-spec` → `to-tickets` → `tdd` → `code-review` → `pr`.
Use `design-loop` for one piece of an already-decided design.

## The house file

1. Copy [`templates/house.md`](templates/house.md) to `docs/agents/house.md` in your repo.
2. Fill in what applies and delete the rest. A few lines is fine to start: who decides,
   the test and check commands, and your tracker.
3. If you keep it somewhere else, add a line to your `CLAUDE.md` or `AGENTS.md` saying
   where.

When a field is empty, a skill reads the code and asks you. The tracker defaults to GitHub
Issues; set it to Linear in the house file if that's what you use.

## License

MIT. See [LICENSE](LICENSE).
