# rkb-skills

Agent skills for how I build: freeform, thinnest working version first, notes written after the code.

## The loop

Most work is `/build` and nothing else. The others are for when it is not enough.

| When | Skill | Leaves behind |
|---|---|---|
| Starting in a repo, new or old | `/setup-repo` (personal, see Install) | `AGENTS.md`, `docs/todo.md`, a `mise run check` gate |
| Building the next thing | `/build` | Working code, a ticked `docs/todo.md` item, a list of decisions made |
| A feature is too big to build in one go | `/design` | `docs/design/<feature>.md`, agreed, with its steps in `docs/todo.md` |
| A change needs a second look | `/look-over` | Findings in the reply, each marked with how far it was checked |
| An area of code needs a hard look | `/look-over` | `docs/reviews/<area>-review.md` with checked findings and fix phases |
| A session went badly, or well | `/retro` | Changes to checks, `AGENTS.md` or these skills |
| Something unfamiliar needs reading | `/research` | `docs/research/<topic>.md` |
| "How should it look or behave?" | `/prototype` | An answer, folded into the code or the design note |
| A hard bug | `/diagnosing-bugs` | A fix and a regression test |
| Handing off to a fresh session | `/handoff` | A handoff file in the temp directory |

Every skill can be typed. Five can also be started by the agent on its own: `/research`, `/prototype`, `/diagnosing-bugs`, and two reference skills, `/principles` (the coding principles `/build` and `/look-over` hold code to) and `/writing-for-agents` (the style guide `/retro` reads). The rest run only when typed.

## Files the skills expect

| File | Holds |
|---|---|
| `AGENTS.md` | The rules, the layout, and pointers into `docs/` |
| `docs/todo.md` | What is left. Done items are ticked with a date and where the code lives |
| `docs/research/` | Reading done before building something unfamiliar |
| `docs/design/` | One note per big feature, starting "Agreed with the user on" a date |
| `docs/reviews/` | Reviews written after the code exists |

A decision lives beside the code it explains. One that spans modules gets a file under `docs/` and a one-line pointer in `AGENTS.md`.

## Install

```sh
scripts/link.sh
```

This symlinks every skill into `~/.claude/skills` and `~/.agents/skills`. Re-run it after adding or renaming a skill.

`/setup-repo` is my personal setup. Its template writes my own standing rules into a repo's `AGENTS.md`: bash because my login shell is zsh, everything through mise, never commit unprompted, `docs/todo.md`. If you are not me, link without it:

```sh
scripts/link.sh --no-rkb
```

## Where these came from

`build`, `design`, `look-over` and `setup-repo` are mine. Two outside sets fed them, both MIT licensed:

**[mattpocock/skills](https://github.com/mattpocock/skills)** at its 2026-11-30 commit (`LICENSE.mattpocock`). `retro` is rewritten from his skill of the same name. `research`, `prototype`, `diagnosing-bugs`, `handoff` and `writing-for-agents` are copies with these edits:

- `research`: saves to `docs/research/`.
- `prototype`: the answer is recorded in the design note or `docs/todo.md`, and the agent no longer commits the prototype to a branch.
- `diagnosing-bugs`: reads docstrings and design notes where upstream reads a glossary and ADRs.

**[pstack](https://github.com/cursor/plugins/tree/main/pstack)** by Lauren Tan, version 0.15.50 (`LICENSE.pstack`). Nothing is copied whole; these are condensed from it:

- `principles`: twelve of its principle skills folded into one reference, plus "comments say why".
- `build`: restating the goal first, settling a fork by running it, and proceeding on reversible work.
- `look-over`: the change branch (from `blast-radius` and `interrogate`) and pinning behaviour before reshaping (from its refactoring playbook).
- `retro`: the fix-at-the-highest-level ladder (from `correct`) and the keep filter (from `reflect`).
