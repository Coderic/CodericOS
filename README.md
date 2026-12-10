# CodericOS

Distribución de Linux basada en Fedora, diseñada para desarrolladores.

Su vida es Coderic Development. El diseño conceptual está en [diagramas/coderic-os/](https://github.com/Coderic/Coderic/tree/main/diagramas/coderic-os).

No es ProdaricOS. No es el framework `prodaric-framework`. Las ediciones de empresa (Hub, Workstation, Kiosk, Server, Cloud) viven en [prodaric/ProdaricOS](https://github.com/prodaric/ProdaricOS).

## Workstation (Hello World)

Primera imagen: estación de desarrollo con GNOME (base Fedora Workstation 45), `git` y `podman`. La identidad Hello World (`NAME=CodericOS`, `ID=codericos`) se escribe en el kickstart `%post`. Los RPM `coderic-release`, `coderic-repos` y `coderic-logos` están en `rpm/` para el remix formal.

El paquete `coderic-logos` lleva wallpaper, logos de GDM/login y tema GRUB. Los archivos bajo `rpm/SOURCES/coderic-logos/mock/` son **mock** (placeholders de diseño); las rutas de instalación (`/usr/share/backgrounds/codericos/`, `/usr/share/codericos/pixmaps/`, `/usr/share/grub/themes/codericos/`) son estables y no se sustituye `fedora-logos`.

```bash
./scripts/build-rpms.sh
./scripts/build-repo.sh
./scripts/compose-workstation.sh
./scripts/verify-iso.sh out/CodericOS-Workstation-45-HelloWorld.iso
```

La ISO queda en `out/` (ignorada por git) y en `/var/tmp/codericos-compose/`.

## Repositorio DNF

Canal público de paquetes propios:

`https://oss.coderic.org/CodericOS/45/$basearch/`

Tras `./scripts/build-rpms.sh` y `./scripts/build-repo.sh`, el árbol listo para GitHub Pages queda en `$COMPOSE_DIR/pages` (`index.html`, `45/x86_64/`, `.nojekyll`, `coderic.repo`). El workflow `.github/workflows/publish-dnf-repo.yml` publica esa salida en la rama `gh-pages`. La raíz `https://oss.coderic.org/CodericOS/` sirve el índice; el canal DNF sigue en `https://oss.coderic.org/CodericOS/45/$basearch/`.

## Estado

Hello World Workstation en composición. Repo DNF en GitHub Pages bajo oss.coderic.org/CodericOS/.
