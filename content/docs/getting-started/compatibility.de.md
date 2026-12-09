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

¹ Debian 12 (Bookworm) hat nur die X11-Sitzung (`regolith-session-flashback`). Die Wayland-Sitzung (`regolith-session-sway`) ist dort nicht verfügbar.

## Fedora (experimentell) {#fedora-experimental}

{{< callout type="warning" >}}
Die Fedora-Unterstützung ist **experimentell**. Die Pakete stammen aus dem instabilen COPR-Repository [`@regolith/regolith-unstable`](https://copr.fedorainfracloud.org/coprs/g/regolith/regolith-unstable/) und sind native RPM-Builds aus dem Quellcode. Für Fedora gibt es noch keinen stabilen Release-Kanal und kein mit dem Regolith-Archivschlüssel signiertes Repository.
{{< /callout >}}

| Distro Name / Architecture  |  x86_64  |  aarch64  |
|:----------------------------|:--------:|:---------:|
| Fedora 44 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora 45 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora Rawhide | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |

Unter Fedora sind beide Sitzungen verfügbar: Regolith / X11 (i3 mit GNOME Flashback, `regolith-session-flashback`) und Regolith / Wayland (sway, `regolith-session-sway`). Die Schritte stehen unter [Install](/docs/using-regolith/install/#fedora-experimental).

Melde Fehler unter Fedora im [GitHub-Repository](https://github.com/regolith-linux) der betroffenen Komponente und füge die Ausgabe von `regolith-doctor report` (aus dem Paket `regolith-doctor`) bei.
