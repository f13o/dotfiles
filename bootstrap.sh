# Brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Core apps
sh install.sh

stow --ignore='^jots$' -t ~/.config config/

mkdir -p ~/.jots/templates
stow -d config/jots -t ~/.jots/templates templates

stow -t ~ git zsh
stow -d ai -t ~ claude codex
