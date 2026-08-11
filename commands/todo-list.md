---
description: Show the global Claude todo list
allowed-tools: Bash(claude-todo:*)
---

!`claude-todo --no-color`

The global todo list is above, already formatted. Show it to the user essentially
verbatim and do not re-run the command.

Add at most two lines of your own:

- If one item is clearly next — the only one in the directory they are sitting in, or
  the most recently added — say which, and repeat its resume line.
- If an item is flagged `transcript missing`, say that resuming it will fail and offer
  `/todo-rm <id>`.

If the list is empty, say so in one line. Do not pad it out.
