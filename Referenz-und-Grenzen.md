# Referenz und Grenzen

## Ausgabe-Presets

| Auflösung | Bildrate | Standard |
| --- | --- | --- |
| 1280×720 | 30 fps | Ja |
| 1920×1080 | 60 fps | Nein |

Andere Kombinationen lehnt die Projektvalidierung ab. Die aktuelle Oberfläche besitzt noch keinen Preset-Umschalter.

Standard-Hintergrund: `#101418`.

## Standard-Hotkeys

| Rolle | Hotkey |
| --- | --- |
| Spiel | `Ctrl+Alt+1` |
| Video | `Ctrl+Alt+2` |
| Beides | `Ctrl+Alt+3` |

Hotkeys sind zugleich die stabile Rollenzuordnung der automatischen Quellplatzierung.

## Dateiformate

| Kategorie | Formate |
| --- | --- |
| Bilder | PNG, JPEG/JPG, BMP |
| Video | MP4 |
| Audio | MP3, WAV |

Empfohlenes MP4-Profil: H.264 + AAC.

## Transform

Jede sichtbare Szenenebene besitzt:

- `x`, `y`
- `width`, `height`
- `rotationDegrees`
- `cropTop`, `cropRight`, `cropBottom`, `cropLeft`
- `opacity` von 0 bis 1

Breite/Höhe müssen größer 0 und höchstens 8192 sein. Zuschnitt darf die vollständige Dimension nicht erreichen. Diese Felder sind derzeit nicht über eigene Studio-Steuerelemente editierbar.

## Projektgrenzen

- Projektversion: exakt `1`
- mindestens eine Szene
- höchstens 128 Ebenen pro Szene
- eindeutige UUID für jede Szene, Quelle und Ebene
- eindeutige Hotkeys, ohne Beachtung der Groß-/Kleinschreibung
- Quelle höchstens einmal pro Szene
- Lautstärke von 0 bis 1
- Farben als `#RRGGBB`
- Textgröße größer 0 und höchstens 4096 px

## Aktuelle Funktionsgrenzen

- Kein macOS.
- Studio nur deutsch.
- Unsichtbares Wayland-Program derzeit nur unter Hyprland.
- Andere Wayland-Compositoren brechen sicher ab, statt Program sichtbar zu zeigen.
- Kein UI-Editor für Transform, Ausgabepreset, Quellennamen oder erweiterte Textgestaltung.
- Linux-Studio zeigt keine eingebettete native Vulkan-Vorschau; Program rendert dennoch im Hintergrund.
- App-Version 0.1.0: Projektformat und Plattformintegration können sich ändern.

## Tastaturreferenz

| Kontext | Taste | Wirkung |
| --- | --- | --- |
| Quellendialog | `Escape` | Dialog schließen |
| Quellendialog | `Tab` / `Shift+Tab` | Fokus zyklisch im Dialog |
| Szenenname editieren | `Enter` | übernehmen |
| Szenenname editieren | `Escape` | verwerfen |
| Medienposition | `Enter` | Eingabe durch Fokusverlust übernehmen |
| Global | Szenen-Hotkey | Szene wechseln |

## Barrierearme Eigenschaften

- Modaldialog besitzt `role="dialog"`, `aria-modal` und Fokusfalle.
- Schaltflächen haben zugängliche Namen oder sichtbare Beschriftungen.
- Status- und Fehlermeldungen verwenden Status-/Alert-Rollen.
- Pegel, Lautstärke und Szenenvorschau besitzen Labels.
- Entfernen verlangt eine zweite bewusste Aktivierung.

Noch nicht als vollständig qualifiziert gelten konkrete Screenreader-/High-Contrast-Kombinationen auf allen Zielplattformen.

## Laufzeit-Events

| Event | Bedeutung |
| --- | --- |
| Snapshot | autoritativer neuer Projektstand |
| Source Available | Quelle wieder erreichbar |
| Source Unavailable | Quelle blockiert, geschlossen oder nicht bindbar |
| Levels | Peak/RMS pro Audioquelle |
| Hotkey Error | Registrierung fehlgeschlagen |
| Device Recovery | GPU-Wiederherstellung gestartet/erfolgreich/fehlgeschlagen |
| Media State | Wiedergabe, Position und Dauer |
| Unsupported Media | Decoder/Format nicht unterstützt |
| Audio Warning | Unterlauf, Überlauf oder ungültiges Gerät |
| Audio Recovered | Audioausgabe wieder verfügbar |
| Engine Error | nicht zugeordneter Enginefehler |

## Discord-Auswahl

Exakter Fenstertitel:

```text
Hooviestar – Program
```

Program nicht minimieren, nicht manuell verschieben und nicht durch Studio/Preview ersetzen. Anleitung: [[Discord-Freigabe]].
