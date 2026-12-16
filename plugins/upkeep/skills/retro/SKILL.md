---
name: retro
description: Review a coding session for errors, slow stretches and moments the owner had to step in, then propose changes to the repo's checks, docs and skills so those don't recur. Prefers an automated check over a written rule. Proposes first and applies only what the owner approves. Use after a rough or lengthy session, when a bug got past review, when agents keep searching for the same fact, or when someone says "retro", "what went wrong", "how do we stop this happening again" or "lessons from this session".
---

# Retro

People forget lessons; repos don't. So this skill never ends in "the agent will try
harder". Each problem it finds turns into something the next agent runs into
automatically: a check that fails, a pointer it reads, a script it calls, a skill line
that steers it.

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its Code, Decisions and docs, Tracker and People sections. If
it's missing or a field is empty, read the code and ask.

From the house file, take:

- the full check command and the standards docs reviewers use (Code);
- **where retro fixes land**: the checklist, hooks file or `CLAUDE.md` (Decisions and
  docs), and the hooks / guardrails file (Code);
- the tracker and its `ready-for-agent` label, for fixes too big to make now (Tracker);
- who to present to and how they like to be asked (People).

## 1. Collect the moments

Unless told otherwise, the session under review is this one. If the owner points at an
earlier one, work from its transcript, or from the PR and issue that came out of it.

Write down every point where an agent:

- made an error, or one only surfaced in review;
- spent a while locating a file, command or fact;
- had to be corrected or redirected by the owner;
- left the check command failing, or repeated a costly chain of tool calls;
- ran something destructive, or was stopped from running something harmless.

## 2. Route each moment

Try these homes in turn. The first one that fits wins:

1. **A check.** If a machine could have spotted it (say, a call to a deprecated API, an
   import across a forbidden boundary, user data in a log), propose a test, lint rule,
   script, hook or CI job. Look at how the check command is defined and at the CI config
   before proposing anything new: when the check already exists but the check command
   doesn't run it, wiring it in is the fix.
2. **A guardrail.** Something dangerous ran, or something harmless was refused: change
   the hooks / guardrails file.
3. **A review line.** Only a human-style judgement would catch it, and review didn't:
   add one line to the review checklist or the standards doc.
4. **A pointer.** The agent went searching: add one line to `CLAUDE.md` / `AGENTS.md`,
   or to the skill that should have known, saying where the thing lives.
5. **Visibility.** The agent was blind (no logs, no screenshot, no view of some state):
   extend the run or debug skill, or add a command that shows it.
6. **A script.** The same costly tool calls happened again and again: replace them with a
   small script.
7. **A cut.** Instruction-file lines that never changed behavior, or that a check or skill
   should own: propose removing or moving them. Every session pays to load those files.

For doc or skill edits, follow `writing-for-agents`.

## 3. Present

Order the list by severity. Each item gets:

- one line on what happened;
- the change you propose, and which file it touches;
- a tag: **check** or **written rule**;
- one plain sentence on why the owner should care.

Number the items so the owner can reply "1, 3 and 4". Then stop and wait for an answer.

## 4. Apply what was approved

Touch nothing until the owner picks; then do only the picked items.

- **Small** (a doc line, a hook tweak, a short script): make the change, run the check
  command, show the diff. Open a PR with `pr` if the owner wants one.
- **Bigger** (a new lint rule, a CI job, a skill rewrite): file a `ready-for-agent`
  issue in the tracker, or pass it to `to-tickets`.

Finish by listing what changed and where, and what you filed instead.

## Done when

Each moment from step 1 has a proposal or a stated reason to leave it alone, the owner
has picked, and every picked item is either applied with the check passing or filed with
a link.
