#!/bin/bash

# Prefer ~/Pictures/wallpapers if it contains images, otherwise use bundled wallpapers
DIR="$HOME/Pictures/wallpapers"
if [ ! -d "$DIR" ] || [ -z "$(find "$DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) ! -name 'wallpaper.jpg' 2>/dev/null)" ]; then
    DIR="$HOME/.config/hypr/wallpapers"
fi

# Start swww-daemon if not running
if ! pgrep -x "swww-daemon" > /dev/null; then
    swww-daemon &
    sleep 1
fi

RANDOM_PIC=$(find "$DIR" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) ! -name "wallpaper.jpg" -print0 | shuf -z -n 1 | tr -d '\0')

if [ -z "$RANDOM_PIC" ]; then
    notify-send "Wallpaper Script" "No valid images found in $DIR"
    exit 1
fi

swww img "$RANDOM_PIC" --transition-type wipe --transition-angle 30 --transition-step 90 --transition-duration 0.6
