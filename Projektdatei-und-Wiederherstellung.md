# Projektdatei und Wiederherstellung

Hooviestar speichert Szenen, Quellen, Ebenen, Hotkeys, Ausgabe und Audioeinstellungen automatisch.

## Speicherort

### Linux

```text
${XDG_CONFIG_HOME:-$HOME/.config}/hooviestar/project.json
```

### Windows

```text
%APPDATA%\Hooviestar\project.json
```

## Speicherverhalten

- Änderungen werden verzögert gebündelt, damit schnelle Slider- oder Texteingaben nicht jede Millisekunde schreiben.
- Schreiben erfolgt atomar über eine temporäre Datei und anschließendes Ersetzen.
- Beim kontrollierten Beenden wird eine noch ausstehende Änderung sofort geschrieben.
- Ein zweites Shutdown-Signal schreibt nicht doppelt.

## Was gespeichert wird

```mermaid
classDiagram
    class ProjectV1 {
      version
      output
      sources
      scenes
      activeSceneId
    }
    class Scene {
      id
      name
      hotkey
      items
    }
    class Source {
      id
      name
      type
      binding-or-path
    }
    class SceneItem {
      sourceId
      visible
      locked
      transform
    }
    ProjectV1 "1" --> "many" Scene
    ProjectV1 "1" --> "many" Source
    Scene "1" --> "many" SceneItem
    SceneItem --> Source
```

Nicht gespeichert werden kurzlebige Laufzeitwerte wie aktueller Audio-Pegel, Portal-Session oder Gerätewiederherstellungsphase.

## Manuelle Sicherung

Studio zuerst beenden oder kurz warten, bis die letzte Änderung gespeichert ist. Danach Datei kopieren.

Linux:

```sh
cp "${XDG_CONFIG_HOME:-$HOME/.config}/hooviestar/project.json" \
   "${XDG_CONFIG_HOME:-$HOME/.config}/hooviestar/project.backup.json"
```

Windows PowerShell:

```powershell
Copy-Item "$env:APPDATA\Hooviestar\project.json" \
          "$env:APPDATA\Hooviestar\project.backup.json"
```

## Wiederherstellen

1. Hooviestar beenden.
2. Aktuelle `project.json` zusätzlich sichern.
3. Sicherungsdatei als `project.json` einsetzen.
4. Hooviestar starten.
5. Statusleiste, Szenen und Quellen prüfen.

## Beschädigte Datei

Kann Hooviestar das Projekt nicht lesen oder validieren:

1. Die beschädigte Datei wird mit eindeutigem Namen beiseite verschoben.
2. Ein frisches Projekt mit Spiel, Video und Beides wird erzeugt.
3. Die beschädigte Originaldatei bleibt für Analyse erhalten.

Nicht die Quarantänedatei löschen, bevor benötigte Pfade oder Einstellungen gerettet wurden.

## Externe Dateien

Bild- und Medienquellen speichern nur den kanonischen absoluten Pfad. Die Datei selbst wird nicht in das Projekt eingebettet. Für portable Sicherungen daher zusätzlich sämtliche referenzierten Medien kopieren und Pfade nach einem Umzug anpassen.

## Formatgrenzen

- Projektversion muss `1` sein.
- Mindestens eine Szene ist erforderlich.
- UUIDs müssen eindeutig sein.
- Hotkeys dürfen nicht doppelt vorkommen.
- Eine Quelle darf pro Szene nur einmal erscheinen.
- Maximal 128 Ebenen pro Szene.
- Ausgabe muss einem unterstützten Preset entsprechen.

Vollständige Werte: [[Referenz-und-Grenzen]].
