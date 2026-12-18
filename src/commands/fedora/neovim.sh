#!/bin/bash
set -euo pipefail

# Install neovim and git
sudo dnf install -y neovim git

# Setup neovim config if not already configured
if [ ! -d "$HOME/.config/nvim/.git" ]; then
    if [ -e "$HOME/.config/nvim" ] && [ -n "$(ls -A "$HOME/.config/nvim" 2>/dev/null)" ]; then
        mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak.$(date +%Y%m%d%H%M%S)"
    fi
    mkdir -p "$HOME/.config/nvim"
    git clone --depth 1 https://github.com/AstroNvim/template "$HOME/.config/nvim"
fi
