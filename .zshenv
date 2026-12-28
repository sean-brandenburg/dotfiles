# Keep noninteractive shells free of completion, prompt and plugin initialization.
typeset -U path
export DOTNET_ROOT="$HOME/dotnet"
export PNPM_HOME="$HOME/Library/pnpm"
path=(
  "$PNPM_HOME" "$HOME/.local/bin" "$HOME/bin"
  /Library/TeX/texbin /usr/local/scripts /opt/homebrew/opt/curl/bin
  /opt/homebrew/bin /opt/homebrew/sbin /usr/local/bin
  "${(@)path:#}" "$DOTNET_ROOT" "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/mason/bin"
)
