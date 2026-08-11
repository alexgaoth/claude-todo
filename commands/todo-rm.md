---
description: Delete global todo items outright
argument-hint: [id...]
allowed-tools: Bash(claude-todo:*)
---

Delete these global todo ids: $ARGUMENTS

Run `claude-todo rm` with those ids and report what was removed.

This deletes rather than completing. If the work is actually finished, `/todo-done`
is the better command and keeps it visible under `--all` — say so if that looks like
what they meant, but still do what they asked.

If no ids were given, run `claude-todo` and ask which item they mean.
