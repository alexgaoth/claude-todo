---
description: Add a global todo linked to this conversation
argument-hint: [what is left to do]
allowed-tools: Bash(claude-todo:*)
---

Add a global todo for the current conversation with this text:

$ARGUMENTS

Run `claude-todo add` with that text as a single shell-quoted argument. Do not pass
`--dir` or `--session` — the working directory and session id are captured
automatically, and overriding them links the wrong conversation.

Before running, sharpen the text if it is vague. It should say what is **left to do**,
not what the conversation was about, and fit on one line. "Finish the migration" is
weak; "port the package script to Ubuntu and verify the apt path" is what they need to
read six days from now. If you reworded it, show what you recorded and say why in one
line.

Then confirm with the id and the resume line the CLI prints. Nothing more.

If no text was given, run `claude-todo` instead and ask which piece of open work they
want recorded.
