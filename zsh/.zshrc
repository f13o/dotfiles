# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Completions
autoload -Uz compinit && compinit

## Aliases
[ -f ~/.aliases ] && source ~/.aliases

# z init
eval "$(zoxide init zsh)"

# Editor
export EDITOR=nvim

# pnpm
export PNPM_HOME="/Users/francis/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

fpath+=~/.zfunc; autoload -Uz compinit; compinit

zstyle ':completion:*' menu select

export PATH="$PATH:$(go env GOPATH)/bin" >> ~/.zshrc
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/francis/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/francis/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/francis/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/francis/google-cloud-sdk/completion.zsh.inc'; fi
