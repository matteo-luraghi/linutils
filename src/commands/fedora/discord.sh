#!/bin/bash
set -euo pipefail

# Allow non-free RPM fusion repo
sudo dnf install -y "https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"

# Install discord
sudo dnf install -y discord
