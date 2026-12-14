# Build RoseGhost for Ubuntu

The build targets Ubuntu 26.04 LTS amd64, with Zig 0.15.2. It uses the [Ubuntu source package for Ghostty 1.3.0~us1-0ubuntu1.2](https://launchpad.net/ubuntu/+source/ghostty/1.3.0~us1-0ubuntu1.2). Use the build dependencies listed in its `.dsc` manifest, plus FFmpeg with SVG decoding.

## Verify and extract the upstream source

Download the `.dsc` and its three source archives into one directory. Set `repo` to the absolute path of the RoseGhost repository or the shared package folder. Run these commands from the downloaded source directory.

```sh
sha256sum -c "$repo/source-tweaks/ubuntu-source-sha256.txt" &&
  dpkg-source -x 'ghostty_1.3.0~us1-0ubuntu1.2.dsc' roseghost-source
```

## Build the executable and package

Run these commands after extracting the source.

```sh
cd roseghost-source
patch -p1 -i "$repo/source-tweaks/roseghost.patch"

for size in 16 32 64 128 256 512 1024; do
  ffmpeg -v error -y -width "$size" -height "$size" \
    -i "$repo/source-tweaks/roseghost.svg" -frames:v 1 "images/gnome/$size.png"
done

DESTDIR="$PWD/stage" zig0.15 build \
  -Dcpu=baseline -Doptimize=ReleaseFast -Dpie=true -Demit-docs \
  -Dversion-string=1.3.0-dev+roseghost2 -fsys=freetype -fsys=harfbuzz \
  -fsys=fontconfig -fsys=libpng -fsys=zlib --prefix /usr

bash "$repo/source-tweaks/package-ubuntu.sh" "$PWD" "$PWD/stage" \
  "$repo/preset" "$PWD/dist"
```

The package and its checksum are written to `dist/`. The package installs `/usr/bin/roseghost` and uses the desktop and D-Bus ID `local.roseghost.RoseGhost`. Its private copy of the existing `xterm-ghostty` terminal definition preserves compatibility with programs that use that terminal type.

The upstream MIT license and Ubuntu’s third-party notices are included in `/usr/share/doc/roseghost/`.
