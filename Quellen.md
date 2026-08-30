# Quellen

Quellen liefern Bild, Text oder Audio. Eine Quelle existiert global im Projekt und kann als Ebene in einer oder mehreren Szenen liegen.

![Dialog zum Hinzufügen einer Quelle](assets/screenshots/add-source-dialog.png)

## Unterstützte Quellentypen

| Typ | Auswahl | Bild | Audio | Automatische Platzierung |
| --- | --- | --- | --- | --- |
| Fenster | Laufendes App-Fenster | Ja | Nein | Spiel + Beides |
| Monitor | Physischer Bildschirm | Ja | Nein | Spiel + Beides |
| Text | Direkt im Dialog | Ja | Nein | Aktive Szene |
| Bild | PNG, JPEG, BMP | Ja | Nein | Aktive Szene |
| Medium MP4 | Datei | Ja | Ja, falls vorhanden | Video + Beides |
| Medium MP3/WAV | Datei | Nein | Ja | Keine Szenenebene |
| Anwendungs-Audio | Laufende Audioanwendung | Nein | Ja | Keine Szenenebene |

## Fenster und Monitor

### Linux

Der Desktop-Portal-Dialog erteilt eine sitzungsgebundene Freigabe. Hooviestar erhält danach PipeWire-Streams für Fenster oder Monitor. Ohne Portalbestätigung kann die Quelle nicht aufgenommen werden.

### Windows

Fenster und Monitore werden direkt enumeriert. Fensteraufnahme verwendet Windows Graphics Capture; Monitoraufnahme verwendet DXGI Desktop Duplication.

### Verhalten bei Nichtverfügbarkeit

Ein minimiertes, geschlossenes, geschütztes oder nicht eindeutig wiedergefundenes Fenster wird als nicht verfügbar gemeldet. Program rendert eine Hinweistafel statt still falsche Inhalte zu zeigen. Nach erfolgreicher Wiederbindung verschwindet die Meldung automatisch.

## Text

Eine neue Textquelle startet mit:

- Inhalt `Neuer Text`
- Schriftfamilie Inter
- 42 px, Gewicht 600
- weißer Schrift auf schwarzem Hintergrund
- zentrierter Ausrichtung

Im aktuellen Studio kann der Inhalt bearbeitet werden. Schrift, Farbe, Ausrichtung und Transform sind Bestandteil des Projektformats, besitzen aber noch keine eigenen UI-Felder.

![Textbearbeitung und sofortige Program-Ausgabe](assets/gifs/text-and-output.gif)

[Schärferes WebM-Original herunterladen](assets/videos/text-and-output.webm?raw=1)

## Bild

1. **Bild** wählen.
2. PNG, JPEG oder BMP öffnen.
3. Hooviestar kanonisiert den Dateipfad.
4. Das Bild wird mittig und mit halber Ausgabebreite/-höhe in die aktive Szene gelegt.

Die Datei bleibt extern. Verschieben oder Löschen der Originaldatei macht die Quelle beim nächsten Start nicht verfügbar.

## Medium

- MP4 erzeugt eine sichtbare und hörbare Medienquelle.
- MP3/WAV erzeugen nur Audio.
- Wiedergabesteuerung und Sichtbarkeitsregeln stehen im Eigenschaftenbereich bereit.

Vollständige Bedienung: [[Audio-und-Medien]].

## Anwendungs-Audio

Eine laufende Audioanwendung wird über Prozesspfad und Sitzungskennung gebunden. Die Quelle erscheint im Audio-Mixer, aber nicht als Szenenebene.

## Quellenliste

Jede Zeile zeigt:

- Name und Auswahlzustand.
- Auge: Ebene ein- oder ausblenden.
- Schloss: Ebene sperren oder entsperren.
- Pfeil hoch/runter: Ebenenreihenfolge ändern.
- Badge **außerhalb der Szene**: globale Quelle existiert, ist aber nicht Teil der aktiven Szene.

![Sichtbarkeit, Sperre, Reihenfolge und Entfernung](assets/gifs/source-layers.gif)

[Schärferes WebM-Original herunterladen](assets/videos/source-layers.webm?raw=1)

## Sichtbarkeit und Sperre

- Ausgeblendete Ebene bleibt im Projekt, wird aber nicht gerendert.
- Eine gesperrte Ebene darf nicht entfernt, transformiert oder neu angeordnet werden.
- Sichtbarkeit darf auch bei gesperrter Ebene umgeschaltet werden.

## Quelle entfernen

Minus zweimal drücken. Die Quelle wird global entfernt. Die Engine entfernt alle zugehörigen Szenenebenen in derselben bestätigten Änderung.

## Aktuelle UI-Grenzen

Im Projektformat vorhanden, aber derzeit nicht direkt im Studio editierbar:

- Position und Größe
- Rotation
- Zuschnitt
- Deckkraft
- Quellennamen
- Textschrift, -farbe, -gewicht und -ausrichtung

Die Standardplatzierung liefert sinnvolle Startwerte. Details: [[Referenz-und-Grenzen]].
