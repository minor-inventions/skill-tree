---
name: diagnosing-bugs
description: Hunts down a bug starting from one command that reproduces it, then shrinks the repro, ranks guesses, probes one variable at a time, and lands the fix with a regression test. Also covers slowdowns (measure before fixing) and flaky failures (raise the failure rate first). Use when something is broken, crashes, throws, returns the wrong result, flakes or has slowed down, or for requests like "debug", "diagnose", "why is this failing" or "track this down".
---

# Diagnosing bugs

Read the house file first (`docs/agents/house.md`, or wherever `CLAUDE.md` /
`AGENTS.md` points). Use its **Code** section (*Run the tests*, *Run one test file*,
*Full check before a PR*, *Run the app*, *Never log*) and **People** (who to ask). If
it's missing or a field is empty, read the code and ask.

Work the steps in order. No theories until you have a command that goes red.

## 1. Build a loop that goes red

This is most of the work. A fast command that fails on this exact bug will find the cause
for you; reading code without one mostly produces stories.

Ways in, roughly cheapest first:

1. A test, at any seam that can reach the broken path, that fails today.
2. A script that calls the running app (an HTTP request, a CLI call with a fixture) and
   compares the output to a known-good answer.
3. A replay: capture one real input (an API call, a queued message, a log of events)
   and feed it through the failing path on its own.
4. A small harness: just enough of the system, with fakes for the rest, to hit the path in
   one call.
5. A driven browser or UI session that checks the screen, console or network.
6. A random-input loop, for "sometimes wrong".
7. A bisect: if it worked at some earlier commit, script "build, check" and hand it to
   `git bisect run`.
8. A diff: same input through the old and new version, or two configs, and compare.
9. Last resort, a person does it. Copy
   [scripts/repro-with-a-human.sh](scripts/repro-with-a-human.sh), fill in plain steps,
   and run it; their answers come back as text you can read.

If the loop needs the app running, start it with the house file's run command. If startup
needs something only a person can do, name it and wait.

**Tighten the loop.** Make it fast (seconds), sharp (it checks the exact symptom the user
reported, not "didn't crash"), and repeatable (pin the clock, seed randomness, isolate the
filesystem, stub the network).

**Flaky bugs.** First goal is a higher failure rate, not a clean repro. Run it many times,
in parallel, under load, with sleeps in the suspect window. A bug that fails half the time
is workable; one in a hundred is not.

**Done when** you can name one command you have already run, show its output, and it:

- [ ] fails now on the reported symptom and will pass once fixed;
- [ ] gives the same verdict every run (or a pinned, high failure rate);
- [ ] runs in seconds;
- [ ] runs without a person, except through the script in step 9.

**Can't build one?** Stop. Say what you tried and ask for what would unblock you: access
to an environment where it happens, a log, a recording with timestamps, the exact version
and settings. If you're running unattended, hand it back rather than guess.

## 2. Confirm and shrink

Run the loop and check it's the bug that was reported, not a neighbor. Save the exact
symptom. Then remove inputs, steps, config and data one at a time, rerunning after each
cut, until every remaining piece is needed for it to fail. The shrunk case becomes the
regression test.

## 3. Ranked guesses

Write 3 to 5 guesses, most likely first, before testing any. Each needs a prediction:
"Suppose the cache is stale; then clearing it before the call should make the test pass." A guess with no prediction is a hunch;
sharpen it or drop it.

Show the list to the person who reported the bug. They often know what changed last week.
Don't wait if they're away.

## 4. Probe

One probe per prediction, one variable at a time.

- Use a debugger or REPL if you can; one breakpoint beats a dozen logs.
- Otherwise add logs only at the boundaries that tell two guesses apart.
- Prefix every temporary log with a unique tag, such as `[DEBUG-7c1e]`, so cleanup is one
  search.
- **Never log user content**: what people typed, uploaded, said or pasted, plus tokens,
  keys and anything else on the house file's *Never log* line. Log lengths, counts, IDs
  and types instead.

**Slowdowns.** Logs are the wrong tool. Measure a baseline with a timer or profiler, then
bisect. Every speed fix ships with two numbers, measured before and after.

## 5. Fix with a regression test

Write the test before the fix, at a seam where the bug really happens. A seam that's too
shallow (one caller, when the bug needs two) passes for the wrong reason. See it go red, apply the fix, see it go green. Finally, run
the step 1 command again against the full, unshrunk case.

Sometimes no seam can honestly hold the bug. Write that in the PR: it tells the team
something about the design.

## 6. Clean up

- [ ] The step 1 command passes.
- [ ] The regression test is green, or the PR explains why no seam could hold one.
- [ ] No tagged debug logs left (search for the prefix).
- [ ] Throwaway harnesses deleted, or moved somewhere clearly marked as debug-only.
- [ ] The full check command passes.
- [ ] The commit or PR states the cause in one plain sentence.

Then ask what would have stopped this bug. If the answer is structural (no testable seam,
tangled callers, hidden coupling), hand the specifics to `architecture` once the fix has
landed.
