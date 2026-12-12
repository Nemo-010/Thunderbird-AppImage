#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm libcanberra

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano ffmpeg-mini

echo "Downloading Thunderbird..."
echo "---------------------------------------------------------------"
THUNDERBIRD_URL="https://download.mozilla.org/?product=thunderbird-latest-ssl&os=linux64&lang=en-US"
TARBALL_LINK=$(curl -sI "$THUNDERBIRD_URL" |
	awk '/^[Ll]ocation:/ {sub(/\r$/, "", $2); print $2; exit}')

wget --retry-connrefused --tries=30 "$TARBALL_LINK" -O ./"${TARBALL_LINK##*/}"

mkdir -p ./AppDir/bin
tar -xf ./"${TARBALL_LINK##*/}"
mv -v ./thunderbird/* ./AppDir/bin

install -m644 ./AppDir/bin/chrome/icons/default/default256.png ./AppDir/thunderbird.png
install -Dm644 ./vendor.js ./AppDir/bin/defaults/preferences/vendor.js

echo "$TARBALL_LINK" | grep -oP 'releases/\K[^/]+(?=/linux)' > ~/version
