# AGENTS.md template

Fill each `<...>` from the survey. Leave out a section with nothing true to put in it. Write only what an agent cannot learn by looking: task names, config values and the folder listing are already in the repo.

```markdown
# <project name>

<What this is, in two or three sentences: what it does and who it is for.>

## Rules

- **Git:** never commit or push on your own initiative. The user says when, and a request for one is not a request for the other.
- **Shell:** use bash. The login shell is zsh, which splits words and globs differently, so run commands, loops and scripts through `bash -c '...'` or a `#!/bin/bash` script.
- **mise:** mise pins the tools and runs every task. Run tasks with `mise run <task>` and tools with `mise exec -- <command>`; `mise tasks` lists them. `mise run check` is the gate: work is done when it passes.
- **Notes:** what is left to do is in `docs/todo.md`. A decision the code cannot explain goes in a comment or docstring beside that code. One that spans modules goes in `docs/<topic>.md`, with a line under Pointers saying when to read it.
- <Glossary rule, only when `docs/glossary.md` exists:> **Glossary:** `docs/glossary.md` names the domain. Use its terms in code, UI text and docs. When a change introduces a new domain noun, add its entry in the same change.
- <One line per project rule the survey found: a banned library, a required client, a file that must never be committed.>

## Layout

<What each top-level part is for, where the name does not say it. One line each.>

## Pointers

<One line per `docs/<topic>.md`: the file and when to read it. Empty at setup.>
```
