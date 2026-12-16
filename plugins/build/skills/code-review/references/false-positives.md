# Known false positives

The scorer reads this before scoring. Most of the value comes from repo-specific entries,
so each repo should grow its own list here (or in a file the house file points to). Add a
line only when someone agrees a finding was a false alarm; never add one silently.

## General patterns

| Looks like | Why it usually isn't |
|---|---|
| Loose types or casts inside test files | Tests build partial fakes on purpose. Production-code type rules don't apply. |
| A test changed in the same PR as the behavior it covers | That's updating the test to the new intent, not hiding a failure. |
| "Add a test for this" with no named risk | Coverage nagging. Only counts when a specific untested branch is the evidence for a real bug. |
| Missing null check right after the value was validated or created | Check the lines above before flagging. |
| Missing input validation in an inner function | Often done once at the boundary (the route handler, the CLI parser). Flag the boundary if it's missing there. |
| An effect or init hook with an empty dependency list | Usually a one-time setup on mount (focus, a third-party widget, a subscription with cleanup). Fine if it cleans up. |
| A cancelled flag or abort controller in a data fetch | That's the race being handled, not a race. |
| A container that stays mounted while a loading overlay sits on top | Often required by libraries that initialize once on mount. |
| Theme files using light/dark variants that components are told to avoid | Rules for components don't apply to the theme definitions themselves. |
| A pre-existing problem in a line the diff only moved or reformatted | Not introduced here. Mention once as a follow-up at most. |
| Anything the full check command already fails on | The check will catch it; a review comment is noise. |

## This repo

Add entries below as `Looks like` / `Why it isn't`, each tied to a decision or doc if
there is one.

| Looks like | Why it isn't |
|---|---|
