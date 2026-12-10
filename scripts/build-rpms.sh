#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOP="$ROOT/rpm"
OUT="${COMPOSE_DIR:-/var/tmp/codericos-compose}/rpms"
LOGOS_SRC="$ROOT/rpm/SOURCES/coderic-logos"
mkdir -p "$TOP"/{BUILD,BUILDROOT,RPMS,SRPMS,SOURCES} "$OUT"
rm -rf "$OUT"/* "$TOP/RPMS"/*
cp -a "$ROOT/rpm/SOURCES/coderic-release/os-release" "$TOP/SOURCES/os-release"
cp -a "$ROOT/rpm/SOURCES/coderic-repos/coderic.repo" "$TOP/SOURCES/coderic.repo"
cp -a "$LOGOS_SRC/mock/wallpaper.svg" "$TOP/SOURCES/wallpaper.svg"
cp -a "$LOGOS_SRC/mock/wallpaper.png" "$TOP/SOURCES/wallpaper.png"
cp -a "$LOGOS_SRC/mock/logo-gdm.svg" "$TOP/SOURCES/logo-gdm.svg"
cp -a "$LOGOS_SRC/mock/logo-gdm.png" "$TOP/SOURCES/logo-gdm.png"
cp -a "$LOGOS_SRC/mock/logo-login.svg" "$TOP/SOURCES/logo-login.svg"
cp -a "$LOGOS_SRC/mock/logo-login.png" "$TOP/SOURCES/logo-login.png"
cp -a "$LOGOS_SRC/mock/logo-grub.png" "$TOP/SOURCES/logo-grub.png"
cp -a "$LOGOS_SRC/gnome-background-properties/codericos.xml" "$TOP/SOURCES/codericos.xml"
cp -a "$LOGOS_SRC/grub-theme/theme.txt" "$TOP/SOURCES/theme.txt"
cp -a "$LOGOS_SRC/zz60-codericos-background.gschema.override" \
  "$TOP/SOURCES/zz60-codericos-background.gschema.override"
rpmbuild -ba \
  --define "_topdir $TOP" \
  "$TOP/SPECS/coderic-release.spec"
rpmbuild -ba \
  --define "_topdir $TOP" \
  "$TOP/SPECS/coderic-repos.spec"
rpmbuild -ba \
  --define "_topdir $TOP" \
  "$TOP/SPECS/coderic-logos.spec"
find "$TOP/RPMS" -name '*.rpm' -exec cp -a {} "$OUT/" \;
echo "RPMs en $OUT"
ls -la "$OUT"
