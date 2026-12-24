#!/usr/bin/env bash
# Maintainer helper: build the optional wallpaper release archives from a local
# wallpaper directory, excluding any file with "college" in its name.
# Usage: ./package-wallpapers.sh [wallpapers_dir] [output_dir]
set -euo pipefail

SRC="${1:-${HOME}/Pictures/Wallpapers}"
OUT="${2:-/tmp/index-caelestia-wallpapers}"
[[ -d "$SRC" ]] || { echo "ERROR: $SRC not found" >&2; exit 1; }
mkdir -p "$OUT"

COMMON=(--exclude='.git' --exclude='*college*' --exclude='.directory'
        --exclude='README.md' --exclude='*.md')

echo "==> Building wallpapers-static.tar.zst"
# shellcheck disable=SC2068
tar -C "$SRC" -cf - ${COMMON[@]} \
    --exclude='*.mp4' --exclude='*.gif' --exclude='*.webm' \
    --exclude='Animated' \
    . | zstd -T0 -19 -o "$OUT/wallpapers-static.tar.zst"

echo "==> Building wallpapers-animated.tar.zst"
( cd "$SRC" && find . -path ./.git -prune -o -type f \
    \( -iname '*.mp4' -o -iname '*.gif' -o -iname '*.webm' \) \
    ! -iname '*college*' -print0 ) \
  | tar -C "$SRC" --null -T - -cf - --exclude='*college*' \
  | zstd -T0 -19 -o "$OUT/wallpapers-animated.tar.zst"

ls -lh "$OUT"/*.tar.zst
