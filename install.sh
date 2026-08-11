#!/bin/sh
# Symlink the CLI onto PATH and the skill into ~/.claude/skills, matching the
# layout the rest of these skill repos use. Re-running is safe.
set -eu

repo=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
bindir="$HOME/.local/bin"
skilldir="$HOME/.claude/skills"

mkdir -p "$bindir" "$skilldir"
chmod +x "$repo/bin/claude-todo"
ln -sfn "$repo/bin/claude-todo" "$bindir/claude-todo"
ln -sfn "$repo/skills/todo" "$skilldir/todo"

echo "installed:"
echo "  $bindir/claude-todo -> $repo/bin/claude-todo"
echo "  $skilldir/todo -> $repo/skills/todo"

case ":$PATH:" in
  *":$bindir:"*) ;;
  *) echo; echo "warning: $bindir is not on your PATH; add it to use 'claude-todo' directly" ;;
esac
