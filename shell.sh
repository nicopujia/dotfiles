# Homebrew (macOS or Linux)
for _brew in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [ -x "$_brew" ] && eval "$("$_brew" shellenv)" && break
done
unset _brew

# Tools installed outside Homebrew
export PNPM_HOME="$HOME/.local/share/pnpm"
export PATH="$PNPM_HOME/bin:$HOME/.local/bin:$PATH"

# Secrets
if [ -f ~/.env ]; then source ~/.env; fi

# Aliases
alias q="exit"
alias ":q"="exit"
alias c="clear"
alias cls="clear"
alias vps="ssh -tt pujia"
alias config="vim ~/.dotfiles/shell.sh"
alias reload="source ~/.dotfiles/shell.sh"
alias g="git"
alias dk="docker"
alias cl="claude --dangerously-skip-permissions"
