#!/usr/bin/env bash
#
# install.sh — symlink the dotfiles in this repo into your home directory.
#
# Safe to re-run. Existing real files are backed up to ~/.dotfiles-backup/<timestamp>
# before being replaced with a symlink. *.example / *.local.example files are never linked.

set -euo pipefail

# Resolve the repo directory (works regardless of where you run this from).
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

# Colors
GREEN=$'\033[0;32m'; YELLOW=$'\033[0;33m'; BLUE=$'\033[0;34m'; DIM=$'\033[2m'; RESET=$'\033[0m'

# Map of "repo/relative/path" => "target relative to $HOME"
# (associative arrays require bash 3.2+, which macOS ships)
link() {
  local src="$DOTFILES_DIR/$1"
  local dest="$HOME/$2"

  if [ ! -e "$src" ]; then
    printf '%s  skip   %s (source missing)%s\n' "$YELLOW" "$1" "$RESET"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  # Already the correct symlink? Nothing to do.
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    printf '%s  ok     %s%s\n' "$DIM" "$2" "$RESET"
    return
  fi

  # A real file/dir (or wrong link) is in the way — back it up.
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$BACKUP_DIR$(dirname "/$2")"
    mv "$dest" "$BACKUP_DIR/$2"
    printf '%s  backup %s -> ~/.dotfiles-backup/%s\n' "$BLUE" "$2" "$RESET"
  fi

  ln -sfn "$src" "$dest"
  printf '%s  link   %s%s\n' "$GREEN" "$2" "$RESET"
}

echo "Installing dotfiles from $DOTFILES_DIR"
echo

link "zsh/.zshrc"               ".zshrc"
link "zsh/.zprofile"            ".zprofile"
link "git/.gitconfig"           ".gitconfig"
link "git/.gitignore_global"    ".gitignore_global"
link "prettier/.prettierrc"     ".prettierrc"
link "claude/CLAUDE.md"         ".claude/CLAUDE.md"
link "config/gh/config.yml"     ".config/gh/config.yml"

# First-run helper: seed ~/.zshrc.local from the example so secret env vars
# have a home (gitignored, never committed).
if [ ! -f "$HOME/.zshrc.local" ]; then
  cp "$DOTFILES_DIR/zsh/.zshrc.local.example" "$HOME/.zshrc.local"
  printf '%s  seed   ~/.zshrc.local (edit it and add your real tokens)%s\n' "$YELLOW" "$RESET"
fi

echo
echo "Done. Open a new shell or run: source ~/.zshrc"
[ -d "$BACKUP_DIR" ] && echo "Replaced files were backed up to: $BACKUP_DIR"
