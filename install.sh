#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"

link() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%s)"
  fi
  ln -sf "$src" "$dst"
  echo "linked $dst -> $src"
}

# Hyprland
link "$DOTFILES/hypr" "$HOME/.config/hypr"

# Ghostty
link "$DOTFILES/ghostty/config.ghostty" "$HOME/.config/ghostty/config"

# Neovim
link "$DOTFILES/nvim" "$HOME/.config/nvim"

# Zsh
link "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"

echo "Done. Restart your shell / Hyprland."
