# Freeze

Deutsch: [README.de.md](README.de.md)

Freeze is a plugin for
[Neutrino](https://github.com/tuxbox-neutrino/neutrino), the software
that runs on many Linux set-top boxes. It freezes the picture: it takes
a screenshot of what the screen shows, the video and what Neutrino
displays over it, and shows it as a still, at the size of the screen,
until you end it with OK, Exit or Menu. The programme itself keeps
running; only the picture on the screen stands still.

## What you need

- A box with Neutrino that runs Lua plugins.
- A Neutrino that can take screenshots for a plugin. That is so on ARM,
  MIPS and Coolstream boxes and in the PC build, from Lua API 1.92 on.
  Elsewhere the plugin starts and does nothing.

## Install

### With the package manager

For a box whose image offers packages. An image is the complete
software of a box; the images from the project's
[build environment](https://github.com/tuxbox-neutrino/build-environment)
offer packages. The package is called `freeze`.

On the TV, open the main menu and go to **Installation (service)** →
**Software Update** → **Package Management**. Choose `freeze` and
install it.

Or from a computer, over SSH, which gives you a command line on the
box. This command fetches the list of available packages
(`opkg update`) and then installs the package and the packages it
depends on (`opkg install`):

```bash
ssh root@<box-ip> "opkg update && opkg install freeze"
```

Type the commands of this page in a terminal on your computer. Every
`<…>` in them stands for a value of your own. Replace it as a whole,
together with its two angle brackets. `<box-ip>`, for example, is the
address of the box in your network: `ssh root@<box-ip>` becomes
`ssh root@192.168.1.20`. Neutrino shows the address in the main menu
under **System settings** → **Network**.

The commands are written for a shell such as bash, the usual one in a
Linux terminal. A `\` at the end of a line continues the command on the
next line. PowerShell and the command prompt of Windows do not know
that; we have not tried the commands there.

`root` is the administrator account of the box. The images from the
build environment set no password for it, so ssh asks for one only if
you have set one. The first time you connect, ssh asks whether you
trust the box; type `yes` and press Enter.

### By hand

For a box without packages. You need `git` and an SSH client with `scp`
on your computer; `<box-ip>` and the login as `root` are explained
under [With the package manager](#with-the-package-manager).

1. Fetch this repository on your computer:

   ```bash
   git clone https://github.com/tuxbox-neutrino/plugin-lua-freeze.git
   cd plugin-lua-freeze
   ```

2. Copy the plugin into a directory that Neutrino searches for plugins.
   The first part of the command creates the directory if it is
   missing, the second copies the files:

   ```bash
   ssh root@<box-ip> mkdir -p <plugin-dir> && \
       scp -r plugin/* root@<box-ip>:<plugin-dir>/
   ```

   `<plugin-dir>` is `/etc/neutrino/plugins` on the images from the
   build environment named above, and `/var/tuxbox/plugins` where
   Neutrino was built with its default paths.

3. On the TV, open the main menu and choose **Installation (service)** →
   **Reload plugins**.

### Check

The main menu lists the plugin under **Lua Plugins** as "Freeze Screen".
With German menus it is under **Plugins** as "Bild einfrieren". If it is
missing, open the main menu and choose **Installation (service)** →
**Reload plugins**.

## Use

Start the plugin from the menu. The picture freezes at once.

| Key | What it does |
|---|---|
| OK, Exit or Menu | ends the still and returns to the programme |
| Standby | ends the still and puts the box into standby |
| any other key | nothing, as long as the still is shown |

The plugin saves the screenshot as `/tmp/freeze.png`, draws that file
over the whole screen and removes it again. It leaves nothing behind. If
the screenshot fails, the plugin shows nothing and ends.

## If something does not work

First check [What you need](#what-you-need): on a box whose Neutrino
cannot take screenshots for a plugin, Freeze starts and does nothing.
If your box meets both points there, or if you are not sure, report the
problem as an *issue*, a public report in the plugin's repository on
GitHub: open
[github.com/tuxbox-neutrino/plugin-lua-freeze/issues](https://github.com/tuxbox-neutrino/plugin-lua-freeze/issues)
and click **New issue**. You need a free GitHub account for that; you
can create one at [github.com/signup](https://github.com/signup). Say
which box you use, the name and version of your image, what you did and
what the box showed. Neutrino shows the name and version of the image
in the main menu under **Information** → **Image info**.

## For developers and packagers

| File | What it is |
|---|---|
| `plugin/freeze.lua` | the plugin |
| `plugin/freeze.cfg` | the description Neutrino reads: name, type, icon |
| `plugin/freeze.png` | the icon that the description names |
| `plugin/freeze/VERSION` | the version; it is kept only here |

The Makefile installs the plugin into a directory tree, the way a
package build needs it:

```bash
make install DESTDIR=$PWD/dist
```

This puts the four files into
`dist/usr/share/tuxbox/neutrino/luaplugins/` and links them from
`dist/usr/share/tuxbox/neutrino/plugins/`. `PREFIX`, `PLUGIN_SUBDIR` and
`LUAPLUGIN_SUBDIR` choose other paths. If both subdirectories are the
same, the files are installed once and nothing is linked.

`make check` lets `luajit` read the plugin and reports syntax errors. It
needs `luajit` on your computer.

Every push to `master` raises the last number in
`plugin/freeze/VERSION`. The workflow "Plugin Version Bump" does that
with a commit of its own, so run `git pull` before you push again. The
workflow "Package Plugin" is started by hand; it sets the tag for the
version and keeps an archive of the sources with its run.

The images build the package with the recipe `freeze_git.bb` in
[meta-neutrino](https://github.com/tuxbox-neutrino/meta-neutrino/tree/master/recipes-neutrino/neutrino-plugins-lua).

## Authors and license

Jacek Jendrzej (satbaby) and Sven Hoefer (vanhofen). The head of
`plugin/freeze.lua` carries their lines:

```
Copyright (C) 2021 Jacek Jendrzej 'satbaby'
Copyright (C) 2021 Sven Hoefer 'vanhofen'

License: WTFPLv2
```

The plugin is under the WTFPL, version 2; see `LICENSE`.
