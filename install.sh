#!/bin/sh
# Symlink the CLI onto PATH, the skill into ~/.claude/skills, and the slash
# commands into ~/.claude/commands, matching the layout the rest of these skill
# repos use. Re-running is safe.
set -eu

repo=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
bindir="$HOME/.local/bin"
skilldir="$HOME/.claude/skills"
cmddir="$HOME/.claude/commands"

mkdir -p "$bindir" "$skilldir" "$cmddir"
chmod +x "$repo/bin/claude-todo"
ln -sfn "$repo/bin/claude-todo" "$bindir/claude-todo"
ln -sfn "$repo/skills/todo" "$skilldir/todo"

# Commands are linked file by file rather than as a whole directory, so this
# cannot take over ~/.claude/commands from anything else living there.
for cmd in "$repo"/commands/*.md; do
  ln -sfn "$cmd" "$cmddir/$(basename "$cmd")"
done

echo "installed:"
echo "  $bindir/claude-todo -> $repo/bin/claude-todo"
echo "  $skilldir/todo -> $repo/skills/todo"
for cmd in "$repo"/commands/*.md; do
  echo "  $cmddir/$(basename "$cmd")"
done

case ":$PATH:" in
  *":$bindir:"*) ;;
  *) echo; echo "warning: $bindir is not on your PATH; add it to use 'claude-todo' directly" ;;
esac
