#!/bin/bash
set -euo pipefail

source "$CONFIG_DIR/plugins/icon_map.sh"
__icon_map "$INFO"

sketchybar --set "$NAME" label="$INFO" icon="$icon_result"
