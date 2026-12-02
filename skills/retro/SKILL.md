---
name: retro
description: "Retrospective on a coding session: what to change in the agent's environment so the next run goes better."
disable-model-invocation: true
argument-hint: "The session to look at, or nothing for this one"
---

The user has asked for a **retrospective**. You are proposing changes to the coding agent's **environment** (checks, notes, skills, tools), so the next session goes better. The code the session wrote is out of scope.

## Steps

1. Call the Skill tool with "writing-for-agents" for the writing style guide.

2. Read the primary sources for the session the user names. This may mean searching the session logs on this machine. With no session named, use the current one.

3. Look for candidates in these categories.

   - **Corrections**: each time the user corrected, redirected or repeated themselves is a finding. Name what in the environment would have made the correction unnecessary. _Use_ first: this is the strongest signal in any session.
   - **Questions**: did the agent ask the user something it could have decided or looked up, or decide something it should have asked? _Use when_ the session stalled on questions or went the wrong way without one.
   - **Navigation**: how hard was it to find the right files? Would a **navigation pointer** have helped? _Use when_ the session spent long finding one piece of information.
   - **Automated checks**: could a lint rule, a type check, a test or a pre-commit hook have caught a mistake the agent made? Read the project's check task first, so a check that exists but is unwired or broken is the finding. A project with no gate at all is itself a finding. _Use when_ the agent made a mistake a machine could have caught.
   - **Rules**: classify each rule the session broke or needed. A **mechanical** rule (a fixed pattern, a banned API, an import shape, a file location) becomes a check in the project's own linter or test suite. A **judgement call** goes in prose, in the place the reference below gives.
   - **Working notes**: go through the `AGENTS.md` lines the session touched or should have. Mark lines that are stale, that restate what the repo already says (task names, config, layout), or that are **no-ops** the agent would obey anyway. Reference that only some work needs moves to a file under `docs/` behind a pointer.
   - **Skills**: did a skill fire when it should not have, ask too much, or leave a step vague? Word the edit to the skill.
   - **Tool economy**: were there expensive tool calls a script, a task or a narrower command would replace?
   - **Information access**: what did the agent need and not have? Dev server logs written to a file, read-only access to an outside service.

4. Filter. Keep a candidate only if it will still hold in six months and would change what a future agent does. Drop details that drift: versions, counts, commit ids.

5. Present the candidates in order of severity, each with the exact change proposed and where it goes. Done when every candidate names a file to change or a check to add.

6. Make the changes the user picks, and leave them uncommitted. For each new check, show it failing on the mistake that prompted it. A skill edit stays a proposal: show the edit and the path of the skill file, and leave the file as it is.

## Reference

Fix each class of mistake at the highest level that works. The agent is assumed to see only the files it opened, copy the nearest example, and take the shortest path that passes.

1. **Structure.** Give each piece of state one owner and each task one way to do it. Delete the old way and the dead code an agent would copy. Replace lists kept in sync by hand with one source of truth.
2. **Types and checks.** Make the bad state impossible to write, or add a lint or test whose failure message names the file or function to use instead.
3. **A comment or docstring** beside the code, read exactly when that code is.
4. **`docs/`**, read when a pointer sends the agent there.
5. **`AGENTS.md`**, loaded into every session in the repo. Nothing fails when an agent skips a line of it, so keep it for the rules every session needs, the layout, and one-line pointers into `docs/`.
6. **A skill**, for a procedure the user starts by name.
