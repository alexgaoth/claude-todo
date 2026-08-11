---
description: Mark global todo items complete
argument-hint: [id...]
allowed-tools: Bash(claude-todo:*)
---

Mark these global todo ids complete: $ARGUMENTS

Run `claude-todo done` with those ids, then run `claude-todo` and report what is still
open in one line.

If no ids were given, run `claude-todo` and ask which item they mean rather than
guessing. If an id does not exist the CLI will say so — relay that instead of retrying
with a different number.
