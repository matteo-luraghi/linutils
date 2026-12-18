#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Install tmux and git
sudo dnf install -y tmux git

# Install tmux plugin manager if missing
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    mkdir -p "$HOME/.tmux/plugins"
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# Copy config file
mkdir -p "$HOME/.config/tmux"
cp "$REPO_ROOT/src/utils/tmux.conf" "$HOME/.config/tmux/tmux.conf"

# Copy script to launch tmux sessions for coding
cp "$REPO_ROOT/src/utils/code.sh" "$HOME/code.sh"
chmod +x "$HOME/code.sh"
