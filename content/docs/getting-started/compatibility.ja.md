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

¹ Debian 12 (Bookworm) では X11 セッション (`regolith-session-flashback`) のみが利用できます。Wayland セッション (`regolith-session-sway`) は利用できません。

## Fedora (実験的) {#fedora-experimental}

{{< callout type="warning" >}}
Fedoraのサポートは**実験的**です。パッケージは不安定版のCOPRリポジトリ[`@regolith/regolith-unstable`](https://copr.fedorainfracloud.org/coprs/g/regolith/regolith-unstable/)から提供され、ソースからビルドされたネイティブのRPMパッケージです。Fedora向けの安定版のリリースチャンネルや、Regolithのアーカイブ鍵で署名されたリポジトリはまだありません。
{{< /callout >}}

| Distro Name / Architecture  |  x86_64  |  aarch64  |
|:----------------------------|:--------:|:---------:|
| Fedora 44 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora 45 | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |
| Fedora Rawhide | {{< icon name="check" attributes="height=21" >}} | {{< icon name="check" attributes="height=21" >}} |

Fedoraでは両方のセッションが利用できます: Regolith / X11 (i3とGNOME Flashback、`regolith-session-flashback`) と Regolith / Wayland (sway、`regolith-session-sway`)。手順は[インストール](/docs/using-regolith/install/#fedora-experimental)を参照してください。

Fedoraでのバグは、該当するコンポーネントの[GitHubリポジトリ](https://github.com/regolith-linux)に報告し、`regolith-doctor report`(`regolith-doctor`パッケージに含まれます)の出力を添付してください。
