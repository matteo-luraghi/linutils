#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Install alacritty
sudo dnf install -y alacritty

# Setup alacritty and Roboto Mono font
mkdir -p "$HOME/.config/alacritty" "$HOME/.local/share/fonts"
cp "$REPO_ROOT/src/utils/alacritty.toml" "$HOME/.config/alacritty/"
cp -r "$REPO_ROOT/src/utils/fonts/RobotoMono" "$HOME/.local/share/fonts/"
fc-cache -f
