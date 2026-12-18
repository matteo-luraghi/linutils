#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Install lazygit
sudo dnf copr enable -y atim/lazygit
sudo dnf install -y lazygit

# Copy lazygit config
mkdir -p "$HOME/.config/lazygit"
cp "$REPO_ROOT/src/utils/lazygit.yml" "$HOME/.config/lazygit/config.yml"
