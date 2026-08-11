# claude-todo

A global todo list for [Claude Code](https://claude.com/claude-code) where every item
links back to the unfinished conversation that created it.

Claude Code's built-in todos live and die inside a single session. This is the other
list: the one that spans projects and survives closing the terminal. Each item records
the working directory and the session id, so it tells you **where to walk back in**,
not just what is left.

```
Global Claude todos — 2 open

  1  port the run_onchange package script to Ubuntu and verify the apt path
     ~/Documents · added 2026-08-10
     cd ~/Documents && claude --resume 41910fe6-7ba9-491e-a42b-253db117e0af

  2  decide whether the weekly digest should email or just draft
     ~/Documents/promptmine · added 2026-08-08 · transcript missing
     cd ~/Documents/promptmine && claude --resume 9c02fa71-...
```

## Install

```sh
git clone https://github.com/alexgaoth/claude-todo.git ~/Documents/claude-todo
~/Documents/claude-todo/install.sh
```

That symlinks the CLI onto your `PATH`, the skill into `~/.claude/skills/todo`, and
the slash commands into `~/.claude/commands/` (file by file, so it never takes over
that directory). Requires Python 3.9+ and nothing else.

Or install it as a plugin, since the repo doubles as a single-plugin marketplace:

```
/plugin marketplace add alexgaoth/claude-todo
/plugin install todo@claude-todo
```

## Use

### Slash commands

| Command | Does |
| --- | --- |
| `/todo` | Show the list and orient you in it (the skill) |
| `/todo-list` | Show the list, raw, no commentary |
| `/todo-add <what is left>` | Record a todo against the current conversation |
| `/todo-done <id...>` | Mark complete |
| `/todo-rm <id...>` | Delete outright |
| `/todo-clear` | Drop everything already done |

`/todo` is the skill, so it also fires on plain language — "what do I have open?",
"what was I in the middle of?", "add this to my todos". The `/todo-*` commands are
deterministic: they run the CLI and report, without deciding anything for you.

### CLI

```sh
claude-todo                       # open items
claude-todo --all                 # include completed
claude-todo --json                # machine-readable

claude-todo add "what is left"    # links to the current conversation
claude-todo add "..." --dir ~/p --session <id>   # link a different one

claude-todo done 3
claude-todo rm 3
claude-todo clear                 # drop everything already done
```

`add` picks up the conversation automatically from `$CLAUDE_CODE_SESSION_ID`, which
Claude Code exports into every shell it runs. Outside Claude Code it will ask you for
`--session`, because an item with no conversation attached defeats the point.

## How it works

One JSON file at `~/.claude/global-todo.json` (override with `CLAUDE_TODO_FILE`),
written atomically so two sessions adding at once cannot corrupt it. Ids are stable —
deleting #2 does not renumber #3.

Transcripts are located by globbing `~/.claude/projects/*/<session>.jsonl` rather than
re-deriving Claude Code's directory-name encoding, which is lossy and undocumented. If
no transcript is found the item is flagged `transcript missing`: the note is still
there, but that conversation is gone and the resume line will fail.

## Licence

MIT
