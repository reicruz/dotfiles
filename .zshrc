# Loaded only by the Day0 iTerm profile.
typeset -U path
path=("$HOME/.local/bin" "$HOME/.docker/bin" /opt/homebrew/bin /usr/local/bin $path)
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if ! command -v node >/dev/null && [[ -s "$NVM_DIR/nvm.sh" ]]; then
  source "$NVM_DIR/nvm.sh"
fi
export ZSH="$ZDOTDIR/oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git)
zstyle ':omz:update' mode disabled
DISABLE_AUTO_TITLE=true
source "$ZSH/oh-my-zsh.sh"
source "$ZDOTDIR/.p10k.zsh"
alias daycode='"$ZDOTDIR/code"'
source "$ZDOTDIR/highlighting/zsh-syntax-highlighting.zsh"
