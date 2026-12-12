#!/bin/sh

set -eu

ARCH=$(uname -m)
export ARCH
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=./AppDir/bin/chrome/icons/default/default256.png
export DESKTOP=./org.mozilla.Thunderbird.desktop
export DEPLOY_OPENGL=1

# Deploy dependencies
# LD_LIBRARY_PATH is only for ldd here, the Gecko libraries have no RPATH
# and are loaded from the application directory at runtime
LD_LIBRARY_PATH=$PWD/AppDir/bin quick-sharun \
  ./AppDir/bin/* \
  /usr/lib/libavcodec.so* \
  /usr/lib/libcanberra.so*

# Additional changes can be done in between here

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
# --test cannot pass in the CI container, Thunderbird refuses to start
# when it runs as root and $HOME belongs to another uid:
# "Running Thunderbird as root in a regular user's session is not supported"
quick-sharun --simple-test ./dist/*.AppImage
