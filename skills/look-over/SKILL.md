---
name: look-over
description: "Review code after it exists: a change in chat, or an area into docs/reviews/ with checked findings and fix phases."
disable-model-invocation: true
argument-hint: "A change (diff, commit, 'what I just did'), an area, or an existing review and the phase to carry out"
---

A **review** is written after the code exists, and every finding in it says how far it was checked. Call the Skill tool with "principles": its tests are the standard the code is held to.

How far a finding was checked, weakest first:

- unmarked: claimed, with a file and line.
- **(v)** verified: you read the code yourself and the claim holds. For a bug, the failing path is reachable; for dead weight, nothing uses it; for a simplification, the simpler form does the same job.
- **(r)** reproduced: a command, script or test shows it. Give the command and its output.

Push each finding as far up as is cheap. Delete a finding that fails its check.

## Branch: a change

For a diff, a commit, or the work just done. The result goes in the reply.

1. **Read the change**: what it adds, alters and removes, and what it now does differently that the diff does not spell out.
2. **Find the one fact it is safe because of.** Most changes that look risky hold or fail on a single fact. State it and prove it by running real code.
3. **Look where grep stops**: the library's own source at the installed version, the data already stored, the other client of the same API, the order things run in.
4. **Run the gate** and try the changed behaviour directly.
5. **Reply** with: needs fixing (each finding with its mark), checked and fine, and worth knowing. Done when the safety fact is marked **(r)** or reported as unproven.

## Branch: an area

For a module, a layer or the whole project. The result is a file the user works through in phases.

1. **Scope and baseline.** Record the area's size (files, lines), the versions of the runtime and main libraries, and the **baseline**: the project's check task, run now, with its counts.

2. **Find** three kinds of finding:
   - **Bugs**: wrong behaviour, races, unhandled failure, security holes.
   - **Dead weight**: unused code, duplication, two ways of doing one thing.
   - **Simplification**: code that fails a test in "principles", and code the installed versions of the language and libraries make unnecessary. Check their current docs before claiming a feature exists.

   For an area too large for one context, dispatch one subagent per kind, each started with a fresh context window.

3. **Verify** every finding yourself and mark it. Done when every finding left carries a file, a line and its mark.

4. **Write** `docs/reviews/<area>-review.md`:
   - A header with the date, scope, versions and baseline, and what the marks mean.
   - Findings, each with an id (`B1`, `D1`, `S1`), where it is, what is wrong and the fix.
   - **Phases**: findings grouped into ordered batches. Bugs first, then deletions, then reshaping, each batch leaving the check task green.

5. **Hand over.** Tell the user the count per kind and the phases. Stop here: which phase to do is theirs to pick.

## Branch: carry out a phase

The user names a review file and a phase.

1. **Pin the behaviour.** For anything that moves structure, make sure a test or a recorded output captures current behaviour before the first edit. A type check is not a pin.
2. Make that phase's changes and nothing from later phases, in small steps that each keep the pin green.
3. Run the check task until it is green. Revert a reshaping that left the code no easier to read.
4. Add to the **Progress** section at the top of the review file: the phase, today's date, the new baseline, and any finding left open with the reason.
5. Put findings left open into `docs/todo.md`, linking the review. Leave the work uncommitted for the user to review.
