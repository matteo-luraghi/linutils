#!/bin/bash

ALACRITTY_CFG="$HOME/.config/hypr/alacritty/alacritty.toml"

# Workspace 1: Browser
hyprctl dispatch exec "[workspace 1 silent] flatpak run app.zen_browser.zen"
# Workspace 2: Sessionized terminal with nvim, lazygit
hyprctl dispatch exec "[workspace 2 silent] alacritty --config-file $ALACRITTY_CFG -e ./code.sh"

notify-send "Ready to code"
