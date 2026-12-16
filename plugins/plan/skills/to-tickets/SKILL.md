---
name: to-tickets
description: Break a spec issue into thin end-to-end tickets, each small enough for one agent session, each with its blockers and a label (`ready-for-agent` or `needs-human`). Shows the plan first and creates issues only after a yes, blockers first so links use real numbers. Use after `to-spec`, or when someone says "break this down", "make tickets", "split this into issues", or "plan the work".
---

# To tickets

Split a spec into tickets an agent can each finish, start to end, in one fresh session.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its People, Code, and Tracker sections. If it's missing or a
field is empty, read the code and ask.

From the house file you need the tracker and repo (or team), the label names (defaults
`ready-for-agent`, `needs-human`), the full check command, and where tests usually live.

## 1. Gather

Pull up the spec, including every comment on it. On GitHub:

```sh
gh issue view <N> --repo <owner/repo> --comments
```

On Linear, use the available Linear tool or MCP. Then read the code the spec touches.

Hunt for groundwork that would shrink everything after it: a refactor, a new interface,
a test harness at the seam. That groundwork becomes ticket one, so the feature work
that follows is simple.

## 2. Slice thin and end to end

Every ticket runs through all the layers it touches (logic, storage, UI, tests) and
finishes with a result someone can observe. Avoid horizontal layers like "every model
first, every screen later".

- **One session each.** If a fresh agent couldn't hold the whole ticket in its head and
  finish it, split it.
- **Finishes passing, with proof.** The full check is green and something shows the
  behavior works: a test named for it, a screenshot, a short recording, command output.
- **Groundwork before features.**
- **Sweeping renames get special handling.** Introduce the new name alongside the old,
  migrate callers a batch at a time, and only then remove the old name. Give each stage
  its own ticket, and make sure the build passes after every one.

## 3. Blockers

For each ticket, list only the tickets that truly must land before it. Anything with no
blockers can start now, in parallel worktrees. Don't chain tickets in a line out of habit.

## 4. Label

- `ready-for-agent`: no open questions remain, so an agent with no prior context could
  start it.
- `needs-human`: only a person can unblock it, for example by making a call, supplying
  credentials or an account, paying, signing, or testing on real hardware. Open the body
  with exactly what's required from them.

Use the house file's label names if they differ.

## 5. Show the plan

Print a numbered list:

```
1. Extract a pricing function behind one interface   blocked by: none   ready-for-agent
   Once it lands: nothing visible; checkout tests run against the new seam.
2. Show expired-coupon warning at checkout            blocked by: 1      ready-for-agent
   Once it lands: a shopper with an expired coupon sees why the price didn't drop.
3. Decide coupon grace period                         blocked by: none   needs-human
   Needs: the owner to pick 0, 24h or 7 days.
```

Ask whether the sizes, the order and the human tasks look right. Keep adjusting until the
owner approves. Create nothing before that.

## 6. Publish

Create missing labels first (`gh label create ready-for-agent --repo <owner/repo>`, and
the same for `needs-human`). File the blocking tickets before the ones they block, so
every "Blocked by" line can cite an issue number that exists.

```sh
gh issue create --repo <owner/repo> --label ready-for-agent \
  --title "<ticket title>" --body-file <tmpfile>
```

On Linear, create the same issues in the house file's team, and use Linear's own
"blocked by" relation as well as the line in the body.

Ticket body:

```markdown
Spec: #<spec number>

## Goal
What a user will be able to do once this ticket is finished.

## Done when
- [ ] The spec's "Done when" items that this ticket covers
- [ ] A test at the agreed seam covers the new behavior
- [ ] `<full check command from the house file>` passes

## Blocked by
- #<N>, or "nothing, ready to start"
```

Put the real check command in every ticket, not a placeholder.

## 7. Finish

Don't edit or close the spec. List the tickets that can start now, with links.
