---
name: build
description: "Build the next thing freeform: thinnest working version first, decisions reported after."
disable-model-invocation: true
argument-hint: "What to build, or nothing to take the next open item in docs/todo.md"
---

Build what the user named. With no argument, take the first open item in `docs/todo.md` and say which; with no open item there, ask what to build. If a note in `docs/design/` covers the work, it is the agreed design: follow it.

Open with the goal in your own words and the smallest change that meets it, in two lines, then go. Call the Skill tool with "principles" before writing code.

1. **Tracer bullet.** Get the thinnest version working end to end, through every layer the change touches, before widening any one of them. Done when the user could try it by hand.

2. **Decide and keep a list.** Every reversible choice is yours: make it, note it in one line, move on. A fork you could settle by running something, settle by running it. Stop and ask only before something hard to undo:
   - an address other people will keep (a public URL, an API another client calls)
   - the shape of data real users will create
   - deleting or migrating data that exists
   - a new dependency or outside service

3. **Widen.** Fill in the rest of the feature. Test rules and logic through the public surface, and write each test alongside the code it covers.

4. **Gate.** Run the project's check task until it is green, then try the feature itself the way a user would. If the project has no check task, say which commands you ran.

5. **Notes.** Leave the notes matching the code:
   - `docs/todo.md`: tick the item with today's date and where the code lives. Add what you found and left undone. Create the file if the project has none.
   - `AGENTS.md` and the README: fix any line this change made false.
   - A decision the code cannot explain goes in a comment or docstring beside it. One that spans modules goes in `docs/<topic>.md`, with a one-line pointer in `AGENTS.md` saying when to read it.

6. **Report.** What changed for a person using it, how to try it, the decisions from step 2, and what you verified with the output that shows it. List a hand check only for what needs the user's eyes or device. Leave the work uncommitted for the user to review.
