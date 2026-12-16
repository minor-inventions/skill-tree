# Writing a CLAUDE.md or AGENTS.md

Extra rules for project instruction files. Everything in `SKILL.md` holds as well.

A `CLAUDE.md` is loaded on every turn, sharing space with the system prompt and the task.
Each line has to stop an error the agent would really commit without it. Put the most
important rules first. Aim for under about 80 lines at the root; past about 120, cut.

The file advises; it can't enforce. Anything that has to hold every single time (code
style, a mandatory command, an off-limits directory) should live in a check, a CI step
or a harness hook, which the agent can't argue its way past. Prose is for what no check can express.

## Placement

- **Repo-wide rules:** the root file.
- **Rules for one part of the tree:** a nested file in that folder. Add one when the
  folder meets two or more of these: a different language or build system, its own test patterns,
  conventions the root doesn't cover, its own deploy target. Skip it if the folder is
  small enough to read whole.
- **Deep, task-specific material:** a separate doc, with one pointer line in the
  instructions file.
- A nested file holds only what is specific to its folder and never repeats the root.
  Rules that must always apply stay at the root, since a nested file loads only when the
  agent works there.
- A nested rule that contradicts the root leaves the agent holding both. Recheck the root
  when you edit a nested file.
- `@path` imports are inlined, not loaded on demand, and not every harness supports them.
  For optional depth use a plain pointer line.

## Warning lines

A warning ("trap", "gotcha") line is admitted only if all four hold:

1. **It fails silently or far away.** The failure shows up somewhere the agent won't link
   back to the edit: another environment, another screen, much later.
2. **The code doesn't reveal it.** The cause is outside the code being edited: a proxy,
   a CDN, a deploy step, a third-party SDK.
3. **No check can catch it.** If a lint rule, type, hook or CI step could, write the check
   instead and file it if you can't now.
4. **It has actually happened.** There is a PR, incident or log to point to.

Shape each entry as:

```md
- **<the hazard>**: <the safe action, or where the guard lives>. (seen: <PR, incident or
  log ref>; why: <optional pointer to the full story>)
```

For example:

```md
- **Building a date formatter from a time zone that comes from user data**: use
  `makeZonedFormatter` in `lib/time.ts`, which catches bad zones and falls back to local
  time. (seen: PR #412, one bad zone crashed the chart on every redraw)
```

It passes because the crash showed up on redraw, far from the formatter; the bad zone
came from outside data the code can't show; no lint rule knows which zones come from
users; and it happened.

### Warning, decision record or check

| The finding is | It goes in |
|---|---|
| A hazard with no decision behind it (the world simply works this way) | A warning line, if it passes the test |
| A hazard caused by a deliberate trade-off | The reasoning in a decision record; a warning line pointing to it |
| A decision with no hazard | A decision record only (see `decisions`) |
| Anything a check can catch | A check, not prose |

## Drafting a new file

Read the repo before asking anything: build and test config, lint and CI, existing docs,
any instructions files already in the tree, recent commits. Then ask, in one message,
only what the repo can't tell you: the project's purpose in a sentence, the mistakes that
keep happening, unwritten conventions, and whatever each new session seems to need
telling again. Skip the questions if the repo answered them, and say so.

Use this frame, dropping empty sections:

1. **Why:** the purpose in one sentence, plus any stance that shapes decisions ("user
   data is never deleted without an undo").
2. **What:** architecture patterns and data-flow rules the agent can't infer quickly.
3. **How:** workflow and verification steps not already listed in `package.json`,
   `make help` or similar.
4. **Warnings:** lines that pass the test above.
5. **Docs:** one pointer line per deeper doc.

Two more cuts:

- **A table of skills.** The skill list is already visible to the agent. A table
  duplicates it and goes stale.
- **Rules nobody follows.** When neither a check nor the codebase honours a rule, its
  presence tells the agent the whole file can be ignored.

## Auditing an existing file

Same work, plus a line-by-line comparison against what you found: mark lines the code
already makes obvious, lines that are stale, and warnings that are missing. Report the
line count, name the weakest lines you would cut next, and let the owner choose.
