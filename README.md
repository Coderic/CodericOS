# CodericOS

**Metaproyecto de distro** basado en Fedora, diseñado para desarrolladores: kickstart, compose, verify y documentación de la imagen. No aloja SPECS/SOURCES ni el canal DNF.

Su vida es Coderic Development. El diseño conceptual está en [diagramas/coderic-os/](https://github.com/Coderic/Coderic/tree/main/diagramas/coderic-os).

No es ProdaricOS. No es el framework `prodaric-framework`. Las ediciones de empresa (Hub, Workstation, Kiosk, Server, Cloud) viven en [prodaric/ProdaricOS](https://github.com/prodaric/ProdaricOS).

## Workstation

Estación de desarrollo con GNOME (base Fedora Workstation 45), `git` y `podman`. El remix instala desde el canal DNF `coderic-release`, `coderic-repos` y `coderic-logos`.

| Qué | Valor |
| --- | --- |
| Producto | Coderic OS Workstation |
| Archivo ISO | `CodericOS-Workstation-45.iso` (nombre de archivo del pipeline; el producto visible es Coderic OS) |
| Identidad del sistema (`os-release` / RPM) | `NAME="Coderic OS"`, `ID=coderic`, hostname `coderic`; Vendor RPM: Coderic Corporation |
| Namespace de descarga (R2) | `coderic` → `download.coderic.org/coderic/45/Workstation/latest/…` |

`ID=coderic` es la identidad del SO y el namespace de la casa.

Los SPECS y el canal viven en [Coderic/coderic-packages](https://github.com/Coderic/coderic-packages), no en este repositorio.

### Compose y verificación (dev)

Requisitos: Fedora 45 netinst en `/var/tmp/fedora-45-netinst.iso`, `livemedia-creator`, red y sudo. La ISO se genera en local; **no se publica**.

```bash
CODERIC_LOCAL_REPO=/var/tmp/coderic-packages-compose/pages/45/x86_64 \
  ./scripts/compose-workstation.sh
./scripts/verify-iso.sh out/CodericOS-Workstation-45.iso
CODERIC_LOCAL_REPO=/var/tmp/coderic-packages-compose/pages/45/x86_64 \
  ./scripts/install-qemu.sh
```

- Compose: ISO `out/CodericOS-Workstation-45.iso` (ignorada por git) y trabajo en `/var/tmp/coderic-compose/`. `CODERIC_LOCAL_REPO` sirve RPM locales al guest qemu cuando el canal público aún no los tiene.
- `verify-iso.sh`: os-release, `coderic.repo`, logos (GDM/Plymouth), ausencia de `fedora-logos` y RPM en el squashfs.
- `install-qemu.sh`: Anaconda con netinst + `kickstart/install-disk.ks` → `out/CodericOS-dev.qcow2` (Anaconda no toma kickstart desde ISO live).

Para ver el watermark Coderic en GDM y el splash Plymouth hay que reconstruir `coderic-logos` en el canal local (`coderic-packages`: `./scripts/build-rpms.sh && ./scripts/build-repo.sh`) y **recomponer la ISO** con ese repo. El título `CodericOS-Workstation-45` solo no basta: hace falta la ISO nueva.

## Repositorio DNF

Canal público de paquetes propios (repo separado):

`https://oss.coderic.org/coderic-packages/45/$basearch/`

Índice: [https://oss.coderic.org/coderic-packages/](https://oss.coderic.org/coderic-packages/)

Fuentes y CI del canal: [Coderic/coderic-packages](https://github.com/Coderic/coderic-packages).

## Estado

Remix Workstation con canal DNF integrado en el kickstart. Compose, verify e install-qemu en modo dev (ISO local, sin publicación).
