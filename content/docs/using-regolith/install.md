---
title: "Install"
linkTitle: "Install"
weight: 1
description: >
  Install Regolith
prev: /docs/using-regolith
---

## Ubuntu

{{< tabs items="26.04 / Resolute,25.10 / Questing,24.04 / Noble,22.04 / Jammy" >}}
{{< tab >}}
Regolith can be installed as system packages.  This makes updating and removing easier and more consistent.  The following steps describe how
to configure your system to read packages from the Regolith package repository and install the desktop package.

1. Register the Regolith public key to your local `apt`:

   ```bash
   wget -qO - https://archive.regolith-desktop.com/regolith.key | \
   gpg --dearmor | sudo tee /usr/share/keyrings/regolith-archive-keyring.gpg > /dev/null
   ```

1. Add the repository URL to your local `apt`:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/ubuntu/stable resolute v3.5" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

1. Update `apt` and install Regolith

   ```bash
   sudo apt update
   ```

   **Wayland session (sway):**

   ```bash
   sudo apt install regolith-desktop regolith-session-sway regolith-look-lascaille
   ```

   **X11 session (i3):**

   ```bash
   sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

   To choose either session at login, install both session packages.

1. System Restart

The login manager will need to be restarted for the new desktop session to be recognized. The easiest way of restarting it is to reboot your system.

{{< callout type="info" >}}
Replace `amd64` with `arm64` in the two places in the above line to install on ARM-based systems.
{{< /callout >}}
{{< /tab >}}

{{< tab >}}
Regolith can be installed as system packages.  This makes updating and removing easier and more consistent.  The following steps describe how
to configure your system to read packages from the Regolith package repository and install the desktop package.

1. Register the Regolith public key to your local `apt`:

   ```bash
   wget -qO - https://archive.regolith-desktop.com/regolith.key | \
   gpg --dearmor | sudo tee /usr/share/keyrings/regolith-archive-keyring.gpg > /dev/null
   ```

1. Add the repository URL to your local `apt`:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/ubuntu/stable questing v3.5" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

1. Update `apt` and install Regolith

   ```bash
   sudo apt update
   ```

   **Wayland session (sway):**

   ```bash
   sudo apt install regolith-desktop regolith-session-sway regolith-look-lascaille
   ```

   **X11 session (i3):**

   ```bash
   sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

   To choose either session at login, install both session packages.

1. System Restart

The login manager will need to be restarted for the new desktop session to be recognized. The easiest way of restarting it is to reboot your system.

{{< callout type="info" >}}
Replace `amd64` with `arm64` in the two places in the above line to install on ARM-based systems.
{{< /callout >}}
{{< /tab >}}

{{< tab >}}
Regolith can be installed as system packages.  This makes updating and removing easier and more consistent.  The following steps describe how
to configure your system to read packages from the Regolith package repository and install the desktop package.

1. Register the Regolith public key to your local `apt`:

   ```bash
   wget -qO - https://archive.regolith-desktop.com/regolith.key | \
   gpg --dearmor | sudo tee /usr/share/keyrings/regolith-archive-keyring.gpg > /dev/null
   ```

1. Add the repository URL to your local `apt`:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/ubuntu/stable noble v3.5" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

1. Update `apt` and install Regolith

   ```bash
   sudo apt update
   ```

   **Wayland session (sway):**

   ```bash
   sudo apt install regolith-desktop regolith-session-sway regolith-look-lascaille
   ```

   **X11 session (i3):**

   ```bash
   sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

   To choose either session at login, install both session packages.

1. System Restart

The login manager will need to be restarted for the new desktop session to be recognized. The easiest way of restarting it is to reboot your system.

{{< callout type="info" >}}
Replace `amd64` with `arm64` in the two places in the above line to install on ARM-based systems.
{{< /callout >}}
{{< /tab >}}

{{< tab >}}
Regolith can be installed as system packages.  This makes updating and removing easier and more consistent.  The following steps (also available as a [downloadable script](/install-release-ubuntu-22.04-amd64.txt)) describe how
to configure your system to read packages from the Regolith package repository and install the desktop package.

1. Register the Regolith public key to your local `apt`:

   ```bash
   wget -qO - https://archive.regolith-desktop.com/regolith.key | \
   gpg --dearmor | sudo tee /usr/share/keyrings/regolith-archive-keyring.gpg > /dev/null
   ```

1. Add the repository URL to your local `apt`:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/ubuntu/stable jammy v3.5" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

1. Update `apt` and install Regolith

   ```bash
   sudo apt update
   ```

   **Wayland session (sway):**

   ```bash
   sudo apt install regolith-desktop regolith-session-sway regolith-look-lascaille
   ```

   **X11 session (i3):**

   ```bash
   sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

   To choose either session at login, install both session packages.

