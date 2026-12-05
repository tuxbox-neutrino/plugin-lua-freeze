# Freeze

Neutrino Lua plugin that freezes the picture. It takes a screenshot of
video and OSD and shows it as a still, at the size of the screen, until
a key ends it. The programme itself keeps running; only the picture on
screen stands still.

The plugin appears in Neutrino's plugin list as "Freeze Screen", in
German as "Bild einfrieren".

## Keys

- OK, Exit or Menu end the still and return to the programme.
- The standby key ends the still and puts the box into standby.
- Every other key is ignored while the still is up.

## Requirements

- Neutrino with Lua API 1.92 or newer
- a Neutrino built with screenshot support. Without it the plugin does
  nothing.

## Contents

- `plugin/freeze.lua` – the plugin
- `plugin/freeze.cfg` – the plugin descriptor
- `plugin/freeze.png` – the hint icon the descriptor names
- `plugin/freeze/VERSION` – the version, the only place it is kept
- `doc/README.de.md` – the German documentation
- `LICENSE` – the WTFPL, version 2

## Install

Images build the plugin through the recipe in the meta-neutrino layer.
By hand:

```bash
make install DESTDIR=$PWD/dist
```

This installs `freeze.lua`, `freeze.cfg`, `freeze.png` and the directory
`freeze/` with `VERSION` into
`dist/usr/share/tuxbox/neutrino/luaplugins/` and links them from
`dist/usr/share/tuxbox/neutrino/plugins/`. `PREFIX`, `PLUGIN_SUBDIR` and
`LUAPLUGIN_SUBDIR` set other paths; when both subdirectories are the
same, the files are installed once and nothing is linked.

`make check` lets luajit parse the plugin.

## How it works

The plugin captures to `/tmp/freeze.png`, draws that file over the whole
screen and removes it again, so it leaves nothing behind. A capture that
fails shows nothing.

## License

WTFPL, version 2, see `LICENSE` and the header of `plugin/freeze.lua`.
The plugin was written by Jacek Jendrzej (satbaby) and Sven Hoefer
(vanhofen).
