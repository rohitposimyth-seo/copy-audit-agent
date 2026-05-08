#!/usr/bin/env bash
# Copy Audit — Installer
# Usage (GitHub):  curl -fsSL https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/install.sh | bash
# Usage (local):   bash ~/seomachine/copy-audit/install.sh

set -e

REPO_RAW="https://raw.githubusercontent.com/rohitposimyth-seo/copy-audit-agent/main/.claude/skills"
SKILLS_DIR="$HOME/.claude/skills"

echo ""
echo "Copy Audit — Installing..."
echo ""

# ── Detect local vs curl mode ────────────────────────────────────────────────
LOCAL_MODE=false
if [[ -n "${BASH_SOURCE[0]}" && "${BASH_SOURCE[0]}" != "bash" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  SKILLS_SRC="$SCRIPT_DIR/.claude/skills"
  if [[ -f "$SKILLS_SRC/copy-audit/SKILL.md" ]]; then
    LOCAL_MODE=true
  fi
fi

# ── Create directories ──────────────────────────────────────────────────────
mkdir -p "$SKILLS_DIR/copy-audit/references"

# ── Install skill files ──────────────────────────────────────────────────────
if [[ "$LOCAL_MODE" == true ]]; then
  echo "Installing from local copy-audit repo..."
  cp "$SKILLS_SRC/copy-audit/SKILL.md"                          "$SKILLS_DIR/copy-audit/SKILL.md"
  cp "$SKILLS_SRC/copy-audit/references/brand-docs-map.md"      "$SKILLS_DIR/copy-audit/references/brand-docs-map.md"
else
  echo "Downloading from GitHub..."
  curl -fsSL "$REPO_RAW/copy-audit/SKILL.md"                     -o "$SKILLS_DIR/copy-audit/SKILL.md"
  curl -fsSL "$REPO_RAW/copy-audit/references/brand-docs-map.md" -o "$SKILLS_DIR/copy-audit/references/brand-docs-map.md"
fi

echo "✅ Skill installed at: $SKILLS_DIR/copy-audit"
echo ""

# ── Done ─────────────────────────────────────────────────────────────────────
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  Copy Audit is installed. Two more things:"
echo ""
echo "  1. Confirm RankReady is installed on your WordPress site"
echo "     Required version: v1.1.1-beta.1 or higher"
echo "     Get it: https://github.com/adityaarsharma/rankready"
echo ""
echo "  2. Quit Claude Code fully and reopen it."
echo "     Mac: Cmd+Q  |  Windows: Alt+F4"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  Try it:"
echo "    /copy-audit https://yoursite.com/any-page/"
echo ""
echo "  Customise the brand-docs map for your sites:"
echo "    ~/.claude/skills/copy-audit/references/brand-docs-map.md"
echo ""
