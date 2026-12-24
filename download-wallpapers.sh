#!/usr/bin/env bash
# Optional wallpaper download for index-caelestia.
# Fetches the release archives from GitHub Releases (NOT stored in the git repo).
# Usage: ./download-wallpapers.sh [--static] [--animated]
set -euo pipefail

REPO="web-ind3x/index-caelestia"
DEST="${HOME}/Pictures/Wallpapers"
BASE="https://github.com/${REPO}/releases/latest/download"
WANT_STATIC=1
WANT_ANIMATED=1

for arg in "$@"; do
    case "$arg" in
        --static) WANT_STATIC=1; WANT_ANIMATED=0 ;;
        --animated) WANT_STATIC=0; WANT_ANIMATED=1 ;;
        --all) WANT_STATIC=1; WANT_ANIMATED=1 ;;
        -h|--help)
            echo "Usage: ./download-wallpapers.sh [--static|--animated|--all]"
            echo "  Downloads and extracts wallpapers into ~/Pictures/Wallpapers"
            exit 0 ;;
        *) echo "Unknown option: $arg" >&2; exit 1 ;;
    esac
done

command -v curl >/dev/null || { echo "ERROR: curl is required" >&2; exit 1; }
command -v tar >/dev/null || { echo "ERROR: tar is required" >&2; exit 1; }
command -v zstd >/dev/null || { echo "ERROR: zstd is required" >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$DEST"

fetch() {
    local name="$1"
    echo "==> Downloading ${name}.tar.zst (~${2})"
    curl -fL --retry 3 --progress-bar -o "$TMP/${name}.tar.zst" \
        "${BASE}/${name}.tar.zst"
    echo "==> Extracting into $DEST"
    tar --zstd -xf "$TMP/${name}.tar.zst" -C "$DEST"
}

(( WANT_STATIC )) && fetch "wallpapers-static" "1.38 GB"
(( WANT_ANIMATED )) && fetch "wallpapers-animated" "470 MB"

echo "==> Wallpapers ready in $DEST"
