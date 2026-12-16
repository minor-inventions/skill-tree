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
| `grill` | Asks about an idea in rounds, each question with a recommended answer, until nothing is ambiguous |
| `product-compass` | Head-of-product help: frames the question, weighs trade-offs, recommends. Runs only when typed |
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
| `prototype` | Throwaway code that answers one question, then gets out of the way |

**design**: shape and polish the interface.

| Skill | What it does |
|---|---|
| `concept-loop` | For a feature whose shape is open: several complete interaction models, compared, the owner picks |
| `design-loop` | Routes design work on one piece through the five stages below |
| `design-discover` | What the product already ships, past design notes, how others solve it |
| `design-define` | A one-paragraph brief with one acceptance line and the rules that apply |
| `design-develop` | Two to four different concepts on one HTML sheet |
| `design-refine` | Build, then critique the rendered result until it's clean |
| `design-deliver` | Hand off to a PR and leave a design note for next time |
| `visual-explainer` | One self-contained HTML page that explains an argument mostly in pictures |
| `diagram` | One clean inline-SVG diagram |

**upkeep**: keep the work moving.

| Skill | What it does |
|---|---|
| `handoff` | A one-page note a fresh session can pick up cold |
| `retro` | After a rough session, adds checks or notes so the same slip can't happen twice |
| `reclaim-disk` | Finds old worktrees and rebuildable caches, removes one at a time with a yes |
| `writing-for-agents` | How to write skills and CLAUDE.md files agents follow the same way every run |

The usual path runs `grill` → `to-spec` → `to-tickets` → `tdd` → `code-review` → `pr`.
Use `concept-loop` or `design-loop` when the question is what it should look like.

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
