#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Use parallel downloads in dnf
FILE="/etc/dnf/dnf.conf"
LINE="max_parallel_downloads=10"

if ! grep -q "^$LINE" "$FILE"; then
    echo "$LINE" | sudo tee -a "$FILE" > /dev/null
    echo "Line added: $LINE"
else
    echo "Line already exists: $LINE"
fi

# Update system
sudo dnf update -y

# Set nvim as git editor
git config --global core.editor "nvim"

# Copy default wallpaper
mkdir -p "$HOME/Pictures"
cp "$REPO_ROOT/src/utils/wallpaper.jpg" "$HOME/Pictures/"

# Apply GNOME preferences when GNOME schemas/session are available
if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.gnome.desktop.wm.preferences button-layout 'appmenu:minimize,maximize,close' || true
    gsettings set org.gnome.desktop.background picture-uri-dark "file://$HOME/Pictures/wallpaper.jpg" || true
    gsettings set org.gnome.desktop.background picture-uri "file://$HOME/Pictures/wallpaper.jpg" || true
    gsettings set org.gnome.shell.app-switcher current-workspace-only false || true
    gsettings set org.gnome.desktop.wm.keybindings switch-windows "['<Alt>Tab']" || true
    gsettings set org.gnome.shell favorite-apps "['org.gnome.Nautilus.desktop', 'firefox.desktop', 'kitty.desktop']" || true
    gsettings set org.gnome.desktop.interface show-battery-percentage true || true
fi
