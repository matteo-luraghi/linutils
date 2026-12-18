#!/bin/bash

# Prefer user's ~/Pictures/wallpapers/wallpaper.jpg, fall back to bundled wallpaper
TARGET="$HOME/Pictures/wallpapers/wallpaper.jpg"
if [ ! -f "$TARGET" ]; then
    TARGET="$HOME/.config/hypr/wallpapers/wallpaper.jpg"
fi

# Start swww-daemon if not running
if ! pgrep -x "swww-daemon" > /dev/null; then
    swww-daemon &
    sleep 1
fi

if [ ! -f "$TARGET" ]; then
    notify-send "Wallpaper Script" "Could not find $TARGET"
    exit 1
fi

swww img "$TARGET" --transition-type wipe --transition-angle 30 --transition-step 90 --transition-duration 0.6
