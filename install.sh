#!/usr/bin/env bash
#
# install.sh — link this Claude Code setup into ~/.claude
#
# Symlinks CLAUDE.md, settings.json, and each custom skill into ~/.claude/.
# Anything already there is backed up to ~/.claude-setup-backup/<timestamp> first.
# Safe to re-run.

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$HOME/.claude-setup-backup/$(date +%Y%m%d-%H%M%S)"

GREEN=$'\033[0;32m'; YELLOW=$'\033[0;33m'; BLUE=$'\033[0;34m'; DIM=$'\033[2m'; RESET=$'\033[0m'

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    printf '%s  ok     %s%s\n' "$DIM" "${dest/#$HOME/~}" "$RESET"; return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$(dirname "$BACKUP_DIR/${dest#$HOME/}")"
    mv "$dest" "$BACKUP_DIR/${dest#$HOME/}"
    printf '%s  backup %s%s\n' "$BLUE" "${dest/#$HOME/~}" "$RESET"
  fi
  ln -sfn "$src" "$dest"
  printf '%s  link   %s%s\n' "$GREEN" "${dest/#$HOME/~}" "$RESET"
}

echo "Linking Claude setup from $SRC into $CLAUDE_DIR"
echo

link "$SRC/CLAUDE.md"      "$CLAUDE_DIR/CLAUDE.md"
link "$SRC/settings.json"  "$CLAUDE_DIR/settings.json"

for skill in "$SRC"/skills/*/; do
  [ -d "$skill" ] || continue
  link "${skill%/}" "$CLAUDE_DIR/skills/$(basename "$skill")"
done

echo
echo "Done."
[ -d "$BACKUP_DIR" ] && echo "Replaced files were backed up to: ${BACKUP_DIR/#$HOME/~}"
echo "Note: MCP servers live in ~/.claude.json — copy from mcp-servers.example.json and add your own tokens."
