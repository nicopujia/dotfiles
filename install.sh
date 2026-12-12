#!/bin/bash
# Sets up a new Mac or Linux machine. Safe to run again.
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Names from a list file, skipping # comments and blank lines
list() { sed 's/#.*//' "$DIR/$1"; }

# Homebrew, then everything in brew.txt and cask.txt (casks are Mac apps)
source "$DIR/shell.sh"
if ! command -v brew >/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    source "$DIR/shell.sh"
fi
brew install $(list brew.txt)
if [[ "$OSTYPE" == darwin* ]]; then brew install --cask --adopt $(list cask.txt); fi

# Node through fnm (pnpm needs it below); the latest LTS is the default
eval "$(fnm env --shell bash)"
fnm install --lts
fnm default lts-latest

# Link every file in home/ into ~, replacing real files already there
cd "$DIR/home"
find . -type f ! -name .DS_Store | while read -r file; do
    target="$HOME/${file#./}"
    if [[ -f "$target" && ! -L "$target" ]]; then rm "$target"; fi
done
stow --no-folding --ignore='\.DS_Store' -d "$DIR" -t ~ home
ln -sf "$DIR/shell.sh" ~/.zshrc
# Link each shared skill into ~/.claude/skills one by one, so skills only this machine has can sit next to them.
# Older runs made the whole folder a link, or a stray link inside it: remove those first.
if [[ -L ~/.claude/skills ]]; then rm ~/.claude/skills; fi
if [[ -L ~/.claude/skills/skills ]]; then rm ~/.claude/skills/skills; fi
mkdir -p ~/.claude/skills
for skill in "$DIR"/home/.agents/skills/*/; do ln -sfn "${skill%/}" ~/.claude/skills/; done
# Remove links left by shared skills that were renamed or deleted.
for link in ~/.claude/skills/*; do if [[ -L "$link" && ! -e "$link" ]]; then rm "$link"; fi; done
mkdir -p ~/.ssh/sockets  # for ControlPath in .ssh/config
if [[ "$OSTYPE" == linux-gnu* ]]; then ln -sf "$DIR/shell.sh" ~/.bash_aliases; fi

# Tools that come from uv and pnpm instead of Homebrew
for tool in $(list uv.txt); do uv tool install "$tool"; done
pnpm add -g $(list pnpm.txt)

echo "Done."
