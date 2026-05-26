#!/bin/bash
# Dotfiles installer — runs automatically in GitHub Codespaces,
# and manually on new Macs: bash ~/dotfiles/install.sh

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "→ Installing dotfiles from $DOTFILES_DIR"

# ── Claude Code ──────────────────────────────────────────────────────────────
mkdir -p "$HOME/.claude"

echo "  Claude: settings.json"
cp "$DOTFILES_DIR/claude-settings.json" "$HOME/.claude/settings.json"

echo "  Claude: statusline.sh"
cp "$DOTFILES_DIR/claude-statusline.sh" "$HOME/.claude/statusline.sh"
chmod +x "$HOME/.claude/statusline.sh"

echo "✓ Done"
