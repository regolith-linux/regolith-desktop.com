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

¹ Debian 12 (Bookworm) has the X11 session (`regolith-session-flashback`) only. The Wayland session (`regolith-session-sway`) is not available there.

## Fedora (experimental)

{{< callout type="warning" >}}
Fedora support is **experimental**. The packages come from the unstable COPR repository [`@regolith/regolith-unstable`](https://copr.fedorainfracloud.org/coprs/g/regolith/regolith-unstable/), and are native RPM builds from source. There is no stable release channel for Fedora yet, and no repository signed with the Regolith archive key.
{{< /callout >}}

| Distro Name / Architecture  |  x86_64  |  aarch64  |
|:----------------------------|:--------:|:---------:|
| Fedora 44 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora 45 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora Rawhide | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |

Both sessions are available on Fedora: Regolith / X11 (i3 with GNOME Flashback, `regolith-session-flashback`) and Regolith / Wayland (sway, `regolith-session-sway`). See [Install](/docs/using-regolith/install/#fedora-experimental) for the steps.

Report Fedora bugs in the [GitHub repository](https://github.com/regolith-linux) of the affected component, and include the output of `regolith-doctor report` (from the `regolith-doctor` package).
