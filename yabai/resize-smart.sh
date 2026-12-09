#!/usr/bin/env bash

set -euo pipefail

readonly CONFIG_DIR=${XDG_CONFIG_HOME:-"$HOME/.config"}/yabai
# shellcheck source=/dev/null
. "$CONFIG_DIR/lib.sh"

delta=${1:?usage: resize-smart.sh DELTA}
digits=${delta#-}
case "$digits" in
  '' | *[!0-9]*) die "delta must be an integer: $delta" ;;
esac

resize() {
  "$YABAI_BIN" -m window --resize "$1" 2>/dev/null
}

is_floating=$("$YABAI_BIN" -m query --windows --window | "$JQ_BIN" -r '.["is-floating"]')

if [ "$is_floating" = true ]; then
  # Floating windows have no split tree: grow/shrink from the bottom-right corner.
  resize "right:${delta}:0"
  exit 0
fi

# Tiled windows: a resize moves the nearest split ratio by delta / split width, so
# "left:-d" grows a window that sits right of a split and "right:+d" grows one that
# sits left of it.
#
# Try the left/top edges first. yabai (v7.1.25, area_make_pair) floors the right
# child's width but rounds its x offset, so the right child's right edge often ends
# 1px short of its parent's. window_node_fence(DIR_EAST) then treats the window's
# own parent split as an east fence, and "right:+d" shrinks the window instead of
# growing it, flipping back and forth as the ratio changes. Left children copy the
# parent's x/y exactly, so the west/north lookups are always correct, and when they
# fail the window is in the left subtree of every split, where east/south are real.
resize "left:$((-delta)):0" ||
  resize "right:${delta}:0" ||
  resize "top:0:$((-delta))" ||
  resize "bottom:0:${delta}"