1. System Restart

The login manager will need to be restarted for the new desktop session to be recognized. The easiest way of restarting it is to reboot your system.

{{< callout type="info" >}}
Replace `amd64` with `arm64` in the two places in the above line to install on ARM-based systems.
{{< /callout >}}
{{< /tab >}}
{{< /tabs >}}

## Debian

{{< tabs items="Testing,13 / Trixie,12 / Bookworm" >}}
{{< tab >}}
For Debian users that use the "Testing" release, Regolith can be installed, however there is no "release" version due to the nature of Debian Testing.  In order to install Regolith into a Debian Testing instance, the `apt` line contains `testing` instead of a `release` string.  For example:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/debian/testing testing main" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

Otherwise the installation steps are the same as an official Debian release.  Note that broken dependencies or components will occur from time to time.  If stability is important, consider installing into an officially released version of Debian or Ubuntu.
{{< /tab >}}

{{< tab >}}
Regolith can be installed as system packages.  This makes updating and removing easier and more consistent.  The following steps (also available as a [downloadable script](/install-release-debian-13-amd64.txt)) describe how
to configure your system to read packages from the Regolith package repository and install the desktop package.

1. Register the Regolith public key to your local `apt`:

   ```bash
   wget -qO - https://archive.regolith-desktop.com/regolith.key | \
   gpg --dearmor | sudo tee /usr/share/keyrings/regolith-archive-keyring.gpg > /dev/null
   ```

1. Add the repository URL to your local `apt`:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/debian/stable trixie v3.5" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

1. Update `apt` and install Regolith

   ```bash
   sudo apt update
   ```

   **Wayland session (sway):**

   ```bash
   sudo apt install regolith-desktop regolith-session-sway regolith-look-lascaille
   ```

   **X11 session (i3):**

   ```bash
   sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

   To choose either session at login, install both session packages.

1. System Restart

The login manager will need to be restarted for the new desktop session to be recognized. The easiest way of restarting it is to reboot your system.

{{< callout type="info" >}}
Replace `amd64` with `arm64` in the two places in the above line to install on ARM-based systems.
{{< /callout >}}

{{< callout type="info" >}}
The `regolith-desktop` package installs a reasonable minimal configuration that should work on most hardware. To add additional package for a richer and more functional environment read [Recommended Packages for New Users](/docs/using-regolith/configuration/#recommended-packages-for-new-users).
{{< /callout >}}

{{< callout type="info" >}}
The `regolith-compositor-picom-glx` compositor should work on most computers. If you experience driver or visual issues, [try another compositor]({{< ref "docs/howtos/customize-compositor" >}}).
{{< /callout >}}
{{< /tab >}}

{{< tab >}}
Regolith can be installed as system packages.  This makes updating and removing easier and more consistent.  The following steps (also available as a [downloadable script](/install-release-debian-12-amd64.txt)) describe how
to configure your system to read packages from the Regolith package repository and install the desktop package.

{{< callout type="warning" >}}
On Debian 12 (Bookworm), Regolith provides only the X11 session (`regolith-session-flashback`). The Wayland session (`regolith-session-sway`) needs Debian 13 (Trixie) or a supported Ubuntu release.
{{< /callout >}}

1. Register the Regolith public key to your local `apt`:

   ```bash
   wget -qO - https://archive.regolith-desktop.com/regolith.key | \
   gpg --dearmor | sudo tee /usr/share/keyrings/regolith-archive-keyring.gpg > /dev/null
   ```

1. Add the repository URL to your local `apt`:

   ```bash
   echo deb "[arch=amd64 signed-by=/usr/share/keyrings/regolith-archive-keyring.gpg] \
   https://archive.regolith-desktop.com/debian/stable bookworm v3.5" | \
   sudo tee /etc/apt/sources.list.d/regolith.list
   ```

1. Update `apt` and install Regolith

   ```bash
   sudo apt update
   sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

