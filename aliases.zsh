# =========================================================
# Listing (eza)
# =========================================================

alias ls='eza --icons=auto'
alias ll='eza -lh --icons=auto --git'
alias la='eza -lah --icons=auto --git'
alias tree='eza --tree --icons=auto'

# Reuse ls completions for eza
compdef eza=ls

# =========================================================
# Core utilities
# =========================================================

alias cat='bat'
alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'

# =========================================================
# Navigation
# =========================================================

alias -- -='cd -'  # `cd -` jumps to previous directory

# =========================================================
# Git (the rest comes from oh-my-zsh's `git` plugin)
# =========================================================

alias glog='PAGER="less -F -X" git log'                              # -F quit if one screen, -X no clear on exit
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'
alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# =========================================================
# Claude Code
# =========================================================

# `cn` asks for a session name (Enter = current folder name), then starts claude
# with it; extra args pass through to claude, e.g. `cn --model opus`.
#
# Claude puts the name in the terminal title, which macOS / WSL terminals show on the tab.
# Konsole tabs follow the profile's tab title format instead, so swap that for the name
# via D-Bus while claude runs and put it back afterwards.
cn() {
  local name fmt qdbus=${commands[qdbus6]:-${commands[qdbus-qt6]:-$commands[qdbus]}}
  local -a konsole
  read "name?Session name [${PWD:t}]: "
  name=${name:-${PWD:t}}

  if [[ -n $KONSOLE_DBUS_SESSION && -n $qdbus ]]; then
    konsole=($qdbus $KONSOLE_DBUS_SERVICE $KONSOLE_DBUS_SESSION)
    fmt=$($konsole tabTitleFormat 0 2>/dev/null) && $konsole setTabTitleFormat 0 "$name"
  fi
  {
    claude -n "$name" "$@"
  } always {
    [[ -n $fmt ]] && $konsole setTabTitleFormat 0 "$fmt"
  }
}
