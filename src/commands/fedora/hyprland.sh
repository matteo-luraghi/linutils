#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Enable active Hyprland COPR repository
sudo dnf copr enable -y sdegler/hyprland

# Install Hyprland core ecosystem
sudo dnf install -y \
  hyprland \
  aquamarine \
  hyprlock \
  hyprpaper \
  hyprpicker \
  xdg-desktop-portal-hyprland \
  hyprland-guiutils \
  swww

# Install desktop UI, media, screenshot, clipboard, and hardware control tools
sudo dnf install -y \
  alacritty \
  waybar \
  rofi \
  dunst \
  wlogout \
  cliphist \
  wl-clipboard \
  pamixer \
  brightnessctl \
  ddcutil \
  grim \
  slurp \
  swappy \
  rofimoji \
  wtype \
  pavucontrol \
  blueman \
  bluez \
  mate-polkit \
  jq \
  libnotify \
  nautilus \
  gnome-control-center \
  qt6ct \
  qt5-qtwayland \
  qt6-qtwayland

# Install fonts used by Waybar / UI components
sudo dnf install -y \
  fira-code-fonts \
  fontawesome-7-free-fonts \
  fontawesome-7-brands-fonts \
  fontawesome4-fonts

# Install Roboto Mono for Powerline (used by bundled alacritty.toml)
mkdir -p "$HOME/.local/share/fonts"
cp -r "$REPO_ROOT/src/utils/fonts/RobotoMono" "$HOME/.local/share/fonts/"
fc-cache -f

# Back up existing ~/.config/hypr if present, then deploy self-contained config
if [ -e "$HOME/.config/hypr" ] || [ -L "$HOME/.config/hypr" ]; then
  mv "$HOME/.config/hypr" "$HOME/.config/hypr.bak.$(date +%Y%m%d%H%M%S)"
fi
mkdir -p "$HOME/.config/hypr"
cp -a "$REPO_ROOT/src/utils/hyprland/." "$HOME/.config/hypr/"
chmod +x "$HOME/.config/hypr/scripts/"*.sh "$HOME/.config/hypr/waybar/tailscale.sh"

# Ensure ~/code.sh exists for workspaces.sh (SUPER + SHIFT + Return)
if [ ! -f "$HOME/code.sh" ]; then
  cp "$REPO_ROOT/src/utils/code.sh" "$HOME/code.sh"
  chmod +x "$HOME/code.sh"
fi
