# Schnellstart

Diese Anleitung führt vom ersten Start bis zur sauberen Discord-Freigabe.

## 1. Hooviestar starten

Nach der [[Installation]] im geklonten Repository:

```sh
npm ci
npm run tauri dev
```

Beim ersten Start existieren drei vorbereitete Szenen und noch keine Quellen.

![Erster Start mit Einrichtungsbanner](assets/screenshots/onboarding.png)

## 2. Einrichtung öffnen

Im Einrichtungsbanner oder im **Steuerpult** auf **Einrichtung starten** klicken. Der Quellendialog öffnet sich.

![Ersteinrichtung, Textquelle und Program-Ausgabe](assets/gifs/first-setup.gif)

[Schärferes WebM-Original herunterladen](assets/videos/first-setup.webm?raw=1)

## 3. Spiel oder Bildschirm hinzufügen

1. **Fenster oder Monitor auswählen** anklicken.
2. Unter Linux die Freigabe im Desktop-Portal bestätigen.
3. Gewünschtes Spiel, Fenster oder den Monitor wählen.

Hooviestar legt die Quelle automatisch in folgenden Szenen ab:

- **Spiel:** Vollbild.
- **Beides:** Vollbild als unterste Ebene.

Diese Zuordnung verwendet die Standard-Hotkeys `Ctrl+Alt+1` und `Ctrl+Alt+3`. Namen dürfen geändert werden; die Hotkeys müssen für die automatische Rollenzuordnung erhalten bleiben.

## 4. Video hinzufügen

1. Wieder **Quelle hinzufügen** öffnen.
2. **Medium** wählen.
3. Eine MP4-Datei auswählen.

Ein MP4 wird automatisch so angeordnet:

- **Video:** Vollbild.
- **Beides:** Bild-in-Bild.

MP3 und WAV werden als reine Audioquellen ohne Szenenebene hinzugefügt.

## 5. Optionalen Text oder ein Bild ergänzen

- **Text** erzeugt sofort eine editierbare Beschriftung in der aktiven Szene.
- **Bild** öffnet einen Dateidialog für PNG, JPEG oder BMP und platziert das Bild mittig in der aktiven Szene.

Quelle anklicken; rechts erscheinen verfügbare Eigenschaften. Textänderungen werden direkt in Program übernommen.

## 6. Audio prüfen

Im **Audio-Mixer**:

1. Pegel beobachten.
2. Lautstärke pro Quelle einstellen.
3. Stummschaltung prüfen.

Medien- und Anwendungs-Audio erscheinen jeweils als eigener Kanal. Details: [[Audio-und-Medien]].

## 7. Szene testen

Szenen anklicken oder die globalen Hotkeys verwenden:

- `Ctrl+Alt+1`: Spiel
- `Ctrl+Alt+2`: Video
- `Ctrl+Alt+3`: Beides

Die Statusleiste muss **Program bereit** melden. Eine rote Statusmeldung zuerst über [[Fehlerbehebung]] klären.

## 8. In Discord freigeben

1. Discord öffnen und einem Sprachkanal oder Anruf beitreten.
2. **Bildschirm übertragen** beziehungsweise **Go Live** öffnen.
3. Unter **Anwendungen** die App **Hooviestar – Program** wählen.
4. Nicht **Hooviestar** und nicht **Hooviestar – Preview** wählen.
5. Freigabe starten.

Program ist absichtlich nicht auf dem Desktop sichtbar. Es bleibt im Hintergrund gemappt, damit Discord es als App erkennen und kontinuierlich capturen kann. Vollständige Plattformdetails: [[Discord-Freigabe]].

## 9. Beenden

Im Steuerpult **Studio beenden** wählen. Hooviestar stoppt Engine, Audio, Preview und Plattformregeln kontrolliert. Das Projekt wurde bereits automatisch gespeichert.
