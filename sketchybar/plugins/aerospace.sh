#!/bin/bash
set -euo pipefail

SID="${1:-}"
SENDER="${SENDER:-}"
FOCUSED_WORKSPACE="${FOCUSED_WORKSPACE:-}"

# Validate workspace ID (alphanumeric only)
if [[ ! "$SID" =~ ^[a-zA-Z0-9]+$ ]]; then
  exit 1
fi

# Handle click events
if [ "$SENDER" = "mouse.clicked" ]; then
  /opt/homebrew/bin/aerospace workspace "$SID"
  exit 0
fi

# Use the env var passed by aerospace hook, fallback to querying
if [ -n "$FOCUSED_WORKSPACE" ]; then
  FOCUSED="$FOCUSED_WORKSPACE"
else
  FOCUSED=$(aerospace list-workspaces --focused 2>/dev/null || true)
fi

HAS_WINDOWS=$(aerospace list-workspaces --monitor all --empty no 2>/dev/null || true)

IS_FOCUSED=false
IS_ACTIVE=false

if [ "$SID" = "$FOCUSED" ]; then
  IS_FOCUSED=true
fi

for ws in $HAS_WINDOWS; do
  if [ "$SID" = "$ws" ]; then
    IS_ACTIVE=true
    break
  fi
done

# Dedicated workspaces (1, 2, 3) have both icon + label
# Generic workspaces have only icon
DEDICATED="1 2 3"
IS_DEDICATED=false
for d in $DEDICATED; do
  if [ "$SID" = "$d" ]; then
    IS_DEDICATED=true
    break
  fi
done

if $IS_FOCUSED; then
  if $IS_DEDICATED; then
    sketchybar --set space.$SID \
      icon.color=0xff1a1b26 \
      label.color=0xff1a1b26 \
      background.drawing=on \
      background.color=0xff7aa2f7 \
      drawing=on
  else
    sketchybar --set space.$SID \
      icon.color=0xff1a1b26 \
      background.drawing=on \
      background.color=0xff7aa2f7 \
      drawing=on
  fi
elif $IS_ACTIVE; then
  if $IS_DEDICATED; then
    sketchybar --set space.$SID \
      icon.color=0xffc0caf5 \
      label.color=0xffc0caf5 \
      background.drawing=on \
      background.color=0xff24283b \
      drawing=on
  else
    sketchybar --set space.$SID \
      icon.color=0xffc0caf5 \
      background.drawing=on \
      background.color=0xff24283b \
      drawing=on
  fi
else
  if $IS_DEDICATED; then
    sketchybar --set space.$SID \
      icon.color=0xff565f89 \
      label.color=0xff565f89 \
      background.drawing=on \
      background.color=0xff1a1b26 \
      drawing=on
  else
    sketchybar --set space.$SID \
      drawing=off
  fi
fi
