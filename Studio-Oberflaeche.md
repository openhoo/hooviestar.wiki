# Studio-Oberfläche

Das Studio ist die einzige Hooviestar-Oberfläche auf dem physischen Desktop.

![Vollständiges Studio](assets/screenshots/studio-overview.png)

## Bereiche

| Bereich | Funktion |
| --- | --- |
| Kopfzeile | Produktname und Plattformzweck |
| Große Vorschaufläche | Szenenname; unter Windows native D3D11-Vorschau, unter Linux Hinweis auf Hintergrundausgabe |
| Hinweisleiste unter Vorschau | Ausgewählte Quelle und exakter Discord-App-Name |
| Szenen | Szene wechseln, hinzufügen, umbenennen, entfernen und Hotkey setzen |
| Quellen | Quellen wählen, Sichtbarkeit/Sperre ändern und Ebenen sortieren |
| Audio-Mixer | Lautstärke, Pegel und Stummschaltung |
| Eigenschaften | Quellenspezifische Bearbeitung und Mediensteuerung |
| Steuerpult | Quelle hinzufügen, Einrichtung starten, Studio beenden |
| Statusleiste | Enginezustand, Anzahl Szenen/Quellen, Auflösung und Bildrate |

## Vorschau und Program sind verschieden

- Die **Vorschaufläche** gehört zum Studio und wird nie in Discord geteilt.
- **Hooviestar – Program** ist das echte Discord-Signal.
- Unter Linux rendert Vulkan Program und ein internes Preview-Ziel im Hintergrund. Deshalb zeigt die sichtbare Vorschaufläche nur Szenenname und Status.
- Unter Windows sitzt die native D3D11-Vorschau direkt im Studio.

## Statusleiste lesen

Links:

- Grüner Punkt: Engine betriebsbereit.
- Roter Punkt: aktuelle Quelle, Audio, GPU oder Fensteraktion benötigt Aufmerksamkeit.

Mitte:

- Zahl der Szenen und globalen Quellen.

Rechts:

- Program-Auflösung und Bildrate, zum Beispiel `1280×720 · 30 fps`.

## Eigenschaften

Die rechte Spalte passt sich der ausgewählten Quelle an:

- Text: Textinhalt.
- Medium: Lautstärke, Stumm, Pause/Wiedergabe, Position, Wiederholung und Sichtbarkeitsverhalten.
- Quelle mit Szenenebene: Ein-/Ausblenden, Sperren und Ebenenposition.
- Audiofähige Quelle: Lautstärke und Stumm.

![Textquelle im Eigenschaftenbereich](assets/screenshots/text-source.png)

## Sicherheitsbestätigungen

Entfernen ist absichtlich zweistufig:

1. Minus-Schaltfläche einmal drücken; sie wird scharfgeschaltet.
2. Dieselbe Schaltfläche erneut drücken.

Ein Szenen- oder Quellenwechsel, `Escape` oder ein Klick außerhalb bricht die Bestätigung ab. Eine Quelle wird global entfernt; alle referenzierenden Szenenebenen verschwinden kaskadierend.

## Tastatur und Fokus

- Quellendialog mit `Escape` schließen.
- `Tab` und `Shift+Tab` bleiben im modalen Dialog gefangen.
- Szenenname während Umbenennung mit `Enter` übernehmen und mit `Escape` verwerfen.
- Globale Szenen-Hotkeys funktionieren auch außerhalb des Studios.

Weitere Details: [[Szenen-und-Hotkeys]], [[Quellen]], [[Audio-und-Medien]].
