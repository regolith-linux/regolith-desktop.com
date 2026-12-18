---
title: "Config Files"
linkTitle: "Config Files"
weight: 2
description: >
  General information about the config files that Regolith uses
---

## Config file quick reference

| **Component**              | **Default Config**                                               | **User Config**                                              | **Notes**                                                                                                                                                                                                                                                                            |
| -------------------------- | ---------------------------------------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| i3 / i3-gaps               | `/etc/regolith/i3/config`, `/usr/share/regolith/i3/config.d`     | `~/.config/regolith3/i3`                                     | _Extend_ Regolith2 config by creating `config.d` and partials in the user config dir, or _globally override_ it by creating `config`. An administrator can provide `config` for all users in `/etc/xdg/regolith3/i3`. [More]({{< ref "docs/howtos/customize-i3-configuration.md" >}}) |
| sway                       | `/etc/regolith/sway/config`, `/usr/share/regolith/sway/config.d` | `~/.config/regolith3/sway`                                   | As for i3. [More]({{< ref "docs/howtos/customize-i3-configuration.md#wayland-sway-session" >}})                                                                                                                                                                                      |
| Xresources                 | `/usr/share/regolith-look/default`                               | `~/.config/regolith3/Xresources`                             | `~/.Xresources` is also loaded but intended for properties that may also be required in other desktop sessions. An administrator can set values for all users in `/etc/xdg/regolith3/Xresources`. [More]({{< ref "docs/howtos/override-xres.md" >}})                                 |
| Session environment        | none                                                             | `~/.config/regolith3/i3/env`, `~/.config/regolith3/sway/env` | `NAME=VALUE` lines, read at login. An administrator can set variables for all users in `/etc/xdg/regolith3/<wm>/env`. [More]({{< ref "docs/howtos/defaults-for-all-users.md#set-environment-variables-for-the-session" >}})                                                          |
| Bar status indicators      | `/usr/share/i3xrocks/conf.d/`                                    | `~/.config/regolith3/i3xrocks/conf.d`                        | Each block has it's own file. Configs loaded in filename alphabetical order. [More]({{< ref "docs/howtos/add-remove-blocklets.md" >}})                                                                                                                                               |
| Picom (Compton) Compositor | `/etc/regolith/picom/config`                                     | `~/.config/regolith3/picom/config`                           | [More]({{< ref "docs/howtos/customize-compositor.md" >}})                                                                                                                                                                                                                            |

{{< callout type="warning" >}}
Adding an i3 config file in `~/.config/regolith3/i3/config` will essentially override all Regolith configuration including Xresources and looks, unless that file includes `/etc/regolith/i3/config`. The same goes for an administrator's `/etc/xdg/regolith3/i3/config` and for the sway files.
{{< /callout >}}

## Settings layers

The Regolith session reads some of its settings in layers. A later layer wins over an earlier one:

1. The shipped defaults: `/etc/regolith/<wm>/config` and the looks in `/usr/share/regolith-look`.
2. The administrator directories: `<dir>/regolith3` for each entry of `XDG_CONFIG_DIRS`, the first entry the most important. When `XDG_CONFIG_DIRS` is unset or empty, this is `/etc/xdg/regolith3`.
3. The user's directory: `$XDG_CONFIG_HOME/regolith3`, or `~/.config/regolith3` when `XDG_CONFIG_HOME` is unset or not an absolute path.

`<wm>` is `i3` for the X11 session and `sway` for the Wayland session. These files are layered:

| File            | How the layers combine                                                                                                                      |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `Xresources`    | All are loaded, the user's last. `regolith.look.path` in them selects the look. [More]({{< ref "docs/howtos/override-xres.md" >}})          |
| `Xresources.d/` | Searched by `#include`, the user's first                                                                                                    |
| `looks/<name>/` | Listed by `regolith-look list`. `regolith-look set` takes the user's look of that name first, then an administrator's, then the shipped one |
| `<wm>/config`   | The first file found is used: the user's, then the administrators' in order, then `/etc/regolith/<wm>/config`                               |
| `<wm>/env`      | All are read, the user's last, and the variables are exported at login                                                                      |

`regolith-look set` writes only to the user's `Xresources`. The record of a user's first login is kept in the user's directory, under `flags`. The user config partials in `config.d` are read from `~/.config/regolith3` only. `regolith-diagnostic` prints the files of every layer and the configuration file and look in effect.

See [Set Defaults for All Users]({{< ref "docs/howtos/defaults-for-all-users.md" >}}) for examples.

## History

### Config partials

Regolith 2.0 adds support for config partials, as this feature came to `i3` recently in [4.20](https://i3wm.org/downloads/RELEASE-NOTES-4.20.txt). This is done by [includes](https://i3wm.org/docs/userguide.html#include). This support for includes enables Regolith 2.0's use of the package manager to add or remove default configuration partials. By installing and removing packages, i3 configuration can be customized for specific preferences while still allowing to track upstream changes for aspects of the configuration that need not vary.

The root Regolith configuration file at `/etc/regolith/i3/config` loads partials like so:

```text {filename="/etc/regolith/i3/config"}
# Include any regolith i3 partials
include /usr/share/regolith/i3/config.d/*

# Include any user i3 partials
include $HOME/.config/regolith2/i3/config.d/*
```
