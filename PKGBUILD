# Maintainer: The3ePe1r
pkgname=crimson-sddm
pkgver=1.0.0
pkgrel=1
pkgdesc="Animated dark SDDM login theme"
arch=('any')
url="https://github.com/The3ePe1r/Crimson-SDDM"
license=('MIT')
depends=('sddm' 'qt5-declarative' 'qt5-multimedia')
source=("$url/archive/e5eaf660d8bb6c27bba1a95eb833c4a38159b5d1.tar.gz")
sha256sums=('0fb65ddfa2f575c5c6531dcc2d1568679430d0a16b8b1058cdee8ab9a49fcf3f')

package() {
  cd "$srcdir/Crimson-SDDM-e5eaf660d8bb6c27bba1a95eb833c4a38159b5d1"

  install -dm755 "$pkgdir/usr/share/sddm/themes/Crimson"
  cp -r Assets Main.qml metadata.desktop theme.conf \
    "$pkgdir/usr/share/sddm/themes/Crimson/"

  install -Dm644 LICENSE \
    "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
