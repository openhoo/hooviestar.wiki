# Audio und Medien

Hooviestar mischt Medien-Audio und Anwendungs-Audio intern auf **48 kHz, Stereo**.

![Audiomixer und Mediensteuerung](assets/screenshots/media-controls.png)

## Audio-Mixer

Jeder audiofähige Kanal zeigt:

- Quellennamen
- aktuellen Gain als dB-Wert
- Peak-Meter
- Skala von −60 bis 0 dB
- Lautstärkeregler
- Stummschalter

Lautstärke liegt intern zwischen `0.0` und `1.0`. `0.0` entspricht `−∞ dB`; `1.0` entspricht `0 dB`.

## Audiofähige Quellen

- MP4 mit Tonspur
- MP3
- WAV
- Anwendungs-Audio

Fenster- oder Monitorvideo enthält nicht automatisch Anwendungs-Audio. Dafür die passende Anwendungs-Audio-Quelle separat hinzufügen.

## Mediensteuerung

Eine ausgewählte Medienquelle bietet:

| Steuerung | Wirkung |
| --- | --- |
| Pause / Wiedergabe | Decoder anhalten oder fortsetzen |
| Position | Absolute Position in Sekunden suchen |
| Wiederholen | Nach Ende neu beginnen |
| Versteckt weiterlaufen | Wiedergabe trotz ausgeblendeter Ebene fortsetzen |
| Beim Einblenden neu starten | Beim Übergang unsichtbar zu sichtbar auf Anfang setzen |
| Lautstärke | Medienkanal verstärken oder absenken |
| Stumm | Medienkanal ohne Pegeländerung stummschalten |

![Medien- und Audioaktionen](assets/gifs/media-and-audio.gif)

[Schärferes WebM-Original herunterladen](assets/videos/media-and-audio.webm?raw=1)

## Sichtbarkeitsregeln

Die drei Medienoptionen wirken zusammen:

- **Versteckt weiterlaufen aus:** Wiedergabe kann angehalten werden, wenn keine sichtbare Szenenebene die Quelle verwendet.
- **Versteckt weiterlaufen an:** Zeit läuft weiter, auch wenn die Ebene verborgen oder eine andere Szene aktiv ist.
- **Beim Einblenden neu starten an:** Sichtbarwerden setzt die Quelle auf den Anfang, unabhängig von der vorherigen Position.

## Plattformpfade

| Funktion | Windows | Linux |
| --- | --- | --- |
| Medien | Media Foundation | GStreamer |
| Anwendungs-Audio | WASAPI Process Loopback | PipeWire-Nodes |
| Program-Ausgabe | D3D11 | Vulkan + PipeWire |

## Laufzeitmeldungen

Hooviestar zeigt unter anderem:

- Audio-Unterlauf
- Audio-Überlauf
- ungültiges oder gewechseltes Audiogerät
- erfolgreiche Audio-Wiederherstellung
- nicht unterstütztes Medium
- fehlgeschlagenes Suchen

Bei einer Meldung bleiben Projekt und UI bedienbar. Erst Quelle/Daemon prüfen; danach [[Fehlerbehebung]].

## Empfehlungen

- MP4: H.264-Video mit AAC-Audio.
- WAV: 48 kHz vermeiden zusätzliche Resampling-Arbeit.
- Pegel vor Discord unter 0 dB halten.
- Anwendungs-Audio eindeutig benennen und nur einmal hinzufügen.
