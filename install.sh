#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# juicebox installer
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing juicebox..."

# Script
sudo install -m 755 "$SCRIPT_DIR/battery-profile" /usr/local/bin/battery-profile

# udev rule
sudo install -m 644 "$SCRIPT_DIR/99-battery-dock.rules" /etc/udev/rules.d/99-battery-dock.rules

# systemd service
sudo install -m 644 "$SCRIPT_DIR/battery-dock-update.service" /etc/systemd/system/battery-dock-update.service

# Module autoload
echo "tuxedo_keyboard" | sudo tee /etc/modules-load.d/tuxedo.conf > /dev/null

# Reload
sudo udevadm control --reload-rules
sudo systemctl daemon-reload

# Load module if not already
sudo modprobe tuxedo_keyboard 2>/dev/null || true

# Apply now
sudo battery-profile auto-apply

echo "Done. Run 'battery-profile status' to verify."
