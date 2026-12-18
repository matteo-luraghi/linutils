#!/bin/bash

HYPR_DIR="$HOME/.config/hypr"

pkill -x waybar || true
sleep 0.5
waybar -c "$HYPR_DIR/waybar/config" -s "$HYPR_DIR/waybar/style.css" &
