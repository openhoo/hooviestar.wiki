# Szenen und Hotkeys

Eine Szene ist eine geordnete Liste sichtbarer Quellenebenen. Die aktive Szene bestimmt sofort die Program-Ausgabe.

![Szenen hinzufügen und sicher entfernen](assets/gifs/scenes-and-hotkeys.gif)

[Schärferes WebM-Original herunterladen](assets/videos/scenes-and-hotkeys.webm?raw=1)

## Standardszenen

Ein neues Projekt enthält:

| Szene | Standard-Hotkey | Rolle |
| --- | --- | --- |
| Spiel | `Ctrl+Alt+1` | Fenster- oder Monitorquelle im Vollbild |
| Video | `Ctrl+Alt+2` | MP4 im Vollbild |
| Beides | `Ctrl+Alt+3` | Spiel als Hintergrund, Video als Bild-in-Bild |

Die Rollenerkennung verwendet die Hotkeys, nicht die Namen. Szenen dürfen umbenannt werden. Wer die automatische Zuordnung beim Hinzufügen von Fenster, Monitor oder MP4 behalten möchte, lässt die drei Standard-Hotkeys bestehen.

## Szene wechseln

- Szenenzeile anklicken.
- Alternativ globalen Hotkey drücken.

Program übernimmt die neue Szene nach bestätigtem Engine-Befehl. Das UI wartet auf den autoritativen Projekt-Snapshot; es hält keine zweite unabhängige Projektkopie.

## Szene hinzufügen

1. Plus in der Szenenüberschrift drücken.
2. Hooviestar erstellt `Szene N`.
3. Die neue Szene wird sofort aktiv.

Eine neue Szene enthält keine Ebenen und zunächst keinen Hotkey.

## Szene umbenennen

1. Szenennamen doppelklicken.
2. Neuen Namen eingeben.
3. `Enter` oder Fokuswechsel übernimmt den Namen.
4. `Escape` verwirft die Bearbeitung.

Leere Namen werden nicht übernommen.

## Hotkey setzen oder entfernen

1. Szene aktivieren.
2. Wert im Feld **Hotkey für …** eingeben, zum Beispiel `Ctrl+Alt+4`.
3. **Setzen** drücken.

Leeres Feld entfernt die Bindung. Doppelte oder vom System abgelehnte Hotkeys erzeugen eine sichtbare Meldung; die bisherige gültige Bindung bleibt erhalten.

## Szene entfernen

1. Szene aktivieren.
2. Minus einmal drücken.
3. Minus erneut drücken.

Mindestens eine Szene muss erhalten bleiben. Beim Entfernen der aktiven Szene wechselt die Engine auf die erste verbleibende Szene.

## Ebenenreihenfolge

Innerhalb einer Szene gilt:

- Frühere Listeneinträge liegen unten.
- Spätere Listeneinträge liegen oben.
- **Nach oben** verschiebt Richtung Vordergrund.
- **Nach unten** verschiebt Richtung Hintergrund.
- Gesperrte Ebenen können nicht neu angeordnet werden.

Bedienung der Ebenen: [[Quellen]].
