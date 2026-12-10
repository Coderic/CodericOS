# CodericOS

Distribución de Linux basada en Fedora, diseñada para desarrolladores.

Su vida es Coderic Development. El diseño conceptual está en [diagramas/coderic-os/](https://github.com/Coderic/Coderic/tree/main/diagramas/coderic-os).

No es ProdaricOS. No es el framework `prodaric-framework`. Las ediciones de empresa (Hub, Workstation, Kiosk, Server, Cloud) viven en [prodaric/ProdaricOS](https://github.com/prodaric/ProdaricOS).

## Workstation (Hello World)

Primera imagen: estación de desarrollo con GNOME (base Fedora Workstation 45), `git` y `podman`. La identidad Hello World (`NAME=CodericOS`, `ID=codericos`) se escribe en el kickstart `%post`. Los RPM `coderic-release` y `coderic-repos` están en `rpm/` para el remix formal.

```bash
./scripts/build-rpms.sh
./scripts/build-repo.sh
./scripts/compose-workstation.sh
./scripts/verify-iso.sh out/CodericOS-Workstation-45-HelloWorld.iso
```

La ISO queda en `out/` (ignorada por git) y en `/var/tmp/codericos-compose/`.

## Estado

Hello World Workstation en composición. Sin descarga pública.
