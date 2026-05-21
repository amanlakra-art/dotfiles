#!/bin/bash
# install.sh — Deploy Claude Code skills to ~/.claude/commands/

SOURCE="$(dirname "$0")/claude/commands"
DEST="$HOME/.claude/commands"

mkdir -p "$DEST"

for file in "$SOURCE"/*.md; do
  filename=$(basename "$file")
  cp "$file" "$DEST/$filename"
  echo "Installed: $filename → $DEST/$filename"
done

echo ""
echo "Done. Restart Claude Code to pick up new skills."
