---
name: tdd
description: Build a feature, fix or refactor test-first, one red-green slice at a time, at a seam agreed before the first test. Covers what makes a test worth keeping, the common anti-patterns, and faking only what the repo doesn't own. Use when building out a ticket, pinning a bug down with a test before fixing it, changing behavior that must be preserved, or when someone says "TDD", "test first", "red-green" or "write the test before the code". Skip for docs-only, formatting-only, generated code or throwaway prototypes, and say so.
---

# Test-driven development

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Code** section: *Run the tests*, *Run one test file*,
*Full check before a PR* and *Where tests live / the usual seam*. If it's missing or a
field is empty, read the code and ask.

The order never changes: one failing test, a failure that points at the missing behavior,
the least code that passes, a green run, then tidying while green. What the test looks like is up to you.

## When to skip

Docs-only, formatting-only, generated code, and prototypes meant to be deleted (see
`prototype`). If you skip, say why before you edit anything. Everything else, including
refactors and behavior-changing config, goes through the loop.

## Agree the seam first

A seam is the public surface where you can watch behavior without reaching inside: a
function's return value, an HTTP response, a CLI's output, a rendered screen.

Before the first test:

1. List the seams you plan to test at. For each, one line on what it will catch and what
   it can't see.
2. If the ticket or the house file names a seam, use it. Otherwise pick the highest one
   you can reach cheaply.
3. Confirm the list with the owner if they're around. If not, state it in your plan and
   in the PR.

If the only reachable seam is awkward (needs a browser, a device, a real account), move
the logic behind a smaller interface you can call directly, and test there.

## Fake only what you don't own

Substitute at the edges: the network, the clock, randomness, the filesystem, the
database, payment and email providers, OS permissions, hardware. Pass each one in rather
than building it inside the code under test.

Don't fake the repo's own modules to make a test easier. If a test needs many internal
fakes, the interface is in the wrong place; note it for `architecture`.

Fake only the part of the contract the test touches. A hand-rolled copy of a third-party
API is a second product to maintain.

## The loop

1. **Red.** Pick the next small piece of behavior and write a single test for it. Run the
   single-file command.
   Confirm it fails, and that the failure is the missing behavior, not a typo, an import
   error or broken setup. If it passes straight away, the behavior already exists or the
   test is hollow; pick another slice or fix the test.
2. **Green.** Write the smallest change that passes. While red, resist adding
   future features, new abstractions or drive-by cleanup. Then rerun the test.
3. **Tidy.** Only while green. Remove duplication, move misplaced logic, rename. Rerun the
   tests after each change. If tidying turns into a module or interface decision, pause
   and use `architecture`, then come back.
4. **Repeat** with the next slice. The first slice should prove one complete path works
   end to end; edge cases come after.

When the ticket's "Done when" list is covered, run the full check command.

## What a good test looks like

- It goes through the public surface and reads like a line of the spec.
- It survives a refactor that leaves behavior alone.
- Its expected value comes from somewhere independent of the code: a literal you worked
  out by hand, the spec, a fixture.
- You can name the production change that would turn it red.
- Repeated cases sit in one table-driven test, not copy-pasted tests.

Examples in two languages are in [references/examples.md](references/examples.md).

## Anti-patterns

If a new test fits one of these, throw it out before it ever runs:

- **Recomputes the answer.** `expect(total(a, b)).toBe(a + b)` agrees with the code by
  construction. Use a hand-worked number.
- **Tests the insides.** Private helpers, call counts, internal state. It breaks on a
  harmless refactor and misses real regressions.
- **Asserts only that a fake was called.** Assert the outcome the caller sees.
- **Proves the framework works.** That a component renders text, that a typed field
  exists, that the browser does what browsers do.
- **Writes every test up front.** A batch of tests before any code locks in imagined
  behavior. One test, one change, repeat.
- **Builds one layer at a time.** All the parser tests, then all the storage tests. Cut
  thin slices through every layer instead.

If you can't name what would break a test, delete it.

## Existing code with unclear behavior

Before changing it, write a characterization test that pins what it does today through the
public surface. Refactor under that test. Afterwards keep only the assertions that still
describe behavior someone cares about.

## Ask only what the repo can't answer

Ask about the desired behavior, the public interface, which edge cases matter, and whether
changing a stored data shape or a public contract is allowed. Otherwise keep going.

## Before you call it done

- [ ] Every slice went red first, and the failure pointed at the missing behavior.
- [ ] Green was seen after each change.
- [ ] Tidying stayed green.
- [ ] The full check command passes.
- [ ] Your summary names the red command and its failure, the green run, and any wider
      check you ran.
