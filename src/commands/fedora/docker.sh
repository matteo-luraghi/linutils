#!/bin/bash
set -euo pipefail

# Set up the repository (dnf5 syntax)
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager addrepo --overwrite --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo

# Install Docker
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Download and install docker-desktop
curl -fsSL -o /tmp/docker-desktop.rpm "https://desktop.docker.com/linux/main/amd64/docker-desktop-x86_64.rpm?utm_source=docker&utm_medium=webreferral&utm_campaign=docs-driven-download-linux-amd64"
sudo dnf install -y /tmp/docker-desktop.rpm
rm -f /tmp/docker-desktop.rpm
