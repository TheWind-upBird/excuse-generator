#!/usr/bin/env bash
# excuse-generator installer for macOS / Linux / WSL / Git Bash
set -euo pipefail

SKILL_NAME="excuse-generator"
TARGET_ROOT="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
TARGET="$TARGET_ROOT/$SKILL_NAME"

# Resolve script directory (works even if called via curl | bash with a cloned repo)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "→ Installing $SKILL_NAME to $TARGET"

if [ -d "$TARGET" ]; then
    echo "  ⚠️  $TARGET already exists. Backing up to ${TARGET}.bak.$(date +%s)"
    mv "$TARGET" "${TARGET}.bak.$(date +%s)"
fi

mkdir -p "$TARGET"

# Copy every tracked file/dir except installers and git metadata
for item in SKILL.md README.md README.zh.md LICENSE \
            styles.md targets.md combos.md blacklist.md ratings.md lore.md \
            scenarios arsenal examples docs; do
    if [ -e "$SCRIPT_DIR/$item" ]; then
        cp -R "$SCRIPT_DIR/$item" "$TARGET/"
    fi
done

echo "✅ Installed."
echo ""
echo "Try it in Claude Code:"
echo "  > I told PM the migration would be done Tuesday. It's Thursday."
echo ""
echo "To uninstall:  rm -rf \"$TARGET\""
