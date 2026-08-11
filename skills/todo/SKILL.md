---
name: todo
description: A global todo list where every item links back to the unfinished Claude Code conversation that created it. Use when the user asks what they have open, what is unfinished, what they were in the middle of, to show or review their todos, to note that the current work should be picked up later, or to mark such an item done.
---

# todo

`claude-todo` keeps one list at `~/.claude/global-todo.json` that spans every project.
Each item stores the working directory and the session id of the conversation that
created it, so the list answers "where do I walk back in", not just "what is left".

## Showing the list

```bash
claude-todo            # open items
claude-todo --all      # include completed
claude-todo --json     # when you want to reason over it rather than show it
```

Show it when they ask what is open, what they were doing, or where they left off.

Then do more than paste it back. The output is already readable; your job is to
orient them in it. Group by directory when items span projects, lead with anything
blocking, and say plainly if two items are really the same thing. If one item is
obviously next — the only one in the directory they are sitting in, or the one they
touched most recently — say so and give them its resume line.

## Resuming

You cannot resume a conversation for them. `claude --resume` is interactive and
starting it from inside a session is wrong. Hand them the line and let them run it:

> `cd ~/Documents/scraper && claude --resume 8f21…`
> Type `! ` in front of that to run it here.

`transcript missing` on an item means Claude Code no longer has that conversation on
disk, so the resume line will fail. The todo text may still be worth keeping — say
what happened and offer `claude-todo rm <id>` rather than silently leaving a dead link.

## Adding

```bash
claude-todo add "what is actually left to do"
```

The directory and session id are captured automatically from the current session, so
almost always this is the whole command. Pass `--dir` or `--session` only when
deliberately linking a *different* conversation than the one you are in.

Add an item when they say to, and offer to when a session is ending with real work
still open — a plan agreed but not executed, a test still failing, a decision parked
on someone else. Do not add one for work you just finished.

Write the text as **what is left**, not what the conversation was about. "Finish the
chezmoi migration" is weak; "port the run_onchange package script to the Ubuntu box
and verify apt path" tells them what to do six days from now, which is when they will
actually read it. Keep it to one line.

## Finishing

```bash
claude-todo done 3        # mark complete, keeps it visible under --all
claude-todo rm 3          # delete outright
claude-todo clear         # drop everything already done
```

Mark items done as soon as the work lands, including work finished in the current
session — a stale list stops being read. Suggest `clear` when the done pile has grown
past a handful, but do not run it unasked; it is the one destructive command here.

## Notes

- Storage is a single JSON file, written atomically, so two sessions adding at once
  cannot corrupt it. `CLAUDE_TODO_FILE` overrides the path.
- Ids are stable. Deleting #2 does not renumber #3.
- The list is deliberately global. Items from every project sit together, because the
  question it answers — "what am I in the middle of?" — is not per-project.
