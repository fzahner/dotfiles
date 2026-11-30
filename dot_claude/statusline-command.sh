#!/bin/bash
# Claude Code status line.
# Shows: current directory, git branch (clickable), worktree (if any), model
# name, context window remaining, and estimated session cost.
input=$(cat)

cwd=$(printf '%s' "$input" | jq -r '.workspace.current_dir')
model=$(printf '%s' "$input" | jq -r '.model.display_name')
wt_name=$(printf '%s' "$input" | jq -r '.worktree.name // empty')
wt_branch=$(printf '%s' "$input" | jq -r '.worktree.branch // empty')
git_worktree=$(printf '%s' "$input" | jq -r '.workspace.git_worktree // empty')
ctx_remaining=$(printf '%s' "$input" | jq -r '.context_window.remaining_percentage // empty')
repo_host=$(printf '%s' "$input" | jq -r '.workspace.repo.host // empty')
repo_owner=$(printf '%s' "$input" | jq -r '.workspace.repo.owner // empty')
repo_name=$(printf '%s' "$input" | jq -r '.workspace.repo.name // empty')
cost_usd=$(printf '%s' "$input" | jq -r '.cost.total_cost_usd // empty')

# Shorten $HOME to ~ in the displayed path.
dir_display=${cwd/#$HOME/\~}

# Prefer the branch reported for an explicit --worktree session; otherwise ask
# git directly. --no-optional-locks avoids contending with concurrent git ops.
branch=""
if [ -n "$wt_branch" ]; then
  branch="$wt_branch"
elif command -v git >/dev/null 2>&1; then
  branch=$(git --no-optional-locks -C "$cwd" branch --show-current 2>/dev/null || true)
fi

# Link to the branch page on the repo host (best-effort; left unlinked if the
# host/owner/name aren't known, e.g. no origin remote).
branch_url=""
if [ -n "$branch" ] && [ -n "$repo_host" ] && [ -n "$repo_owner" ] && [ -n "$repo_name" ]; then
  case "$repo_host" in
    *gitlab*) branch_url="https://${repo_host}/${repo_owner}/${repo_name}/-/tree/${branch}" ;;
    *)        branch_url="https://${repo_host}/${repo_owner}/${repo_name}/tree/${branch}" ;;
  esac
fi

RESET=$'\033[0m'
DIM=$'\033[2m'
BLUE=$'\033[34m'
GREEN=$'\033[32m'
YELLOW=$'\033[33m'
MAGENTA=$'\033[35m'

# Nerd Font glyphs, kept dim so they read as small markers rather than
# decoration. All are 4-hex-digit Private Use Area / BMP codepoints.
ICON_BRANCH=$''
ICON_WORKTREE=$''
ICON_CTX=$'󰟶'

# Wraps $2 in an OSC 8 terminal hyperlink pointing at $1; if $1 is empty,
# prints $2 unchanged so unlinkable cases (e.g. no origin remote) degrade
# gracefully.
hyperlink() {
  if [ -n "$1" ]; then
    printf '\033]8;;%s\033\\%s\033]8;;\033\\' "$1" "$2"
  else
    printf '%s' "$2"
  fi
}

out="${BLUE}${dir_display}${RESET}"

if [ -n "$branch" ]; then
  out="${out} ${DIM}on ${ICON_BRANCH} ${RESET}${GREEN}$(hyperlink "$branch_url" "$branch")${RESET}"
fi

wt_label="${wt_name:-$git_worktree}"
if [ -n "$wt_label" ]; then
  out="${out} ${DIM}[${ICON_WORKTREE} worktree:${RESET} ${YELLOW}${wt_label}${RESET}${DIM}]${RESET}"
fi


if [ -n "$ctx_remaining" ]; then
    ctx_display=$(printf '%.0f' "$ctx_remaining" 2>/dev/null || printf '%s' "$ctx_remaining")
    out="${out} ${DIM}(${MAGENTA}${model}${RESET}${DIM} | ${ICON_CTX} ${ctx_display}%)${RESET}"
else
    out="${out} ${DIM}(${MAGENTA}${model}${RESET}${DIM})${RESET}"
fi

if [ -n "$cost_usd" ]; then
  cost_display=$(printf '%.2f' "$cost_usd" 2>/dev/null || printf '%s' "$cost_usd")
  out="${out} ${DIM}\$${cost_display}${RESET}"
fi

# Remote control indicator, right-aligned. The status line JSON has no RC
# field; Claude Code records the bridge link as bridgeSessionId in this
# session's ~/.claude/sessions/<pid>.json while Remote Control is connected.
session_id=$(printf '%s' "$input" | jq -r '.session_id // empty')
rc_on=""
if [ -n "$session_id" ]; then
  rc_on=$(jq -r --arg sid "$session_id" 'select(.sessionId == $sid and (.bridgeSessionId // "") != "") | "1"' "$HOME"/.claude/sessions/*.json 2>/dev/null | head -n1)
fi

if [ -n "$rc_on" ]; then
  ICON_RC=$'󰢹'
  rc_str="${GREEN}${ICON_RC} RC${RESET}"
  # Terminal width: controlling tty first, then $COLUMNS.
  cols=$({ stty size </dev/tty; } 2>/dev/null | cut -d" " -f2)
  cols=${cols:-${COLUMNS:-0}}
  # Visible length of left part (strip SGR and OSC 8 sequences).
  plain=$(printf '%s' "$out" | sed -E $'s/\033\\][^\033]*\033\\\\//g; s/\033\\[[0-9;]*m//g')
  left_len=$(LC_ALL=C.UTF-8 bash -c 'echo ${#1}' _ "$plain")
  rc_len=5   # icon + space + "RC" = 4, plus 1 spare
  # Leave a small right margin since the UI may pad the status line.
  pad=$(( cols - left_len - rc_len - 4 ))
  if [ "$pad" -gt 0 ]; then
    printf '%s%*s%s' "$out" "$pad" "" "$rc_str"
  else
    printf '%s %s' "$out" "$rc_str"
  fi
else
  printf '%s' "$out"
fi
