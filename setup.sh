#!/usr/bin/env bash
set -euo pipefail

cd "$HOME"
DOTFILES="$HOME/.dotfiles"
dot() { git --git-dir="$DOTFILES" --work-tree="$HOME" "$@"; }

## Clone thyself (bare repo, work tree is $HOME)
if [ ! -d "$DOTFILES" ]; then
  echo "Cloning the dotfiles repo to this machine..."
  git clone --bare https://github.com/blankenshipz/dotfiles.git "$DOTFILES"

  # Move any files that would be overwritten into a backup folder
  BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
  dot ls-tree -r --name-only HEAD | while read -r f; do
    if [ -e "$HOME/$f" ]; then
      mkdir -p "$BACKUP/$(dirname "$f")"
      mv "$HOME/$f" "$BACKUP/$f"
      echo "Backed up ~/$f to $BACKUP/$f"
    fi
  done

  dot checkout
  dot config --local status.showUntrackedFiles no
fi

## Homebrew
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

echo "Installing from Brewfile"
brew bundle --file="$HOME/Brewfile"

## Prezto (zsh framework, provides the "pure" prompt)
if [ ! -d "$HOME/.zprezto" ]; then
  git clone --recursive https://github.com/sorin-ionescu/prezto.git "$HOME/.zprezto"
fi

## Neovim plugins (LazyVim installs everything on first launch)
nvim --headless "+Lazy! sync" +qa

echo "Done. Open Ghostty and run nvim."
