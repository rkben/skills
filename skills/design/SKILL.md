---
name: design
description: "Agree a design for a feature too big to build in one go, as one note in docs/design/."
disable-model-invocation: true
argument-hint: "The feature to design"
---

Produce one **design note** the user has agreed to: short enough to read in five minutes, concrete enough to build from. Building is a separate session.

1. **Explore.** Read the code the feature touches, `docs/todo.md`, and anything in `docs/research/` on it. Facts are yours to find: look up whatever the repo or the web can answer. When a decision hangs on an outside fact that needs real reading, call the Skill tool with "research". Done when every open question left is a decision only the user can make.

2. **One round of questions.** Ask every decision that would change the design in a single numbered round. Give each your recommended answer, worded so "yes" accepts it. Keep to decisions that are hard to undo or that the user will see; reversible details are decided while building. When the question is how something should look or behave, call the Skill tool with "prototype" and put the result in front of the user.

   A second round is for decisions the first answers opened. Two rounds is the ceiling: a decision still open after that goes into the note under **Open**, with your recommendation.

3. **Write the note** to `docs/design/<feature>.md`, or where the repo already keeps design notes:
   - **What changes**, from the point of view of a person using it. A before and after table where something is replaced.
   - **Decisions**, each with its reason and, in one line, what was turned down.
   - **Steps**: an ordered list of slices, each a tracer bullet that works end to end by itself and can be tried by hand.
   - **Not doing**: what was considered and left out.
   - **Open**, only when something is: each decision still undecided, with your recommendation.

4. **Agree.** Show the user the note. When they accept it, make its first line `Agreed with the user on <date>.` and add the steps to `docs/todo.md` as open items that link to the note. Done when the note carries that line and every step has an item there.
