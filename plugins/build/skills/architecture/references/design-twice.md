# Design it twice

The first interface you think of is rarely the best. When a module's shape is open,
sketch several in parallel and compare them on evidence, not taste.

## 1. Write a neutral brief

Describe the problem without hinting at your preferred answer:

- what the module must let callers do;
- what knowledge currently leaks into callers;
- each dependency and its kind (in-process, local stand-in, own remote, third-party);
- rules and failure cases callers shouldn't have to rediscover;
- existing paths that must keep working.

Show the brief to the owner, then start the subagents straight away so they can read
while the designs come in.

## 2. Generate in parallel

Start three or more subagents in one batch. Each gets the brief, the relevant file
paths, the repo's own names for things (glossary, if any), and one different steer:

- **Smallest surface:** one to three entry points; each call does a lot.
- **Most flexible:** many uses without callers branching on cases.
- **Best for the common caller:** the main path is a one-liner; rarer paths can cost more.
- **Swappable edges:** a port for each dependency that really varies (only when one does).

Each returns:

1. The surface: types, rules, call order, errors.
2. A caller using it.
3. What moves inside.
4. How dependencies are handled, and which adapters exist.
5. Where it shines and where it's thin.

## 3. Compare

Show the designs one at a time, then compare them in prose with these questions:

- Which one asks callers to learn least?
- Which one gathers the bug-prone rules into one place?
- Which tests would survive a rewrite of the inside?
- Which adapters are real today, not imagined?
- Which one deletes existing complexity instead of moving it?

Recommend one. If the answer is a mix, say exactly which parts come from where and why.
Be direct; the owner wants a call, not a menu.
