# juicebox

Personal battery-saving automation for my TUXEDO/Tongfang laptop.

`juicebox` switches the TUXEDO charging profile based on whether my laptop is docked:

- docked via my VIA Labs USB hub, or on AC with multiple displays: `stationary` (~80% preserve mode)
- mobile/undocked: `high_capacity` (100% mode)

This is intentionally small and opinionated. It is public because it may be useful as a reference, but the USB IDs, display-count heuristic, and TUXEDO sysfs path are tuned for my machine.

## Requirements

- Linux with systemd and udev
- `tuxedo_keyboard` from TUXEDO drivers exposing:

  ```text
  /sys/devices/platform/tuxedo_keyboard/charging_profile/charging_profile
  ```

- `lsusb` from `usbutils`
- Optional: `notify-send` from `libnotify` for desktop notifications

## Usage

Check state:

```bash
battery-profile status
```

Temporarily force a profile:

```bash
sudo battery-profile set high_capacity
sudo battery-profile set stationary
sudo battery-profile set balanced
```

Return to automatic dock detection:

```bash
sudo battery-profile auto
```

Apply automatic detection immediately:

```bash
sudo battery-profile auto-apply
```

## Manual install

```bash
./install.sh
```

Uninstall:

```bash
./uninstall.sh
```

## Arch package

Build locally:

```bash
makepkg -si
```

The package installs:

- `/usr/bin/battery-profile`
- `/etc/udev/rules.d/99-battery-dock.rules`
- `/usr/lib/systemd/system/battery-dock-update.service`
- `/usr/lib/modules-load.d/tuxedo.conf`

## Notes

The dock detection currently looks for this USB hub:

```text
2109:0822 VIA Labs USB 3.1 Hub
```

If you copy this, edit `DOCK_USB_VID` and `DOCK_USB_PID` in `battery-profile` for your dock.

## License

GPL-3.0-or-later. See [`LICENSE`](LICENSE).
