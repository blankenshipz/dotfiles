## Dotfiles

My configuration files, using the strategy outlined [here](https://developer.atlassian.com/blog/2016/02/best-way-to-store-dotfiles-git-bare-repo/)

Includes zsh (prezto), Neovim (LazyVim), Ghostty, and a Brewfile.

# Install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/blankenshipz/dotfiles/master/setup.sh)
```

Existing files that would be overwritten are moved to `~/.dotfiles-backup/`.
Manage the repo afterwards with the `dot` alias, e.g. `dot status`, `dot add`, `dot commit`.
