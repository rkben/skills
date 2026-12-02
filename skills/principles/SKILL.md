---
name: principles
description: "Coding principles. Use when writing, changing or reviewing code, or when another skill needs them."
---

Reference for every code change. Each principle has a name and a test to apply.

## Shape

- **Smallest change.** Solve the problem with the smallest diff. Each decision has one source of truth. _Test:_ a new layer, abstraction or option must delete more than it adds.
- **Subtract first.** Before adding, remove what is dead: unused code, wrappers with one caller, checks that repeat an earlier check. Build on the simpler base, and design for the use you have observed.
- **Data shape first.** Before logic, name the core types or tables and the one owner of each piece of state. When a change crosses a module boundary, sketch two shapes and take the one where each task has one way to do it and callers need to know least.
- **Model the domain.** Put the domain in a structure: a state machine where booleans must stay in sync, a table or registry where branching repeats across files, a typed model where parameters travel together. Boring code stays when its shape is clear and local. _Test:_ the structure deletes branches or invalid states.
- **Boundaries.** Validate and parse where data enters: HTTP, config, the command line, an outside API. Inside, trust the types. Domain packages hold plain functions with no transport or framework types; the route handler that calls them is thin. _Test:_ is this data crossing a boundary right now? If not, the check is redundant.
- **Reader load.** Count the layers between a question and its answer, and the state a reader must hold in their head. Inline layers that only forward. Prefer a return to a mutation and a local to a field. _Test:_ a new reader can answer "where does X come from?" and "what can change X?" in thirty seconds.
- **One wave.** A new internal API replaces the old one in the same change: move every caller, delete the old path. Before a first release the same goes for data: change the schema in place.
- **Idempotent.** A command, sync or background step run twice, or resumed after a crash, ends in the same state as one clean run.

## Proof

- **Root cause.** Fix the first place the system went wrong, not where the symptom showed. A guard, retry or swallowed error is a fix only when the state it handles is legitimate. Then look for the same fault elsewhere.
- **Test behaviour.** A test asserts what a caller can observe. Picture two edits: break the behaviour, and the test must fail; change only the internals, and it must pass. Take the cheapest test that does both. Where none is cheap, use the closest check that runs (a script, a curl, a replayed input) and say so.
- **Prove it.** Before calling work done, check the real thing: run the feature, read the actual value, look at the diff. Run every check you can yourself. Ask the user only for what needs their eyes or their device.

## Notes

- **Comments say why.** A comment or docstring records a reason, a decision or a constraint the code cannot show. A module's docstring is where its design decisions live. Delete a comment that restates the code.
- **Encode the lesson.** The second time the same instruction or correction comes up, make it a check: a type, a lint whose message names the fix, a test. Write it down as prose only when it is a judgement call.
