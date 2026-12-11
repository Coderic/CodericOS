#!/usr/bin/env bash
# Compone la ISO live Workstation. El código de salida es el de livemedia-creator
# (o 1 si no hay ISO). Escribe COMPOSE_DIR/compose.status con ese código.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
COMPOSE_DIR="${COMPOSE_DIR:-/var/tmp/codericos-compose}"
KS_SRC="$ROOT/kickstart/workstation.ks"
RES="$COMPOSE_DIR/results"
TMP="$COMPOSE_DIR/tmp"
OUT_DIR="$ROOT/out"
STATUS_FILE="$COMPOSE_DIR/compose.status"
# Repo DNF visible desde el guest qemu (10.0.2.2 = host). Por defecto canal público;
# CODERIC_LOCAL_REPO apunta a un árbol pages/45/x86_64 con RPM ya construidos.
CODERIC_LOCAL_REPO="${CODERIC_LOCAL_REPO:-}"
CODERIC_HTTP_PORT="${CODERIC_HTTP_PORT:-8766}"
HTTP_PID=""
LMC_RC=1

write_status() {
  local rc="${1:-1}"
  mkdir -p "$COMPOSE_DIR"
  printf '%s\n' "$rc" > "$STATUS_FILE"
}

cleanup() {
  local ec=$?
  if [[ -n "$HTTP_PID" ]] && kill -0 "$HTTP_PID" 2>/dev/null; then
    kill "$HTTP_PID" 2>/dev/null || true
    wait "$HTTP_PID" 2>/dev/null || true
  fi
  if [[ ! -f "$STATUS_FILE" ]]; then
    write_status "$ec"
  fi
}
trap cleanup EXIT

umount_compose_trees() {
  local m loop
  while read -r m; do
    [[ -n "$m" ]] || continue
    sudo umount -l "$m" 2>/dev/null || true
  done < <(mount | awk -v p="$COMPOSE_DIR" 'index($3, p) == 1 { print $3 }' | sort -r)
  for m in /mnt/sysimage /mnt/sysroot; do
    if findmnt "$m" >/dev/null 2>&1; then
      sudo umount -R "$m" 2>/dev/null || sudo umount -l "$m" 2>/dev/null || true
    fi
  done
  while read -r loop; do
    [[ -n "$loop" ]] || continue
    sudo losetup -d "$loop" 2>/dev/null || true
  done < <(losetup -a 2>/dev/null | awk -v p="$COMPOSE_DIR" 'index($0, p) { split($1, a, ":"); print a[1] }')
}

mkdir -p "$OUT_DIR" "$COMPOSE_DIR"
write_status 1
umount_compose_trees
# livemedia-creator deja results/tmp con dueño root/nobody; limpia con sudo.
if [[ -e "$RES" ]] || [[ -e "$TMP" ]]; then
  if ! sudo rm -rf "$RES" "$TMP"; then
    echo "No se pudo limpiar $RES o $TMP (¿montaje residual?)." >&2
    mount | grep -E "codericos-compose|/mnt/sysimage|/mnt/sysroot" || true
    write_status 1
    exit 1
  fi
fi
mkdir -p "$TMP"
# Copia privada del netinst: evita umount EBUSY si otro livemedia (p. ej. ProdaricOS)
# abre el mismo fichero ISO en paralelo.
BOOT_ISO_SRC="${BOOT_ISO_SRC:-/var/tmp/fedora-45-netinst.iso}"
BOOT_ISO="${BOOT_ISO:-$COMPOSE_DIR/fedora-45-netinst.iso}"
if [[ ! -f "$BOOT_ISO_SRC" ]]; then
  echo "Falta ISO de arranque: $BOOT_ISO_SRC" >&2
  echo "Descargue Fedora Everything netinst 45 en esa ruta." >&2
  write_status 1
  exit 1
fi
if [[ "$BOOT_ISO" != "$BOOT_ISO_SRC" ]]; then
  if [[ ! -f "$BOOT_ISO" ]] || ! cmp -s "$BOOT_ISO_SRC" "$BOOT_ISO"; then
    echo "Copiando netinst a $BOOT_ISO (aislado de otros compose)..."
    cp -a "$BOOT_ISO_SRC" "$BOOT_ISO"
  fi
fi
KS="$KS_SRC"
if [[ -n "$CODERIC_LOCAL_REPO" ]]; then
  if [[ ! -d "$CODERIC_LOCAL_REPO" ]]; then
    echo "CODERIC_LOCAL_REPO no existe: $CODERIC_LOCAL_REPO" >&2
    write_status 1
    exit 1
  fi
  python3 -m http.server "$CODERIC_HTTP_PORT" --directory "$CODERIC_LOCAL_REPO" --bind 0.0.0.0 &
  HTTP_PID=$!
  KS="$TMP/workstation-local.ks"
  sed "s|https://oss.coderic.org/coderic-packages/45/\$basearch/|http://10.0.2.2:${CODERIC_HTTP_PORT}/|g" \
    "$KS_SRC" > "$KS"
  echo "Usando repo local coderic en http://10.0.2.2:${CODERIC_HTTP_PORT}/"
fi
ksvalidator "$KS"
# --keep-image: si el umount final falla tras un Anaconda OK, el disco no se borra.
set +e
sudo livemedia-creator \
  --make-iso \
  --iso="$BOOT_ISO" \
  --ks="$KS" \
  --iso-name=CodericOS-Workstation-45.iso \
  --project="CodericOS" \
  --releasever=45 \
  --ram=8192 \
  --vcpus=4 \
  --keep-image \
  --resultdir="$RES" \
  --tmp="$TMP" \
  --logfile="$COMPOSE_DIR/livemedia-creator.log"
LMC_RC=$?
set -e
umount_compose_trees
ISO="$(find "$RES" -name 'CodericOS-Workstation-45.iso' -o -name 'boot.iso' 2>/dev/null | head -1 || true)"
if [[ -n "$ISO" ]]; then
  OUT_ISO="$OUT_DIR/CodericOS-Workstation-45.iso"
  cp -a "$ISO" "$OUT_ISO"
  sha256sum "$OUT_ISO" | tee "$OUT_DIR/SHA256SUMS"
  echo "ISO: $OUT_ISO"
  write_status 0
  exit 0
fi
if [[ "$LMC_RC" -ne 0 ]]; then
  echo "livemedia-creator falló (exit $LMC_RC). Ver $COMPOSE_DIR/livemedia-creator.log" >&2
  write_status "$LMC_RC"
  exit "$LMC_RC"
fi
echo "No se generó ISO. Ver $COMPOSE_DIR/livemedia-creator.log" >&2
write_status 1
exit 1
