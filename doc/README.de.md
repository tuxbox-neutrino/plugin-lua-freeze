# Freeze

English: [README.en.md](README.en.md)

Freeze ist ein Plugin für
[Neutrino](https://github.com/tuxbox-neutrino/neutrino), die Software,
die auf vielen Linux-Set-Top-Boxen läuft. Es friert das Bild ein: Es
nimmt einen Screenshot von dem auf, was der Schirm zeigt, also vom
Video samt dem, was Neutrino darüber einblendet, und zeigt ihn in
Bildschirmgröße als Standbild, bis du es mit OK, Exit oder Menü
beendest. Die Sendung selbst läuft weiter; nur das Bild auf dem Schirm
steht.

## Das brauchst du

- Eine Box mit Neutrino, das Lua-Plugins ausführt.
- Ein Neutrino, das für ein Plugin Screenshots aufnehmen kann. Das ist
  auf ARM-, MIPS- und Coolstream-Boxen und im PC-Bau so, ab Lua-API
  1.92. Sonst startet das Plugin und tut nichts.

## Installieren

### Mit der Paketverwaltung

Für eine Box, deren Image Pakete anbietet. Ein Image ist die
vollständige Software einer Box; die Images aus der
[Build-Umgebung](https://github.com/tuxbox-neutrino/build-environment)
des Projekts bieten Pakete an. Das Paket heißt `freeze`.

Am Fernseher öffnest du das Hauptmenü und gehst zu **Service** →
**Software-Aktualisierung** → **Paketverwaltung**. Wähle `freeze` und
installiere es.

Oder vom Rechner aus, über SSH, das dir eine Kommandozeile auf der Box
gibt. Dieser Befehl holt die Liste der verfügbaren Pakete
(`opkg update`) und installiert dann das Paket und die Pakete, von
denen es abhängt (`opkg install`):

```bash
ssh root@<box-ip> "opkg update && opkg install freeze"
```

Gib die Befehle dieser Seite in einem Terminal auf deinem Rechner ein.
Jedes `<…>` darin steht für einen Wert von dir. Ersetze es als Ganzes,
auch die beiden spitzen Klammern: Mit `<box-ip>`, der Adresse der Box
in deinem Netz, wird aus `ssh root@<box-ip>` zum Beispiel
`ssh root@192.168.1.20`. Neutrino zeigt die Adresse im Hauptmenü unter
**Einstellungen** → **Netzwerk**.

Die Befehle sind für eine Shell wie bash geschrieben, die übliche in
einem Linux-Terminal. Ein `\` am Zeilenende setzt den Befehl in der
nächsten Zeile fort. PowerShell und die Eingabeaufforderung von Windows
kennen das nicht; dort haben wir die Befehle nicht ausprobiert.

`root` ist das Administratorkonto der Box. Die Images aus der
Build-Umgebung setzen dafür kein Passwort; ssh fragt also nur danach,
wenn du eines gesetzt hast. Beim ersten Verbinden fragt ssh, ob du der
Box vertraust; tippe `yes` und drücke Enter.

### Von Hand

Für eine Box ohne Pakete. Du brauchst `git` und ein SSH-Programm mit
`scp` auf deinem Rechner; `<box-ip>` und die Anmeldung als `root` sind
unter [Mit der Paketverwaltung](#mit-der-paketverwaltung) erklärt.

1. Hole dieses Repository auf deinen Rechner:

   ```bash
   git clone https://github.com/tuxbox-neutrino/plugin-lua-freeze.git
   cd plugin-lua-freeze
   ```

2. Kopiere das Plugin in ein Verzeichnis, das Neutrino nach Plugins
   durchsucht. Der erste Teil des Befehls legt das Verzeichnis an,
   falls es fehlt, der zweite kopiert die Dateien:

   ```bash
   ssh root@<box-ip> mkdir -p <plugin-verzeichnis> && \
       scp -r plugin/* root@<box-ip>:<plugin-verzeichnis>/
   ```

   `<plugin-verzeichnis>` ist `/etc/neutrino/plugins` auf den Images aus
   der oben genannten Build-Umgebung und `/var/tuxbox/plugins`, wo
   Neutrino mit seinen Standardpfaden gebaut ist.

3. Am Fernseher öffnest du das Hauptmenü und wählst **Service** →
   **Plugins neu laden**.

### Prüfen

Im Hauptmenü steht das Plugin unter **Plugins** als „Bild einfrieren“.
Mit englischen Menüs steht es unter **Lua Plugins** als „Freeze Screen“.
Fehlt es, öffne das Hauptmenü und wähle **Service** →
**Plugins neu laden**.

## Benutzen

Starte das Plugin aus dem Menü. Das Bild friert sofort ein.

| Taste | Was sie tut |
|---|---|
| OK, Exit oder Menü | beendet das Standbild und führt zur Sendung zurück |
| Standby | beendet das Standbild und schaltet die Box in den Standby |
| jede andere Taste | nichts, solange das Standbild steht |

Das Plugin speichert den Screenshot als `/tmp/freeze.png`, zeichnet
diese Datei über den ganzen Bildschirm und entfernt sie wieder. Es
bleibt nichts zurück. Schlägt die Aufnahme fehl, zeigt das Plugin
nichts an und endet.

## Wenn etwas nicht klappt

Prüfe zuerst [Das brauchst du](#das-brauchst-du): Auf einer Box, deren
Neutrino für ein Plugin keine Screenshots aufnehmen kann, startet Freeze
und tut nichts. Erfüllt deine Box beide Punkte dort oder bist du nicht
sicher, melde das Problem als *Issue*, also als öffentliche Meldung im
Repository des Plugins auf GitHub: Öffne
[github.com/tuxbox-neutrino/plugin-lua-freeze/issues](https://github.com/tuxbox-neutrino/plugin-lua-freeze/issues)
und wähle **New issue**. Dafür brauchst du ein kostenloses
GitHub-Konto; du bekommst es unter
[github.com/signup](https://github.com/signup). Nenne deine Box, Name
und Version deines Images, was du getan hast und was die Box angezeigt
hat. Name und Version des Images zeigt Neutrino im Hauptmenü unter
**Information** → **Imageinfo**.

## Für Entwickler und Paketbauer

| Datei | Was sie ist |
|---|---|
| `plugin/freeze.lua` | das Plugin |
| `plugin/freeze.cfg` | die Beschreibung, die Neutrino liest: Name, Typ, Icon |
| `plugin/freeze.png` | das Icon, das die Beschreibung nennt |
| `plugin/freeze/VERSION` | die Version; sie steht nur hier |

Das Makefile installiert das Plugin in einen Verzeichnisbaum, so wie ein
Paketbau ihn braucht:

```bash
make install DESTDIR=$PWD/dist
```

Das legt die vier Dateien nach
`dist/usr/share/tuxbox/neutrino/luaplugins/` und verlinkt sie aus
`dist/usr/share/tuxbox/neutrino/plugins/`. `PREFIX`, `PLUGIN_SUBDIR` und
`LUAPLUGIN_SUBDIR` wählen andere Pfade. Sind beide Unterordner gleich,
werden die Dateien einmal installiert und nichts verlinkt.

`make check` lässt `luajit` das Plugin einlesen und meldet
Syntaxfehler. Dafür muss `luajit` auf deinem Rechner installiert sein.

Jeder Push nach `master` erhöht die letzte Zahl in
`plugin/freeze/VERSION`. Das erledigt der Workflow „Plugin Version
Bump“ mit einem eigenen Commit; hole ihn deshalb mit `git pull`, bevor
du wieder pushst. Den Workflow „Package Plugin“ startest du von Hand;
er setzt den Tag für die Version und legt ein Archiv der Quellen bei
seinem Lauf ab.

Die Images bauen das Paket mit dem Rezept `freeze_git.bb` in
[meta-neutrino](https://github.com/tuxbox-neutrino/meta-neutrino/tree/master/recipes-neutrino/neutrino-plugins-lua).

## Autoren und Lizenz

Jacek Jendrzej (satbaby) und Sven Hoefer (vanhofen). Der Kopf von
`plugin/freeze.lua` trägt ihre Zeilen:

```
Copyright (C) 2021 Jacek Jendrzej 'satbaby'
Copyright (C) 2021 Sven Hoefer 'vanhofen'

License: WTFPLv2
```

Das Plugin steht unter der WTFPL, Version 2; siehe `LICENSE`.
