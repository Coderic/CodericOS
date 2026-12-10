# CodericOS

**Metaproyecto de distro** basado en Fedora, diseñado para desarrolladores: kickstart, compose, verify y documentación de la imagen. No aloja SPECS/SOURCES ni el canal DNF.

Su vida es Coderic Development. El diseño conceptual está en [diagramas/coderic-os/](https://github.com/Coderic/Coderic/tree/main/diagramas/coderic-os).

No es ProdaricOS. No es el framework `prodaric-framework`. Las ediciones de empresa (Hub, Workstation, Kiosk, Server, Cloud) viven en [prodaric/ProdaricOS](https://github.com/prodaric/ProdaricOS).

## Workstation (Hello World)

Primera imagen: estación de desarrollo con GNOME (base Fedora Workstation 45), `git` y `podman`. La identidad Hello World (`NAME=CodericOS`, `ID=codericos`) se escribe en el kickstart `%post`.

Los RPM de marca propios (`coderic-release`, `coderic-repos`, `coderic-logos`) y el canal DNF viven en [Coderic/coderic-packages](https://github.com/Coderic/coderic-packages), no en este repositorio.

```bash
./scripts/compose-workstation.sh
./scripts/verify-iso.sh out/CodericOS-Workstation-45-HelloWorld.iso
```

La ISO queda en `out/` (ignorada por git) y en `/var/tmp/codericos-compose/`.

## Repositorio DNF

Canal público de paquetes propios (repo separado):

`https://oss.coderic.org/coderic-packages/45/$basearch/`

Índice: [https://oss.coderic.org/coderic-packages/](https://oss.coderic.org/coderic-packages/)

Fuentes y CI del canal: [Coderic/coderic-packages](https://github.com/Coderic/coderic-packages).

## Estado

Hello World Workstation en composición. Repo DNF en [coderic-packages](https://github.com/Coderic/coderic-packages).
