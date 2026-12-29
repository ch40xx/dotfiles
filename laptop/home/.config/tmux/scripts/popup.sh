#!/usr/bin/env bash
# ~/.config/tmux/scripts/popup.sh
#
# Generic persistent-popup launcher for tmux.
#
# The core idea: running a command directly inside `tmux display-popup`
# kills the process the moment you close the popup. Instead, we run the
# command inside a detached background tmux session, and the popup merely
# *attaches* to that session. Closing the popup detaches you — the session
# (Claude mid-response, LazyGit's diff view, a scratch shell with your
# half-typed command) keeps running untouched in the background, and
# reopening the popup drops you right back into it.
#
# Sessions are namespaced by project directory (basename of $PWD), so the
# same label ("claude", "lazygit"...) gives you an independent, isolated
# instance per project instead of one global singleton fighting over state.
#
# Usage:
#   popup.sh <label> <command> [width] [height]
#
# Examples (see tmux.conf for the actual bindings):
#   popup.sh claude 'claude'      92% 92%
#   popup.sh lazygit  'lazygit'       92% 92%
#   popup.sh scratch  ''              80% 80%   # empty command = plain shell
#   popup.sh yazi     'yazi'          92% 92%

set -euo pipefail
export PATH="$HOME/.local/bin:$PATH"

label="${1:?usage: popup.sh <label> <command> [width] [height]}"
cmd="${2:-}"
width="${3:-85%}"
height="${4:-85%}"

if [[ -n "$cmd" ]] && ! command -v "${cmd%% *}" >/dev/null; then
  tmux display-message "${cmd%% *} is not installed"
  exit 0
fi

# Sanitize the project name into something tmux accepts as a session name
# (no dots/colons, which tmux treats as separators).
project="$(basename "$PWD" | tr -c 'A-Za-z0-9_\n-' '_')"
session="pop-${label}-${project}"

if ! tmux has-session -t "=${session}" 2>/dev/null; then
  if [[ -n "$cmd" ]]; then
    tmux new-session -d -s "$session" -c "$PWD" "$cmd"
  else
    tmux new-session -d -s "$session" -c "$PWD"
  fi
  # Keep the session alive even if you detach without a foreground process
  # (relevant for the empty-command "scratch" case).
  tmux set-option -t "$session" destroy-unattached off
fi

# -E: close the popup automatically when the attached session's client
# detaches or the session is killed from inside (e.g. `exit` in scratch).
tmux display-popup -E -w "$width" -h "$height" -T " ${label} · ${project} " \
  "env -u TMUX tmux attach-session -t '${session}'"
