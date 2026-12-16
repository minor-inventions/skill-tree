---
name: architecture
description: Find places where a module could do more behind a smaller interface (a deeper module), back each one with evidence from callers, tests and bug history, and talk them through before any refactor. Also guides the design itself - picking where a seam goes, and sketching two or three different interfaces before committing to one. Use when code feels hard to change or test, when one fix touches many files, when choosing a module boundary or interface, or when someone says "improve the architecture", "where should this live", "this is getting tangled", "design the interface" or "refactor candidates".
---

# Architecture

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Decisions and docs** (*Decision records folder*,
*Glossary*), **Code** (*Where tests live / the usual seam*) and **People** sections. If
it's missing or a field is empty, read the code and ask.

Two jobs, in this order: **find** candidates and discuss them, then **design** the one the
owner picks. Don't propose a concrete new interface until a candidate is chosen, and don't
refactor until the design is agreed.

## Words used here

- **Module:** anything with an outside and an inside. A function, class, package,
  component, route, store or whole feature slice.
- **Surface:** everything a caller has to know to use the module correctly. Not just the
  signature: also the order things must be called in, the errors, the config, the side
  effects on storage, the performance traps.
- **Depth:** how much a caller gets for what they have to learn. A deep module hides a lot
  behind a small surface. A shallow one makes callers learn nearly as much as it does.
- **Seam:** the place where behavior can change without editing callers.
- **Adapter:** one concrete thing plugged in at a seam (the real payment client, the fake
  one in tests).
- **Containment:** how far one piece of knowledge, one bug or one change spreads. Good
  designs keep each in one place.

Call real code by the names the repo already uses. These words are for reasoning, not for
renaming things.

## Part 1: Find candidates

1. Read `CLAUDE.md` / `AGENTS.md`, the glossary, and decision records near the area.
   Treat them as constraints, not a complete map.
2. Follow the friction in the code: the concept that's hard to change, the test that
   needs five fakes, the bug that took four files to fix.
3. Look for:
   - the same rule written in several callers;
   - callers that must know an order of steps (save, then clear cache, then refresh);
   - tests that reach past the surface or fake the repo's own internals;
   - a small inside with a large surface;
   - a module that only forwards calls;
   - data shapes that drift between places that should agree.
4. Run the **removal test** on anything that looks shallow: imagine deleting it and
   inlining it into callers. If complexity vanishes, it wasn't earning its place. If
   complexity spreads to every caller, it was.
5. Keep what you saw apart from what you think it means.

File size isn't evidence. A big file can be coherent; a tidy small one can be shallow.

### Evidence bar

Only present a candidate if you can show: the files, the surface callers deal with today,
what knowledge leaks across it, why changes or bugs spread, and how tests suffer. Rate
each one:

- **Strong:** the same friction shows up across several callers, tests or bugs.
- **Worth a look:** clear friction, likely fix, needs design work.
- **Hunch:** an interesting pattern, thin evidence.

A candidate that contradicts a recorded decision makes the list only if the pain it causes
outweighs the reasons behind that decision. Flag the clash openly.

### Report

Use a short ranked memo for a few simple candidates. Use a one-page HTML report when
before-and-after structure needs drawing; see [references/html-page.md](references/html-page.md).

For each candidate: name, files, evidence, the problem, a direction (not a full design),
dependency kind (below), how tests would improve, risks and what must keep working,
decision conflicts, and the rating. End with the one you'd do first and ask which to
explore.

## Part 2: Design the chosen one

1. Name what's leaking: knowledge, state or behavior currently spread around.
2. Write down today's surface, all of it.
3. Ask how small the surface can get while the inside takes on more.
4. Put the seam where callers naturally say what they want, not where the files happen to
   split today.
5. Pick a strategy from the **dependency kind**:
   - **In-process** (pure logic, in-memory state): merge it behind one surface and test
     through it.
   - **Local stand-in available** (filesystem, test database, fake clock): test with the
     stand-in; keep that seam private.
   - **Your own remote service:** the logic lives in the module; the transport is an
     adapter, added only if transports really vary.
   - **Third-party service:** keep it behind a seam; fake only the part of its contract
     you use.
6. If more than one shape is plausible, design it twice. See
   [references/design-twice.md](references/design-twice.md).
7. Present: what leaks today, the proposed surface, where the seam sits, what moves
   inside, the new test surface, what gets deleted or contained, and the trade-off. Don't
   dress a design change up as obvious cleanup.

### Checks before recommending

- **Same door for tests and callers.** If tests must reach past the surface, the shape is
  wrong.
- **Two adapters make a seam real.** One adapter is usually a guess about the future.
  Don't add a seam just so a test can fake your own helper.
- **Replace, don't wrap.** The new module should delete old caller knowledge and the
  shallow pieces, not sit on top of them. Drop tests of removed pieces once the new
  surface is covered.
- **Easy common path.** The common call gets simpler; the rare one stays possible.

## Then

- Owner decisions the code can't answer (intended behavior, public contract changes,
  stored data shape, migration tolerance, reopening a decision): ask, one focused question
  at a time.
- Before planning any change that reaches saved user data, money, security, privacy, a
  contract others depend on, or live production behavior, get a clear yes from the owner.
- Implementation goes through `tdd`. If the design settles a decision worth keeping,
  suggest recording it in the decision records folder.
