---
name: setup-repo
description: "Set a repo up for this workflow: AGENTS.md, docs/todo.md, and a check task."
disable-model-invocation: true
argument-hint: "Nothing, or a sentence on what a new project is"
---

Leave the repo with what the other skills expect: rules and pointers in `AGENTS.md`, what is left in `docs/todo.md`, and one **gate** command. It works on an empty folder and on a project years old, and it is **idempotent**: a second run changes nothing.

1. **Survey.** Read what is there: `AGENTS.md`, `CLAUDE.md`, the README, `mise.toml`, the package manifests, the top-level folders, and any `todo.md`. Done when you can state what the project is, its stack, and how it is run and checked, or that the folder is empty.

2. **Ask once.** Put only what the survey could not answer into a single round of questions, each with your suggested answer. For an empty folder that is what the project is and its stack. For an existing project there is usually nothing to ask.

3. **Write.** Add what is missing and keep what exists:
   - **`AGENTS.md`** from [TEMPLATE.md](TEMPLATE.md). An existing file keeps every line it has; add the sections and rules it lacks, and list lines that look stale in your report for the user to judge.
   - **`CLAUDE.md`** holding the single line `@AGENTS.md`, when there is none.
   - **`docs/todo.md`**. Move a `todo.md` from the repo root there and fix the links to it. Otherwise start one with a `# To do` heading and the open work you found or were told about.
   - **The gate.** `mise run check` runs every check the project has: lint, types, tests. With no `mise.toml`, write one that pins the tool versions in use and defines `check`. With no `check` task, add one from the commands the project already has. With nothing to run yet, leave it out and say so.
   - **`.gitignore`**: add `_ref/` when that folder exists.

   The other folders under `docs/` appear when a skill first writes to them.

4. **Prove it.** Run `mise run check` and give its result. List each file created or changed, then stale lines and anything missing that you left for the user. Leave the work uncommitted for the user to review.
