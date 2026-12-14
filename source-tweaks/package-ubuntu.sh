#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 4 ]]; then
  printf 'Usage: %s <patched-source> <stage> <preset-dir> <output-dir>\n' "$0" >&2
  exit 2
fi

source_dir=$(realpath -e -- "$1")
stage_dir=$(realpath -e -- "$2")
preset_dir=$(realpath -e -- "$3")
mkdir -p -- "$4"
output_dir=$(realpath -e -- "$4")
if [[ $(dpkg --print-architecture) != amd64 ]]; then
  printf 'This package recipe targets Ubuntu amd64.\n' >&2
  exit 2
fi

package_version='1.3.0~us1-0ubuntu1.2+roseghost2'
filename="roseghost_${package_version}_amd64.deb"
package_dir=$(mktemp -d)
trap 'rm -rf -- "$package_dir"' EXIT
data="$package_dir/data"
package_docs="$data/usr/share/doc/roseghost"

install -d -- "$data/DEBIAN" "$data/usr/bin" "$data/usr/share" "$package_docs/preset"
install -m 0755 -- "$stage_dir/usr/bin/roseghost" "$data/usr/bin/roseghost"
cp -RP --preserve=links -- "$stage_dir/usr/share/." "$data/usr/share/"
rm -f -- "$data/usr/share/pkgconfig/libghostty-vt.pc"
mv -- "$data/usr/share/terminfo" "$data/usr/share/roseghost/terminfo"
if [[ -d "$stage_dir/usr/lib/systemd" ]]; then
  install -d -- "$data/usr/lib"
  cp -RP --preserve=links -- "$stage_dir/usr/lib/systemd" "$data/usr/lib/"
fi

if chrpath -l "$data/usr/bin/roseghost" >/dev/null 2>&1; then
  chrpath -d "$data/usr/bin/roseghost"
fi
strip --strip-unneeded "$data/usr/bin/roseghost"
install -m 0644 -- "$source_dir/debian/copyright" "$package_docs/copyright"
install -m 0644 -- "$source_dir/LICENSE" "$package_docs/LICENSE"
install -m 0644 -- "$preset_dir/config.roseghost" "$preset_dir/active-tab.css" "$package_docs/preset/"
gzip -n -- "$data/usr/share/man/man1/roseghost.1" "$data/usr/share/man/man5/roseghost.5"

dependencies=$(
  cd "$source_dir"
  dpkg-shlibdeps -O -e"$data/usr/bin/roseghost"
)
dependencies=${dependencies#shlibs:Depends=}
test -n "$dependencies"
installed_size=$(du -sk "$data/usr" | cut -f1)
cat > "$data/DEBIAN/control" <<EOF
Package: roseghost
Version: $package_version
Architecture: amd64
Maintainer: RoseGhost contributors <roseghost@localhost>
Installed-Size: $installed_size
Depends: $dependencies
Section: utils
Priority: optional
Description: RoseGhost terminal emulator
 RoseGhost is an independent Ubuntu terminal based on Ghostty. It includes
 an original pink-outlined ghost icon and an optional appearance and
 keyboard preset.
EOF

(
  cd "$data"
  find usr -type f -print0 | LC_ALL=C sort -z | xargs -0 md5sum > DEBIAN/md5sums
)
chmod -R go-w "$data"
dpkg-deb --threads-max=4 --root-owner-group --build "$data" "$package_dir/$filename"
install -m 0644 -- "$package_dir/$filename" "$output_dir/$filename"
(
  cd "$output_dir"
  sha256sum "$filename" > SHA256SUMS
)