1. System Restart

The login manager will need to be restarted for the new desktop session to be recognized. The easiest way of restarting it is to reboot your system.

{{< callout type="info" >}}
Replace `amd64` with `arm64` in the two places in the above line to install on ARM-based systems.
{{< /callout >}}

{{< callout type="info" >}}
The `regolith-desktop` package installs a reasonable minimal configuration that should work on most hardware. To add additional package for a richer and more functional environment read [Recommended Packages for New Users](/docs/using-regolith/configuration/#recommended-packages-for-new-users).
{{< /callout >}}

{{< callout type="info" >}}
The `regolith-compositor-picom-glx` compositor should work on most computers. If you experience driver or visual issues, [try another compositor]({{< ref "docs/howtos/customize-compositor" >}}).
{{< /callout >}}
{{< /tab >}}
{{< /tabs >}}

## Fedora (experimental)

{{< callout type="warning" >}}
Fedora support is experimental. The packages come from the unstable COPR repository [`@regolith/regolith-unstable`](https://copr.fedorainfracloud.org/coprs/g/regolith/regolith-unstable/) and can break. There is no stable release channel for Fedora yet. See the [compatibility matrix](/docs/getting-started/compatibility/#fedora-experimental).
{{< /callout >}}

These steps work on Fedora 44, 45 and Rawhide, on `x86_64` and `aarch64`.

1. Enable the Regolith COPR repository:

   ```bash
   sudo dnf copr enable @regolith/regolith-unstable
   ```

1. Install Regolith

   **Wayland session (sway):**

   ```bash
   sudo dnf install regolith-desktop regolith-session-sway regolith-look-lascaille
   ```

   If Fedora's `sway` package is installed, add `--allowerasing`: Regolith's `sway-regolith` package replaces it.

   **X11 session (i3):**

   ```bash
   sudo dnf install regolith-desktop regolith-session-flashback regolith-look-lascaille
   ```

   To choose either session at login, install both session packages.

1. Log out, and choose **Regolith / Wayland** or **Regolith / X11** at the login screen. In GDM, click your name, then the gear icon. In SDDM, use the Session menu.

1. Optionally, install `regolith-doctor` and check the installation:

   ```bash
   sudo dnf install regolith-doctor
   regolith-doctor check
   ```

If `dnf copr enable` can't reach the COPR API, for example behind a corporate proxy, add the repository by hand instead of the first step. The file works on Fedora 44, 45 and Rawhide:

```bash
sudo tee /etc/yum.repos.d/_copr_regolith-unstable.repo > /dev/null << 'EOF'
[copr:copr.fedorainfracloud.org:group_regolith:regolith-unstable]
name=Copr repo for regolith-unstable owned by @regolith
baseurl=https://download.copr.fedorainfracloud.org/results/@regolith/regolith-unstable/fedora-$releasever-$basearch/
type=rpm-md
skip_if_unavailable=True
gpgcheck=1
gpgkey=https://download.copr.fedorainfracloud.org/results/@regolith/regolith-unstable/pubkey.gpg
repo_gpgcheck=0
enabled=1
enabled_metadata=1
EOF
sudo dnf makecache
```

To report a bug on Fedora, open an issue in the [GitHub repository](https://github.com/regolith-linux) of the affected component, and include the output of `regolith-doctor report` (from the `regolith-doctor` package).

## Packages Specified at Install Time

Starting with Regolith 3.0 it is now possible to select from multiple sessions (X11: `regolith-session-flashback`, Wayland: `regolith-session-sway`). Due to this, when installing Regolith 3.2 also specify one or both sessions that you wish to use. Additionally, it's now possible to specify the Regolith Look at install time, which saves a setup of having to configure it later.  Here is the recommended base install for X11 on Debian-based systems:

```bash
sudo apt install regolith-desktop regolith-session-flashback regolith-look-lascaille
#                ^-- base package ^-- session                ^ -- look 
```

* For the session, you may choose one or both of: `regolith-session-flashback` (X11), `regolith-session-sway` (Wayland). Debian 12 (Bookworm) has the X11 session only.
* For the look, you may choose *one* from any available look package:

```text
regolith-look-ayu-dark
regolith-look-ayu-mirage
regolith-look-ayu
regolith-look-blackhole
regolith-look-default-loader
regolith-look-default
regolith-look-dracula
regolith-look-gruvbox
regolith-look-i3-default
regolith-look-lascaille
regolith-look-nevil
regolith-look-nord
regolith-look-solarized-dark
```

As an example and alternative to the recommendation above, here is the `apt` line to install the Sway session with the Nord Look (not available on Debian 12 Bookworm):

```bash
sudo apt install regolith-desktop regolith-session-sway regolith-look-nord
```

## Anatomy of the Regolith `apt` Config Line

```text
deb [arch=amd64] https://archive.regolith-desktop.com/ubuntu/unstable noble main
          |                                           |      |        |     |
          |                                           |      |        |     * Repo Component
          |                                           |      |        * Distro Version/Codename
          |                                           |      * Repo Suite
          |                                           * Distro Name
          * Architecture
```

### Architecture

| Name | Description |
|------|:------------|
| `amd64` | The 64-bit x86 architecture |
| `arm64` | The 64-bit Arm architecture |

### Distro Names

| Name | Description |
|------|:------------|
| `ubuntu` | The Ubuntu Linux Distribution |
| `debian` | The Debian Linux Distribution |

### Repo Suites and Components

| Regolith Stage | Repo Suite | Repo Component | Description |
|:---------------|------------|:--------------:|:------------|
| Experimental | `experimental` | `main` | Stage for testing experiments |
| Unstable | `unstable` | `main` | Stage for early development testing |
| Testing | `testing` | `main` | Stage for late development testing |
| Release X.Y | `stable` | `vX.Y` | Stage for specific official release |
| Current Release | `stable` | `main` | Stage for latest release (floating from release to release) |

### Distro Version/Codename

These labels are determined by their respective upstream communities.  Examples are `plucky`, `noble`, `bookworm`.

### Examples

| Description | APT Line |
|:------------|:---------|
| The 3.2 release of Regolith on Ubuntu Jammy for `amd64` | `deb [arch=amd64] https://archive.regolith-desktop.com/ubuntu/stable jammy v3.2` |
| The latest release of Regolith on Debian Bookworm for `amd64` | `deb [arch=amd64] https://archive.regolith-desktop.com/debian/stable bookworm main` |
| Testing repo for Regolith on Debian Testing for `arm64` | `deb [arch=arm64] https://archive.regolith-desktop.com/debian/testing testing main` |

## Release Change Policy

From Regolith 3.0 to 3.3 (inclusive), all releases will use unique names in the package repo URL.  This means that users will be in full control of when they wish to upgrade to a new release.  Users wishing to have their package manager always install the latest version, a special stage called `release-current` is provided.

From Regolith 3.3 onward, all releases will be published in the common archive repository separated by a high level distro (e.g. `debian`, `ubuntu`) folder and corresponding codename subfolders. The structure is split furthermore into different suites and components. As such, users wishing to have their package manager always install the latest version, they should use `main` component of `stable` suite. Otherwise a fixed version component (for example `v3.3`, `v3.2`, etc) can be used alongside `stable` component.

Note that `experimental`, `unstable`, and `testing` suites only have `main` component.

## Upgrading from 2.x to 3.x

If you're upgrading from an earlier major version of Regolith, you may be interested in reading [the release notes](/docs/reference/releases/regolith-3.2-release-notes/) and if coming from 2.x, the [migration guide](/docs/reference/releases/regolith-3.0-release-notes/#migration-guide).

## Upgrading Ubuntu to a new release

The Ubuntu release upgrader (`do-release-upgrade`) disables the Regolith package repository and removes some Regolith packages. To upgrade Ubuntu 25.10 or 25.04 to 26.04 LTS with Regolith installed, follow [Upgrade to Ubuntu 26.04](/docs/howtos/upgrade-ubuntu-to-26-04/).
