#!/bin/bash
set -euo pipefail
CPU=$(top -l 1 | grep -E "^CPU" | awk '{printf "%d", $3}')
if [[ ! "$CPU" =~ ^[0-9]+$ ]]; then
  CPU=0
fi
sketchybar --set "$NAME" label="${CPU}%"
