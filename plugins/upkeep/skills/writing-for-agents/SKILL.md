---
name: writing-for-agents
description: Draft or sharpen any text an agent follows, so it takes the same path every run - a skill, a CLAUDE.md or AGENTS.md, or a doc reached through a pointer. Covers trigger wording, what to keep in the file versus push into references or scripts, completion criteria, positive phrasing, and pruning. Use when creating or editing a skill or its description, deciding whether a skill should be typed-only, auditing or drafting a CLAUDE.md, deciding whether a warning belongs in prose or a check, or when an agent keeps skipping or misreading a doc. This repo, a plugin marketplace full of skills, is a good place to apply it.
---

# Writing for agents

A skill, a `CLAUDE.md` and a doc an agent is pointed at are the same kind of writing in
different wrappers. The goal for all three is **predictable**: the agent takes the same
process every run. Not the same output (a brainstorming skill should produce different
ideas each time) but the same steps, the same stopping point, the same guardrails.

Read the branch for what you are writing:

- A skill: [references/skill-mechanics.md](references/skill-mechanics.md) covers
  frontmatter, model-invoked versus typed-only, and when to split a skill.
- A `CLAUDE.md` or `AGENTS.md`: [references/claude-md.md](references/claude-md.md) covers
  placement, the test for warning lines, and drafting from scratch.

Everything below applies to both.

## Pointers decide when material is read

A **pointer** is a line the agent always sees that names material it doesn't: a skill's
description, or a `CLAUDE.md` line like "for the release process, read
`docs/release.md`". The pointer's wording, not the target's quality, decides whether the
agent ever opens it. If must-have material is being skipped, sharpen the pointer before
you consider inlining the material.

A good pointer says what the material is and lists the distinct cases that should send
the agent there:

- Put the strongest trigger word first.
- One trigger per case. Three synonyms for the same case are one case; keep one.
- Cut anything the target's body already says about itself.

Pointers that are always loaded cost tokens every turn. Prune them harder than anything.

## Two costs

- **Context cost.** Anything always loaded (a `CLAUDE.md` line, a skill description)
  takes tokens and attention on every turn, whether it fires or not.
- **Human cost.** Material with no pointer is only reachable if a person remembers it
  exists. Spend that where human judgment belongs; remove it where it doesn't.

## Where each piece lives

A document holds **steps** (actions in order) and **reference** (facts and rules looked
up when needed). Place each piece on this ladder by how soon the agent needs it:

1. **Steps in the file.** What the agent does, in order.
2. **Reference in the file.** Consulted while working. A flat list of review rules is
   fine here.
3. **Reference behind a pointer.** A sibling file in `references/`, or a doc elsewhere in
   the repo, opened only when its case comes up. Reference two skills both need belongs
   outside both of them.
4. **Code.** Deterministic, repeated work (validation, formatting, scanning) goes in
   `scripts/`, so it runs the same way every time instead of being rewritten from prose.

Rule of thumb: material every case uses stays in the file; material that only certain
cases use moves behind a pointer. Too little pushed down and the steps drown in reference; too
much and the agent misses what it needed.

Keep related material together. A concept's definition, rules and caveats sit under one
heading, not spread across the file.

## Steps: state the outcome, not the method

A good step names the task, the guardrails and the condition that ends it, then trusts
the agent with the method. A numbered recipe ("do 1, then 2, then 3") pays tokens for
reasoning the agent would do anyway, breaks as soon as the task drifts from the recipe,
and nudges the agent toward finishing the list rather than getting the result.

For each step, ask whether reading the code, a `--help` page and plain judgment would
get the agent there. When they would, keep the outcome and delete the procedure. When
they wouldn't (an ordering with no visible reason, a mistake that produces no error, a
command that claims success over a broken result), you have found the most valuable
text in the document. Spend the tokens you saved there.

Name exact commands only where the syntax matters for safety or correctness. Otherwise
describe the outcome ("poll until the job finishes") and let the agent pick the tool.

## Completion criteria

Every step or document needs a **done when**: a condition the agent can check.

- **Clear.** "Understanding reached" can't be checked, so the agent stops early, pulled
  by the steps still ahead. Make it observable: "the test fails for the right reason".
- **Demanding.** "Every changed file accounted for" makes the agent dig; "list the
  changes" doesn't. Agents read limits literally: "only report what matters" gets you
  less. Collect broadly first, then narrow in a separate pass.

If an agent still rushes a step after the criterion is sharp, split the later steps into
a separate skill or a subagent so they are out of view. Moving them lower in the same
file doesn't count: they must leave the agent's context entirely.

## Leading words

A **leading word** is a short concept the model already knows that stands in for a
sentence of instructions: a *tight* loop (fast, deterministic, cheap), a test that goes
*red*, a *tracer bullet*. Use the same word every time; it anchors the same behavior each
time it appears. Prefer an existing word to one you coin, since a coined word must be
defined before it does anything.

Look for a phrase spelled out in three places, or a pointer that spends a sentence on
one idea. Each is a chance to swap in one word.

## Say what to do, not what to avoid

Naming a forbidden behavior puts it in the agent's attention. "Don't write long comments"
reads half as "write long comments". Write the target instead: "write one-line comments".

Keep a prohibition only as a hard guardrail you can't phrase positively, and pair it with
the safe action: "never force-push a shared branch; push a new branch instead".

## Prune

- **One home per fact.** The same rule in two places drifts and costs twice.
- **Don't restate the environment.** `package.json` scripts, config files and `--help`
  are already the source of truth. Write down only what looking can't reveal: the
  unwritten convention, the reason for a choice, the trap.
- **Remove conflicts.** If a line pulls against the system prompt, a parent `CLAUDE.md`
  or the usual request, delete one side. Qualifying both leaves the agent guessing.
- **Cut stale lines.** If it no longer matches the code or the task, delete it. Docs
  silt up because writers find it easier to add a line than to defend removing one.
- **Cut no-ops.** A line the model already obeys by default ("double-check your work",
  "be careful") changes nothing. Delete the whole sentence. Whether something is a no-op
  is settled by running the document, not by arguing.

Judge lines by what they change, not how long they are. A wordy line that earns every
clause stays; a short ornamental one goes.

## Done when

You have sorted each line of the document into keep, restates-the-environment, or
removed. Each section above has been applied at least once. Leading words have been
checked against sibling skills for clashes. Tell the owner what you cut and why, and
flag any call that was taste rather than rule.
