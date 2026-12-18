#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

sudo dnf install -y git-core zsh curl python3-pip golang-github-alecthomas-chroma

# Install custom shell helper if pip allows user-site installs
pip3 install --user powerline-status || true

# Install patched fonts
mkdir -p "$HOME/.fonts"
cp -a "$REPO_ROOT/src/utils/fonts/." "$HOME/.fonts/"
fc-cache -f "$HOME/.fonts"

# Install Oh My Zsh non-interactively
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c \
        "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install plug-ins
ZSH_CUSTOM_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
mkdir -p "$ZSH_CUSTOM_DIR/plugins"
if [ ! -d "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting"
fi
if [ ! -d "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions"
fi

# Color Theme (when GNOME Terminal / dconf session is available)
if command -v dconf >/dev/null 2>&1; then
    dconf load /org/gnome/terminal/legacy/profiles:/:b1dcc9dd-5262-4d8d-a863-c897e6d979b9/ < "$REPO_ROOT/src/utils/color_theme.dconf" || true
fi

# Copy theme and zshrc
mkdir -p "$HOME/.oh-my-zsh/themes"
cp "$REPO_ROOT/src/utils/matteleo.zsh-theme" "$HOME/.oh-my-zsh/themes/"
cp "$REPO_ROOT/src/utils/.zshrc" "$HOME/.zshrc"

# Change shell for the current user
sudo chsh -s "$(command -v zsh)" "$USER"
