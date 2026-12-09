---
title: "Compatibility Matrix"
linkTitle: "Compatibility"
weight: 1
description: >
  Compatibility Matrix
prev: /docs/getting-started
next: /docs/using-regolith
---

Regolith supports and can be installed in various Debian and Ubuntu distros.
Check the compatibility matrix below to find out which Regolith version is
supported on which OS distributions. Fedora support is
[experimental](#fedora-experimental).

## Ubuntu

| Distro Name / Regolith Version  |  v2.2  |  v3.0  |  v3.1  |  v3.2  |  v3.3  |  v3.4  |  v3.5  |
|:--------------------------------|:------:|:------:|:------:|:------:|:------:|:------:|:------:|
| Focal (20.04 LTS) | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | - | - | - | - |
| Jammy (22.04 LTS) | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Kinetic (22.10) | {{< icon name="check" attributes="height=21" >}} | - | - | - | - | - | - |
| Lunar (23.04) | - | {{< icon name="check" attributes="height=21" >}} | - | - | - | - | - |
| Mantic (23.10) | - | - | {{< icon name="check" attributes="height=21" >}} | - | - | - | - |
| Noble (24.04 LTS) | - | - | - | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Oracular (24.10) | - | - | - | - | {{< icon name="check" attributes="height=21" >}} | - | - |
| Plucky (25.04) | - | - | - | - | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | - |
| Questing (25.10) | - | - | - | - | - | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Resolute (26.04 LTS) | - | - | - | - | - | - | {{< icon name="check" attributes="height=21" >}} |

## Debian

| Distro Name / Regolith Version  |  v2.2  |  v3.0  |  v3.1  |  v3.2  |  v3.3  |  v3.4  |  v3.5  |
|:--------------------------------|:------:|:------:|:------:|:------:|:------:|:------:|:------:|
| Bullseye (11) | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | - | - | - | - |
| Bookworm (12) ¹ | - | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Trixie (13) | - | - | - | - | - | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |

¹ Debian 12 (Bookworm) ne propose que la session X11 (`regolith-session-flashback`). La session Wayland (`regolith-session-sway`) n'y est pas disponible.

## Fedora (expérimental) {#fedora-experimental}

{{< callout type="warning" >}}
La prise en charge de Fedora est **expérimentale**. Les paquets proviennent du dépôt COPR instable [`@regolith/regolith-unstable`](https://copr.fedorainfracloud.org/coprs/g/regolith/regolith-unstable/) et sont des paquets RPM natifs compilés depuis les sources. Il n'existe pas encore de canal de publication stable pour Fedora, ni de dépôt signé avec la clé de l'archive Regolith.
{{< /callout >}}

| Distro Name / Architecture  |  x86_64  |  aarch64  |
|:----------------------------|:--------:|:---------:|
| Fedora 44 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora 45 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora Rawhide | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |

Les deux sessions sont disponibles sur Fedora : Regolith / X11 (i3 avec GNOME Flashback, `regolith-session-flashback`) et Regolith / Wayland (sway, `regolith-session-sway`). Les étapes se trouvent dans [Install](/docs/using-regolith/install/#fedora-experimental).

Signalez les bogues sous Fedora dans le [dépôt GitHub](https://github.com/regolith-linux) du composant concerné, en joignant la sortie de `regolith-doctor report` (paquet `regolith-doctor`).
