#!/usr/bin/env bash
#
# StackForge Skills Bundle — Quick Installer
# Copies all 8 Claude skills to ~/.claude/skills/
#

set -euo pipefail

SKILLS_DIR="$HOME/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/skills"

SKILLS=(
  "pr-reviewer"
  "dotnet-async-reviewer"
  "async-concurrency-reviewer"
  "sql-query-reviewer"
  "dockerfile-reviewer"
  "commit-message-writer"
  "readme-writer"
  "linkedin-carousel-factory"
)

echo ""
echo "  StackForge Skills Bundle Installer"
echo "  ==================================="
echo ""

# Check source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "  ERROR: skills/ directory not found."
  echo "  Make sure you're running this from the bundle directory."
  exit 1
fi

# Create target directory
mkdir -p "$SKILLS_DIR"

# Install each skill
installed=0
skipped=0

for skill in "${SKILLS[@]}"; do
  if [ ! -d "$SOURCE_DIR/$skill" ]; then
    echo "  [SKIP] $skill — directory not found in bundle"
    ((skipped++))
    continue
  fi

  if [ ! -f "$SOURCE_DIR/$skill/SKILL.md" ]; then
    echo "  [SKIP] $skill — missing SKILL.md (broken skill)"
    ((skipped++))
    continue
  fi

  if [ -d "$SKILLS_DIR/$skill" ]; then
    echo "  [UPDATE] $skill — overwriting existing"
  else
    echo "  [INSTALL] $skill"
  fi

  cp -r "$SOURCE_DIR/$skill" "$SKILLS_DIR/"
  ((installed++))
done

echo ""
echo "  Done! $installed skills installed, $skipped skipped."
echo ""

# Verify
echo "  Installed skills:"
for skill in "${SKILLS[@]}"; do
  if [ -f "$SKILLS_DIR/$skill/SKILL.md" ]; then
    echo "    [ok] $skill"
  else
    echo "    [!!] $skill — SKILL.md not found, check installation"
  fi
done

echo ""
echo "  Skills directory: $SKILLS_DIR"
echo "  Restart Claude Code to activate the new skills."
echo ""
