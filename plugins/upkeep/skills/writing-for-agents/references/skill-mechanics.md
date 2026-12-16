# Skill mechanics

Extra rules for skills specifically. Everything in `SKILL.md` holds as well.

## Layout

```
<skill-name>/
  SKILL.md          frontmatter + steps and in-file reference
  references/*.md   material only some cases need, linked from SKILL.md
  scripts/          deterministic work the skill runs
```

Keep `SKILL.md` short enough to read in one pass (roughly 60 to 200 lines). Link
reference files from `SKILL.md` with a line that says when to open them.

## Frontmatter

```
---
name: <skill-name>
description: <what it does, then when to use it, with trigger phrases>
---
```

The `description` is the skill's pointer: it is always loaded, and it is the only thing
the agent sees when deciding whether to use the skill. Lead with what the skill does,
then the cases and phrases that should trigger it ("use when the disk is full, a build
fails on a file that exists, or someone says 'free up space'"). One trigger per distinct
case.

## Model-invoked or typed-only

- **Model-invoked** (the default). The agent can start the skill on its own, other skills
  can call it, and a person can still type its name. Costs an always-loaded description.
  Choose it when the agent or another skill must reach the skill without being told.
- **Typed-only.** Add `disable-model-invocation: true`. Only a person typing the name can
  start it, and no other skill can. No context cost, but someone has to remember it
  exists. Write the description for a human: one line saying what it does, no trigger
  list. Choose it for skills that should never fire by accident (heavy, opinionated or
  destructive ones).

Let the trigger decide: if it only ever starts by hand, make it typed-only.

## When to split a skill

Splitting adds either a description to the always-loaded set or another name for a person
to remember, so it needs a reason:

- **By sequence.** Later steps tempt the agent to rush the current one. Moving them into
  a second skill (or a subagent) keeps them out of view.
- **By invocation.** Part of the skill has its own trigger word people actually use, or
  another skill needs to call only that part.

Connect split skills by bare name in backticks (`to-spec`), or through a file one writes
and the other reads. Avoid links into another skill's folder (`../other/FILE.md`): they
break when either skill is installed alone. Links to repo docs or code are fine.

## Router skills

When there are more typed-only skills than anyone remembers, add one typed-only skill
that lists them and when to use each. It can suggest them; it can't start them.

## Human gates

A skill with a decision only a person should make runs attended by default: it shows
the decision and waits. If you offer an unattended mode, name the flag for what it does
(`--apply-safe`, `--file-issues`) and keep real judgment calls coming back as blocked
rather than guessed.
