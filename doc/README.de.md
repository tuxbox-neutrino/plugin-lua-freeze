# Freeze

Lua-Plugin für Neutrino, das das Bild einfriert. Es nimmt einen
Screenshot von Video und OSD auf und zeigt ihn in Bildschirmgröße als
Standbild, bis eine Taste es beendet. Die Sendung selbst läuft weiter;
nur das Bild auf dem Schirm steht.

Das Plugin erscheint in der Plugin-Liste von Neutrino als „Bild
einfrieren“, in den anderen Sprachen als „Freeze Screen“.

## Tasten

- OK, Exit oder Menü beenden das Standbild und führen zur Sendung zurück.
- Die Standby-Taste beendet das Standbild und schaltet die Box in den
  Standby.
- Alle anderen Tasten bleiben ohne Wirkung, solange das Standbild steht.

## Voraussetzungen

- Neutrino mit Lua-API 1.92 oder neuer
- ein Neutrino, das mit Screenshot-Unterstützung gebaut ist. Ohne sie
  tut das Plugin nichts.

## Inhalt

- `plugin/freeze.lua` – das Plugin
- `plugin/freeze.cfg` – die Plugin-Beschreibung
- `plugin/freeze.png` – das Hinweis-Icon, das die Beschreibung nennt
- `plugin/freeze/VERSION` – die Version; sie steht nur hier
- `doc/README.en.md` – die englische Dokumentation
- `LICENSE` – die WTFPL, Version 2

## Installation

Images bauen das Plugin über das Rezept in der Schicht meta-neutrino.
Von Hand:

```bash
make install DESTDIR=$PWD/dist
```

Das legt `freeze.lua`, `freeze.cfg`, `freeze.png` und den Ordner `freeze/`
mit der Datei `VERSION` nach
`dist/usr/share/tuxbox/neutrino/luaplugins/` und verlinkt sie aus
`dist/usr/share/tuxbox/neutrino/plugins/`. `PREFIX`, `PLUGIN_SUBDIR` und
`LUAPLUGIN_SUBDIR` setzen andere Pfade; sind beide Unterordner gleich,
wird einmal installiert und nichts verlinkt.

`make check` lässt luajit das Plugin einlesen.

## Arbeitsweise

Das Plugin nimmt nach `/tmp/freeze.png` auf, zeichnet diese Datei über
den ganzen Bildschirm und entfernt sie wieder; es bleibt also nichts
zurück. Schlägt die Aufnahme fehl, wird nichts angezeigt.

## Lizenz

WTFPL, Version 2, siehe `LICENSE` und den Kopf von `plugin/freeze.lua`.
Das Plugin stammt von Jacek Jendrzej (satbaby) und Sven Hoefer
(vanhofen).
