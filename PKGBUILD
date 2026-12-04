# Maintainer: AsgerJon
pkgname=opus-skate
pkgver=1.0.0
pkgrel=1
pkgdesc="Concrete Jungle: single-file 3D NYC street skateboarding game (SDL2 + OpenGL 3.3)"
arch=('x86_64')
url="https://github.com/AsgerJon/OpusSkate"
license=('MIT')
depends=('sdl2' 'libglvnd')
makedepends=('cmake' 'git')
source=("git+${url}.git#branch=main")
sha256sums=('SKIP')

build() {
    cmake -S "$srcdir/$pkgname" -B "$srcdir/$pkgname/build" \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/usr
    cmake --build "$srcdir/$pkgname/build" --parallel
}

package() {
    DESTDIR="$pkgdir" cmake --install "$srcdir/$pkgname/build"
}
