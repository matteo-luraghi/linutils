#!/bin/bash
set -euo pipefail

# Download and install webeep-sync
curl -fsSL -o /tmp/webeep.rpm "https://github.com/toto04/webeep-sync/releases/latest/download/webeep-sync-redhat.rpm"
sudo dnf install -y /tmp/webeep.rpm
rm -f /tmp/webeep.rpm
