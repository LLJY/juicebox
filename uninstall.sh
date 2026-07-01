#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# juicebox uninstaller
set -euo pipefail

echo "Uninstalling juicebox..."

# Reset to full charge before removing
if [[ -f /sys/devices/platform/tuxedo_keyboard/charging_profile/charging_profile ]]; then
    echo "high_capacity" | sudo tee /sys/devices/platform/tuxedo_keyboard/charging_profile/charging_profile > /dev/null
fi

sudo rm -f /usr/local/bin/battery-profile
sudo rm -f /etc/udev/rules.d/99-battery-dock.rules
sudo rm -f /etc/systemd/system/battery-dock-update.service
sudo rm -f /etc/modules-load.d/tuxedo.conf
sudo rm -f /run/battery-profile-override

sudo udevadm control --reload-rules
sudo systemctl daemon-reload

echo "Done. Battery charging reset to high_capacity (100%)."
echo "You may also want to remove tuxedo-drivers-nocompatcheck-dkms."
