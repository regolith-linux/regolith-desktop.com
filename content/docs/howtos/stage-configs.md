---
title: "Stage Config Files"
linkTitle: "Stage Config Files"
description: >
  Learn how to stage user copies of Regolith configuration files.
---

{{< callout type="info" >}}
If you only wish to override or provide new `Xresources` values, staging configs is not required and not recommended. Overriding `Xresources` value is described in a [separate article]({{< ref "override-xres" >}}).
{{< /callout >}}

Regolith uses a number of configuration files to determine the behavior and look of various components. While it's possible to simply edit these files directly, users who do so run the risk of having their configurations overwritten upon future updates. The Debian packaging system should ask users if they wish to take updates or keep the existing files, but this may have unintended side effects if users take partial updates of files. As such Regolith, upon login, will look for user-staged version of configuration files and load those _instead of the defaults_ if they exist. This is recommended over editing the files directly as it gives the user more control over their configuration. This page describes how to create these files.

Depending on what you wish to change, you may need your own copy of the window manager config file: the i3 config file in the X11 session, or the sway config file in the Wayland session. If you're looking to change the way Regolith looks, `Xresources` may be all you need. If you want to update or add keybindings or swap out components, you'll most likely need to stage the config file.

{{< callout type="info" >}}
A staged copy replaces the default file completely, so changes that later Regolith updates make to the default file don't reach you. To add or change a few settings, a config partial in `~/.config/regolith3/i3/config.d/` (X11) or `~/.config/regolith3/sway/config.d/` (Wayland) is often enough. See [Customize i3 Configuration]({{< ref "customize-i3-configuration" >}}).
{{< /callout >}}

## Which config file the session uses

At login, the session starts the window manager with the first of these files that exists:

1. Your staged copy, `~/.config/regolith3/<wm>/config`, or `$XDG_CONFIG_HOME/regolith3/<wm>/config` if `XDG_CONFIG_HOME` is set to an absolute path
2. A file an administrator provides for all users, `<dir>/regolith3/<wm>/config` for each entry of `XDG_CONFIG_DIRS`, usually `/etc/xdg/regolith3/<wm>/config`
3. The default, `/etc/regolith/<wm>/config`

`<wm>` is `i3` in the X11 session and `sway` in the Wayland session. If your administrator provides a config file, you may want to start your copy from that file instead of the default. See [Set Defaults for All Users]({{< ref "defaults-for-all-users" >}}).

The choice is made at login: a staged copy you create or remove takes effect the next time you log in. `regolith-look refresh` reloads the file the window manager started with, and skips the reload if that file has been removed since.

## i3 Config (X11 Session)

1. Copy the default Regolith i3 config file into your home directory:

```bash
mkdir -p ~/.config/regolith3/i3
cp /etc/regolith/i3/config ~/.config/regolith3/i3/config
```

2. Log out and back in. The Regolith session will automatically detect and load your user-staged file.

### Verify the Change

1. Verify by running `i3 --moreversion` and noting the config file that is printed as a result. It should be the copy you just created. If not, be sure the path is correct. It must exactly be `~/.config/regolith3/i3/config` (or `$XDG_CONFIG_HOME/regolith3/i3/config`) for Regolith to load it. `regolith-diagnostic | grep '^effective'` also names the config file a new session starts with.

## Sway Config (Wayland Session)

1. Copy the default Regolith sway config file into your home directory:

```bash
mkdir -p ~/.config/regolith3/sway
cp /etc/regolith/sway/config ~/.config/regolith3/sway/config
```

2. Log out and back in. The Regolith session will automatically detect and load your user-staged file.

### Verify the Change

1. Verify by running `pgrep -a -x sway`. The output shows the config file sway was started with, for example `sway -c /home/user/.config/regolith3/sway/config`. It should be the copy you just created. If not, be sure the path is correct. It must exactly be `~/.config/regolith3/sway/config` (or `$XDG_CONFIG_HOME/regolith3/sway/config`) for Regolith to load it. `regolith-diagnostic | grep '^effective'` also names the config file a new session starts with.
