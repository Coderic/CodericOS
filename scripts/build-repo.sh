#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
COMPOSE_DIR="${COMPOSE_DIR:-/var/tmp/codericos-compose}"
RPM_DIR="$COMPOSE_DIR/rpms"
REPO_DIR="$COMPOSE_DIR/repo"
PAGES_DIR="${PAGES_DIR:-$COMPOSE_DIR/pages}"
FEDORA_RELEASE="${FEDORA_RELEASE:-45}"
BASEARCH="${BASEARCH:-x86_64}"
REPO_FILE="$ROOT/rpm/SOURCES/coderic-repos/coderic.repo"
mkdir -p "$REPO_DIR"
shopt -s nullglob
rpms=("$RPM_DIR"/*.rpm)
if ((${#rpms[@]} == 0)); then
  echo "No hay RPM en $RPM_DIR. Ejecute scripts/build-rpms.sh primero." >&2
  exit 1
fi
rm -rf "$REPO_DIR"/*
cp -a "${rpms[@]}" "$REPO_DIR/"
createrepo_c "$REPO_DIR"
echo "Repo en $REPO_DIR"
ls -la "$REPO_DIR"
ARCH_DIR="$PAGES_DIR/$FEDORA_RELEASE/$BASEARCH"
rm -rf "$PAGES_DIR"
mkdir -p "$ARCH_DIR"
cp -a "${rpms[@]}" "$ARCH_DIR/"
createrepo_c "$ARCH_DIR"
touch "$PAGES_DIR/.nojekyll"
cp -a "$REPO_FILE" "$PAGES_DIR/coderic.repo"
cat > "$PAGES_DIR/index.html" <<EOF
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>CodericOS — repositorio DNF</title>
</head>
<body>
<h1>CodericOS</h1>
<p>Repositorio DNF de paquetes propios sobre Fedora ${FEDORA_RELEASE}.</p>
<ul>
<li><a href="coderic.repo">coderic.repo</a> — definición del repositorio</li>
<li><a href="${FEDORA_RELEASE}/${BASEARCH}/">${FEDORA_RELEASE}/${BASEARCH}/</a> — paquetes y metadatos</li>
</ul>
<p>baseurl: <code>https://oss.coderic.org/CodericOS/${FEDORA_RELEASE}/\$basearch/</code></p>
</body>
</html>
EOF
{
  echo '<!DOCTYPE html>'
  echo '<html lang="es">'
  echo '<head>'
  echo '<meta charset="utf-8">'
  echo '<meta name="viewport" content="width=device-width, initial-scale=1">'
  echo "<title>CodericOS ${FEDORA_RELEASE}/${BASEARCH}</title>"
  echo '</head>'
  echo '<body>'
  echo "<h1>CodericOS ${FEDORA_RELEASE}/${BASEARCH}</h1>"
  echo '<ul>'
  echo '<li><a href="repodata/repomd.xml">repodata/repomd.xml</a></li>'
  for rpm in "$ARCH_DIR"/*.rpm; do
    name="$(basename "$rpm")"
    echo "<li><a href=\"${name}\">${name}</a></li>"
  done
  echo '</ul>'
  echo '<p><a href="../../">Volver al índice</a></p>'
  echo '</body>'
  echo '</html>'
} > "$ARCH_DIR/index.html"
echo "Pages tree en $PAGES_DIR"
find "$PAGES_DIR" -maxdepth 3 -type f | sort
