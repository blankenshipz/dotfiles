# Homebrew
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"

# ~/.local/bin (uv, etc.)
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# Setup prezto
if [[ -s "${ZDOTDIR:-$HOME}/.zprezto/init.zsh" ]]; then
  source "${ZDOTDIR:-$HOME}/.zprezto/init.zsh"
fi

# fzf (completion + key bindings)
command -v fzf >/dev/null && source <(fzf --zsh)
export FZF_DEFAULT_COMMAND='rg --files --no-ignore --hidden --follow --glob "!.git/*"'

# Setup an alias for managing this configuration
alias dot='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# Normal Aliases
alias tf='terraform'
alias scratch='mkdir -p ~/Code/scratchpad && cd ~/Code/scratchpad && nvim .'
alias todo='rg "(?:\*|-) \[ \]" ~/vimwiki/meetings'
alias todos='todo'
alias wiki='nvim ~/vimwiki/index.md'
alias gpfwl='git push --force-with-lease'
alias gpf='gpfwl'
alias dgb='docker run --rm -it -v ~/.ssh:/root/.ssh -v $PWD:/go/src/app -w /go/src/app golang:latest /bin/bash -c "go build"'
alias docker-go-build='dgb'
alias fixup="git add . && git commit --fixup HEAD  && git rebase -i main"
alias pr="gh pr create"

# Set neovim as the editor
export EDITOR=nvim
export VISUAL=nvim

# Go
export GOPATH=$HOME/Code/go
export PATH=$PATH:$GOPATH/bin

# Google Cloud SDK (Homebrew cask)
if [ -n "$HOMEBREW_PREFIX" ] && [ -d "$HOMEBREW_PREFIX/share/google-cloud-sdk" ]; then
  source "$HOMEBREW_PREFIX/share/google-cloud-sdk/path.zsh.inc"
  source "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc"
fi

# pyenv / poetry / nvm, only if installed
export PYENV_ROOT="$HOME/.pyenv"
[ -d "$PYENV_ROOT/bin" ] && export PATH="$PYENV_ROOT/bin:$PATH"
command -v pyenv >/dev/null && eval "$(pyenv init -)"

[ -d "$HOME/.poetry/bin" ] && export PATH="$HOME/.poetry/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# Commit Signing
export GPG_TTY=$(tty)
