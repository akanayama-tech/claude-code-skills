#!/bin/bash
# Claude Code Skills Installer (macOS / Linux)
# Run: bash install.sh

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.claude/skills"

mkdir -p "$TARGET_DIR"

count=0
for skill_dir in "$SCRIPT_DIR"/*/; do
    skill_name=$(basename "$skill_dir")
    [ "$skill_name" = ".git" ] && continue

    rm -rf "$TARGET_DIR/$skill_name"
    cp -r "$skill_dir" "$TARGET_DIR/$skill_name"
    echo "Installed: $skill_name"
    count=$((count + 1))
done

echo ""
echo "Done. $count skills installed to $TARGET_DIR"
