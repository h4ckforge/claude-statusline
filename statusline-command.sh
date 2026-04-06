#!/usr/bin/env bash
# Claude Code status line
# Shows: model | cwd | rate limits | context | cost | time | lines changed

export PATH="$PATH:/c/Users/marti/.tools/jq"

input=$(cat)

MODEL=$(echo "$input" | jq -r '.model.display_name')
DIR=$(echo "$input" | jq -r '.workspace.current_dir')
COST=$(echo "$input" | jq -r '.cost.total_cost_usd // 0')
PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
DURATION_MS=$(echo "$input" | jq -r '.cost.total_duration_ms // 0')
RATE_5H=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // 0' | cut -d. -f1)
RATE_7D=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // 0' | cut -d. -f1)
LINES_ADD=$(echo "$input" | jq -r '.cost.total_lines_added // 0')
LINES_REM=$(echo "$input" | jq -r '.cost.total_lines_removed // 0')

CYAN='\033[36m'; GREEN='\033[32m'; YELLOW='\033[33m'; RED='\033[31m'; RESET='\033[0m'

# Bar color based on context usage
if [ "$PCT" -ge 90 ]; then BAR_COLOR="$RED"
elif [ "$PCT" -ge 70 ]; then BAR_COLOR="$YELLOW"
else BAR_COLOR="$GREEN"; fi

# Rate limit color (5h)
if [ "$RATE_5H" -ge 80 ]; then R5_COLOR="$RED"
elif [ "$RATE_5H" -ge 50 ]; then R5_COLOR="$YELLOW"
else R5_COLOR="$GREEN"; fi

# Rate limit color (7d)
if [ "$RATE_7D" -ge 80 ]; then R7_COLOR="$RED"
elif [ "$RATE_7D" -ge 50 ]; then R7_COLOR="$YELLOW"
else R7_COLOR="$GREEN"; fi

FILLED=$((PCT / 10)); EMPTY=$((10 - FILLED))
printf -v FILL "%${FILLED}s"; printf -v PAD "%${EMPTY}s"
BAR="${FILL// /█}${PAD// /░}"

MINS=$((DURATION_MS / 60000)); SECS=$(((DURATION_MS % 60000) / 1000))

BRANCH=""
git rev-parse --git-dir > /dev/null 2>&1 && BRANCH=" | 🌿 $(git branch --show-current 2>/dev/null)"

COST_FMT=$(printf '$%.2f' "$COST")

# Línea 1: modelo | directorio | rate limits
echo -e "${CYAN}[$MODEL]${RESET} 📁 ${DIR##*/}$BRANCH | 5h: ${R5_COLOR}${RATE_5H}%${RESET} | 7d: ${R7_COLOR}${RATE_7D}%${RESET}"

# Línea 2: contexto | costo | tiempo | líneas
echo -e "${BAR_COLOR}${BAR}${RESET} ${PCT}% | ${YELLOW}${COST_FMT}${RESET} | ⏱️ ${MINS}m ${SECS}s | +${LINES_ADD}/-${LINES_REM}"
