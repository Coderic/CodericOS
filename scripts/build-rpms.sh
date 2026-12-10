#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOP="$ROOT/rpm"
OUT="${COMPOSE_DIR:-/var/tmp/codericos-compose}/rpms"
mkdir -p "$TOP"/{BUILD,BUILDROOT,RPMS,SRPMS,SOURCES} "$OUT"
rm -rf "$OUT"/* "$TOP/RPMS"/*
cp -a "$ROOT/rpm/SOURCES/coderic-release/os-release" "$TOP/SOURCES/os-release"
cp -a "$ROOT/rpm/SOURCES/coderic-repos/coderic.repo" "$TOP/SOURCES/coderic.repo"
rpmbuild -ba \
  --define "_topdir $TOP" \
  "$TOP/SPECS/coderic-release.spec"
rpmbuild -ba \
  --define "_topdir $TOP" \
  "$TOP/SPECS/coderic-repos.spec"
find "$TOP/RPMS" -name '*.rpm' -exec cp -a {} "$OUT/" \;
echo "RPMs en $OUT"
ls -la "$OUT"
