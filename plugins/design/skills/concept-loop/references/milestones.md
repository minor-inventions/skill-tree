# Milestone guide

Split the chosen model into releases. Small ones become a ticket via `to-tickets`; larger
ones each get their own issue via `to-spec`.

```markdown
## Release 0: <name>
**A user can now:** <the complete thing they can do>
**Blocked by:** <PRs to wait for, new settings or components; ideally nothing>
**Proof it worked:** <what the owner can check: a state screenshot, a measured time,
a count, a newcomer finishing unaided>
**Guardrail:** <one number that must hold, e.g. time to first screen>

## Release 1: <name>
...
```

## Slicing rules

- Release 0 runs in the real app with real data, end to end. Pure groundwork isn't a
  release; fold it into the first release that needs it.
- After any release the app still works fully. Nothing half-moved, no screen missing a
  state it had before.
- Sequence by how often people hit the problem. A daily annoyance comes before a screen
  seen once.
- If a release edits files another open branch is editing, mark it "after #N merges".
- Proof uses what the product can measure today. When there's no analytics, point to
  something observable on a device or in a test run.
