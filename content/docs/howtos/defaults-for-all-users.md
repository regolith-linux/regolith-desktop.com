---
title: "Set Defaults for All Users"
linkTitle: "Set Defaults for All Users"
description: >
  Give every user on a machine the same look, Xresources, window manager configuration and session environment, and let each user change them.
---

On a machine shared by several people, an administrator can put Regolith settings in a system-wide directory. Every user gets them, and each user's own settings win over them. You don't edit any file in `/etc/regolith` or `/usr/share`, so package upgrades leave your settings alone.

## Where Regolith reads its settings

Regolith reads its settings in layers. A later layer wins over an earlier one:

1. The shipped defaults: `/etc/regolith/i3/config`, `/etc/regolith/sway/config` and the looks in `/usr/share/regolith-look`.
2. The administrator directories: `<dir>/regolith3` for each entry of `XDG_CONFIG_DIRS`. The first entry wins over the ones after it. If `XDG_CONFIG_DIRS` is unset or empty, this is `/etc/xdg/regolith3`.
3. The user's directory: `$XDG_CONFIG_HOME/regolith3`, which is `~/.config/regolith3` when `XDG_CONFIG_HOME` is unset.

Entries of `XDG_CONFIG_DIRS` that are not absolute paths are skipped, and an entry that appears twice counts once, at its first place. `XDG_CONFIG_HOME` counts only when it is an absolute path.

The usual administrator directory is `/etc/xdg/regolith3`. To check that the session reads it, run `echo $XDG_CONFIG_DIRS` in a terminal in the Regolith session: `/etc/xdg` should be in the list, or the output should be empty.

Each layer directory can hold these files:

| File                       | Contents                                                               |
| -------------------------- | ---------------------------------------------------------------------- |
| `Xresources`               | `Xresources` values, including `regolith.look.path` to choose the look |
| `Xresources.d/`            | Files that `Xresources` can `#include`                                 |
| `looks/<name>/`            | Extra looks, each with its own `root` file                             |
| `i3/config`, `sway/config` | A window manager configuration that replaces the shipped one           |
| `i3/env`, `sway/env`       | Environment variables for the X11 (i3) or the Wayland (sway) session   |

## Choose the look for new users

Set `regolith.look.path` in the administrator's `Xresources`. This example uses the `nord` look from the `regolith-look-nord` package:

```bash
sudo apt install regolith-look-nord
sudo mkdir -p /etc/xdg/regolith3
echo "regolith.look.path: /usr/share/regolith-look/nord" | sudo tee -a /etc/xdg/regolith3/Xresources
```

At their next login, users who have not chosen a look get `nord`. A user who runs `regolith-look set <look>` gets that look instead: `regolith-look set` writes only to the user's own `Xresources` and never changes the administrator's file.

To offer a look of your own, put it in `/etc/xdg/regolith3/looks/<name>/`, with its `Xresources` in a file called `root`. `regolith-look list` shows it next to the installed looks, and users can pick it with `regolith-look set <name>`. `regolith-look set` looks a name up in the user's `looks` directory first, then in the administrator directories, then in `/usr/share/regolith-look`.

## Set Xresources for everyone

Add the values to the administrator's `Xresources`, for example a wider gap between windows:

```bash
echo "wm.gaps.inner.size: 10" | sudo tee -a /etc/xdg/regolith3/Xresources
```

Users get the value at their next login, or when they run `regolith-look refresh`. The administrator's values win over `~/.Xresources` and over the look, and the user's `~/.config/regolith3/Xresources` wins over them. The full order is on the [Override Xresources]({{< ref "override-xres" >}}) page.

An `Xresources` file can include other files:

- `#include "file"` looks for `file` next to the including file, then in the user's `Xresources.d`, then in the administrators' `Xresources.d`, the most important first.
- `#include <file>` looks only in those `Xresources.d` directories.

If a file can't be loaded, for example because an included file is missing, the session leaves that whole file out and still loads the others.

## Provide a window manager configuration

The session starts i3 (X11) or sway (Wayland) with the first of these files that exists:

1. The user's `~/.config/regolith3/<wm>/config`
2. `<dir>/regolith3/<wm>/config` for each entry of `XDG_CONFIG_DIRS`, in order
3. The shipped `/etc/regolith/<wm>/config`

`<wm>` is `i3` or `sway`. To add to Regolith's configuration instead of replacing it, include the shipped file at the top of yours:

```text {filename="/etc/xdg/regolith3/i3/config"}
include /etc/regolith/i3/config

for_window [class="Gnome-calculator"] floating enable
```

```text {filename="/etc/xdg/regolith3/sway/config"}
include /etc/regolith/sway/config

for_window [app_id="org.gnome.Calculator"] floating enable
```

The shipped configuration loads the users' config partials from `~/.config/regolith3/common-wm/config.d` and `~/.config/regolith3/<wm>/config.d`, so they keep working with a configuration like this. There is no administrator directory for partials.

The session picks the configuration file at login. A new or removed file takes effect at the next login.

## Set environment variables for the session

Write the variables to `/etc/xdg/regolith3/i3/env` for the X11 session and to `/etc/xdg/regolith3/sway/env` for the Wayland session, one `NAME=VALUE` per line:

```text {filename="/etc/xdg/regolith3/i3/env"}
# Programs started from Regolith use vim as their editor
EDITOR=vim
LESS="-R -F"
```

- Empty lines and lines that start with `#` or `;` are skipped. So is any line that is not `NAME=VALUE`, such as `export EDITOR=vim`.
- Quotes around the whole value are removed. Nothing else is changed: `$HOME` or `$(...)` in a value stay as written.
- The administrator files are read first, the least important first, then the user's `~/.config/regolith3/<wm>/env`. A later file wins.

The variables reach the window manager and the programs it starts. They win over the files in `environment.d` and over the environment the session started with. They are read at login.

## Override the defaults as a user

Each user changes these settings in their own directory, `~/.config/regolith3`, or `$XDG_CONFIG_HOME/regolith3` if that variable is set:

| To change                      | Do this                                                                                   |
| ------------------------------ | ----------------------------------------------------------------------------------------- |
| An `Xresources` value          | Set it in `~/.config/regolith3/Xresources` and run `regolith-look refresh`                |
| The look                       | Run `regolith-look set <look>`                                                            |
| The window manager config      | Create `~/.config/regolith3/<wm>/config`. It replaces the administrator's file completely |
| A session environment variable | Set it in `~/.config/regolith3/<wm>/env` and log out and back in                          |

## Check what is in effect

`regolith-diagnostic` prints the `Xresources`, window manager configuration and environment files of every layer, the weakest first. It also names the look in use and the configuration file a new session starts with:

```console
$ regolith-diagnostic | grep '^effective'
effective look: /usr/share/regolith-look/nord
effective i3 config: /etc/xdg/regolith3/i3/config
```

Run it in a terminal in the Regolith session. From a text console or over ssh there is usually no session to read the look from, and it says so.

## Further Reading

See the [reference page for configurations]({{< ref "/docs/Reference/configurations.md" >}}) for the other config files in Regolith.
