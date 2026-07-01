# Maintainer: Lucas <>
pkgname=juicebox
pkgver=0.1.0
pkgrel=1
pkgdesc='Personal dock-aware battery charging profile automation for a TUXEDO laptop'
arch=('any')
url='https://github.com/LLJY/juicebox'
license=('GPL-3.0-or-later')
depends=('bash' 'systemd' 'usbutils')
optdepends=(
  'tuxedo-drivers: exposes the tuxedo_keyboard charging_profile sysfs interface'
  'libnotify: desktop notifications via notify-send'
  'tuxedo-control-center: GUI for TUXEDO laptop controls'
)
backup=('etc/udev/rules.d/99-battery-dock.rules')
install=juicebox.install
source=(
  'battery-profile'
  '99-battery-dock.rules'
  'battery-dock-update.service'
  'tuxedo.conf'
)
sha256sums=('3b5f856bf02f14dd74fb12603210d305fe440b1057e8f5a6ab7c368f30d6e95c'
            'bf6f716d7815133754a982ee9d9811599eb71a0d4032fae72a5353daa2d72cde'
            '9213e024a2cee704c950a9a453bde49e2561dc657bbb0ef9905ecf2302ed7e7d'
            'd22aadf76a400f38ddee7ce2fd7f8b14694bf1d402bfbb99e65133d122ccb0f8')

package() {
  install -Dm755 battery-profile "${pkgdir}/usr/bin/battery-profile"
  install -Dm644 99-battery-dock.rules "${pkgdir}/etc/udev/rules.d/99-battery-dock.rules"
  install -Dm644 tuxedo.conf "${pkgdir}/usr/lib/modules-load.d/tuxedo.conf"

  sed 's#/usr/local/bin/battery-profile#/usr/bin/battery-profile#g' \
    battery-dock-update.service > battery-dock-update.service.pkg
  install -Dm644 battery-dock-update.service.pkg \
    "${pkgdir}/usr/lib/systemd/system/battery-dock-update.service"
}
