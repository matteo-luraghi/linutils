#!/bin/bash
set -euo pipefail

# Tool to change context easily
sudo dnf copr enable -y audron/kubectx
sudo dnf install -y kubectx kubectl

# Desktop app to manage clusters
flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user -y flathub io.kinvolk.Headlamp
