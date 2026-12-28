if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

ZVM_INIT_MODE=sourcing
zinit light jeffreytse/zsh-vi-mode

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Load completions
autoload -Uz compinit && compinit

zinit cdreplay -q

bindkey -v # vim mode
KEYTIMEOUT=1 # 10ms window for vim multi-key sequences

bindkey '^r' history-search-backward
bindkey '^f' autosuggest-accept

# History
HISTSIZE=10000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' # case insensitive match
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}" # show options with ls colors
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# oh-my-posh prompt (Don't run in default mac terminal because it doesn't support ANSI characters)
if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
    eval "$(oh-my-posh init zsh --config $HOME/dotfiles/.config/ohmyposh/tokyonight.json)"
fi

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
    export EDITOR='vim'
else
    export EDITOR='nvim'
fi

# Raise file descriptor limit (mongo uses a lot of them)
ulimit -n 64000

# Aliases
alias e="$EDITOR"
alias vim="$EDITOR"
alias t="herdr"
alias npm="pnpm"
alias ls="ls -al --color=auto"
alias lg="lazygit"
alias gr='cd $(git rev-parse --show-toplevel)'
alias gu='git reset HEAD~1 --soft'
alias finder="open"
alias cc="claude"
alias cr="claude --resume"

# To allow for rails to source the cpp headers it needs
alias bundle='CPPFLAGS="-I/opt/homebrew/include" LDFLAGS="-L/opt/homebrew/lib" PKG_CONFIG_PATH="/opt/homebrew/lib/pkgconfig" bundle'
alias gem='CPPFLAGS="-I/opt/homebrew/include" LDFLAGS="-L/opt/homebrew/lib" PKG_CONFIG_PATH="/opt/homebrew/lib/pkgconfig" gem'
alias sall='exec zsh -l'

[[ -r ~/.env ]] && source ~/.env
[[ -r ~/.zshlocal ]] && source ~/.zshlocal
[[ -r ~/.zshscripts ]] && source ~/.zshscripts

# Honor go env -w as well as exported Go settings.
if (( $+commands[go] )); then
  go_paths=("${(@f)$(go env GOBIN GOPATH)}")
  if [[ -n $go_paths[1] ]]; then
    path=("$go_paths[1]" $path)
  elif [[ -n ${go_paths[2]%%:*} ]]; then
    path=("${go_paths[2]%%:*}/bin" $path)
  fi
  unset go_paths
fi
