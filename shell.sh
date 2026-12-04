alias ":q"="exit"
alias g="git"
alias c="clear"
alias cls="clear"
alias vps="ssh -tt pujia"
alias reload="source ~/.dotfiles/shell.sh"

export PNPM_HOME="$HOME/.local/share/pnpm"
export PATH="$PNPM_HOME/bin:$HOME/.local/bin:$PATH"

for _brew in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [ -x "$_brew" ] && eval "$("$_brew" shellenv)" && break
done
unset _brew

if command -v fnm >/dev/null; then
    if [ -n "$ZSH_VERSION" ]; then eval "$(fnm env --use-on-cd --shell zsh)"
    elif [ -n "$BASH_VERSION" ]; then eval "$(fnm env --use-on-cd --shell bash)"; fi
fi

if [ -f ~/.env ]; then source ~/.env; fi

if command -v zoxide >/dev/null; then
    if [ -n "$ZSH_VERSION" ]; then eval "$(zoxide init --cmd cd zsh)"
    elif [ -n "$BASH_VERSION" ]; then eval "$(zoxide init --cmd cd bash)"; fi
fi
