#!/bin/bash
input=$(cat)

GREEN='\e[32m'
CYAN='\e[36m'
AMBER='\e[33m'
DARK_RED='\e[31m'
MAGENTA='\e[35m'
RESET='\e[0m'

fill_bar() {
  local pct; pct=$(printf '%.0f' "$1")
  local width=${2:-10}
  local filled=$(( pct * width / 100 ))
  local empty=$(( width - filled ))
  local bar="" i
  for ((i=0; i<filled; i++)); do bar="${bar}█"; done
  for ((i=0; i<empty; i++)); do bar="${bar}░"; done
  printf '%s' "$bar"
}

cwd=$(echo "$input" | jq -r '.cwd // .workspace.current_dir // ""')
branch=$(git -C "$cwd" --no-optional-locks rev-parse --abbrev-ref HEAD 2>/dev/null)
[ -z "$branch" ] && branch="no branch"

raw_model=$(echo "$input" | jq -r '.model.id // empty')
effort=$(echo "$input" | jq -r '.effort.level // empty')

model_display=""
if [ -n "$raw_model" ]; then
  case "$raw_model" in
    *"opus-4-7"*)   model_display="Opus 4.7" ;;
    *"opus-4-5"*)   model_display="Opus 4.5" ;;
    *"sonnet-4-6"*) model_display="Sonnet 4.6" ;;
    *"sonnet-4-5"*) model_display="Sonnet 4.5" ;;
    *"haiku-4-5"*)  model_display="Haiku 4.5" ;;
    *)              model_display="${raw_model#claude-}" ;;
  esac
fi

effort_display=""
[ -n "$effort" ] && effort_display="$(echo "$effort" | tr '[:lower:]' '[:upper:]') effort"

used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
five=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
week=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')

branch_part="${GREEN}${branch}${RESET}"

model_part=""
if [ -n "$model_display" ]; then
  if [ -n "$effort_display" ]; then
    model_part="${MAGENTA}${model_display} ${effort_display}${RESET}"
  else
    model_part="${MAGENTA}${model_display}${RESET}"
  fi
fi

ctx_part=""
if [ -n "$used" ]; then
  pct=$(printf '%.0f' "$used")
  bar=$(fill_bar "$used" 10)
  ctx_part="${CYAN}ctx: ${bar} ${pct}%${RESET}"
fi

five_part=""
if [ -n "$five" ]; then
  pct=$(printf '%.0f' "$five")
  bar=$(fill_bar "$five" 10)
  five_part="${AMBER}5h: ${bar} ${pct}%${RESET}"
fi

week_part=""
if [ -n "$week" ]; then
  pct=$(printf '%.0f' "$week")
  bar=$(fill_bar "$week" 10)
  week_part="${DARK_RED}7d: ${bar} ${pct}%${RESET}"
fi

parts="$branch_part"
[ -n "$model_part" ] && parts="$parts | $model_part"
[ -n "$ctx_part"   ] && parts="$parts | $ctx_part"
[ -n "$five_part"  ] && parts="$parts | $five_part"
[ -n "$week_part"  ] && parts="$parts | $week_part"

printf "%b" "$parts"
