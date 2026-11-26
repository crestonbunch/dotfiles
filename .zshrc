# macOS hands new terminals a soft open-file limit of 256; raise it (only up).
if [ "$(ulimit -Sn)" != "unlimited" ] && [ "$(ulimit -Sn)" -lt 65536 ]; then
  ulimit -n 65536
fi

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

# zsh-fzf-history-search
zinit ice lucid wait'0'
zinit light joshskidmore/zsh-fzf-history-search

# git aliases
alias gg='git status'
alias gc='git commit'
alias gw='git add -i'

# show my open GitHub PRs grouped by repo
alias work="$HOME/.local/bin/work"

# --- Bind Ctrl+G to "edit current command in $EDITOR" ---
autoload -z edit-command-line
zle -N edit-command-line
bindkey '^G' edit-command-line

bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward

# Zellij: attach to or create session based on current directory name
zj() {
  local session_name=$(basename "$PWD" | tr . _)
  if [[ -n ${ZELLIJ_SESSION_NAME:-} ]]; then
    [[ $session_name == "$ZELLIJ_SESSION_NAME" ]] && return 0
    zellij action switch-session --cwd "$PWD" -- "$session_name"
  else
    zellij attach "$session_name" -c
  fi
}

autoload -Uz compinit && compinit
source <(COMPLETE=zsh jj)

if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# path_helper and mise can put installed commands ahead of our local wrappers.
# Re-prepend local/bin after activation and apply the -U deduplication flag.
path=("$HOME/.local/bin" $path)

eval "$(starship init zsh)"
