# Brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Core apps
sh install.sh

stow --ignore='^jots$' -t ~/.config config/

mkdir -p ~/.jots/templates
stow -d config/jots -t ~/.jots/templates templates

stow -t ~ git zsh
mkdir -p ~/.agents/skills ~/.claude/skills ~/.codex
stow -d ai -t ~ claude codex
stow -d ai -t ~/.agents/skills skills
stow -d ai -t ~/.claude/skills skills
