#!/bin/sh

set -eu

ARCH=$(uname -m)
export ARCH
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export DESKTOP=https://gitlab.archlinux.org/archlinux/packaging/packages/thunderbird/-/raw/main/org.mozilla.Thunderbird.desktop
export DEPLOY_OPENGL=1

# Deploy dependencies
LD_LIBRARY_PATH=$PWD/AppDir/bin quick-sharun \
  ./AppDir/bin/* \
  /usr/lib/libavcodec.so* \
  /usr/lib/libcanberra.so*

# Additional changes can be done in between here

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
# the CI container $HOME belongs to another uid, which Thunderbird refuses
# to run as root with, so give the test a home of its own
HOME=$(mktemp -d) quick-sharun --test ./dist/*.AppImage
