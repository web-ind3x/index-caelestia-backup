#!/usr/bin/env bash
# index-caelestia — deploy the sanitized rice configs (wallpapers are optional).
# Usage: ./install.sh [--wallpapers] [--packages]
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WALLPAPERS=0
PACKAGES=0
for arg in "$@"; do
    case "$arg" in
        --wallpapers) WALLPAPERS=1 ;;
        --packages) PACKAGES=1 ;;
        -h|--help)
            echo "Usage: ./install.sh [--wallpapers] [--packages]"
            echo "  --wallpapers   also download wallpapers from GitHub Releases (~1.85 GB)"
            echo "  --packages     install packages listed in pkg/ via pacman (Arch Linux)"
            exit 0 ;;
        *) echo "Unknown option: $arg" >&2; exit 1 ;;
    esac
done

backup() {
    local src="$1" dst="$2"
    [[ -e "$dst" ]] || return 0
    local bak="${dst}.index-caelestia-bak-$(date +%Y%m%d-%H%M%S)"
    mv "$dst" "$bak"
    echo "    Backed up $dst -> $bak"
}

echo "==> index-caelestia (inspired by Caelestia)"
echo "    Config dir : $HOME/.config"

mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/Desktop"
backup "$HOME/.config/caelestia" "$HOME/.config/caelestia"
backup "$HOME/.config/hypr" "$HOME/.config/hypr"
backup "$HOME/.config/quickshell/caelestia" "$HOME/.config/quickshell/caelestia"

cp -a "$REPO_DIR/config/caelestia" "$HOME/.config/caelestia"
cp -a "$REPO_DIR/config/hypr" "$HOME/.config/hypr"
mkdir -p "$HOME/.config/quickshell"
cp -a "$REPO_DIR/config/quickshell/caelestia" "$HOME/.config/quickshell/caelestia"

echo "==> Deploying app dotfiles"
for comp in "$REPO_DIR/dots"/*; do
    name="$(basename "$comp")"
    if [[ "$name" == "starship.toml" ]]; then
        cp -a "$comp" "$HOME/.config/starship.toml"
    else
        mkdir -p "$HOME/.config"
        cp -a "$comp" "$HOME/.config/$name"
    fi
done

echo "==> Deploying helper scripts and manual"
cp -a "$REPO_DIR/bin/." "$HOME/.local/bin/"
cp -a "$REPO_DIR/manual/jone-help" "$HOME/.local/bin/jone-help"
cp -a "$REPO_DIR/manual/jone-OS-Manual.pdf" "$HOME/Desktop/jone-OS-Manual.pdf"

# Add a terminal hint if fish/zsh config exists
for rc in "$HOME/.config/fish/config.fish" "$HOME/.zshrc"; do
    if [[ -f "$rc" ]] && ! grep -q 'jone-help' "$rc"; then
        echo '# index-caelestia: type jone-help for all keybinds' >> "$rc"
    fi
done

if (( PACKAGES )); then
    echo "==> Installing packages listed in pkg/ (requires sudo + Arch Linux)"
    mapfile -t core < <(grep -v '^#' "$REPO_DIR/pkg/pkg-core.txt" | awk 'NF')
    mapfile -t aur < <(grep -v '^#' "$REPO_DIR/pkg/pkg-aur.txt" | awk 'NF')
    sudo pacman -S --needed --noconfirm "${core[@]}"
    echo "    AUR packages (install via your AUR helper, e.g. yay -S):"
    echo "    ${aur[*]}"
fi

if (( WALLPAPERS )); then
    "$REPO_DIR/download-wallpapers.sh"
fi

echo "==> Done! Log out and back in to apply the rice."
echo "    Super      -> launcher"
echo "    jone-help  -> all keybinds"
echo "    ~/Desktop/jone-OS-Manual.pdf -> full manual"
