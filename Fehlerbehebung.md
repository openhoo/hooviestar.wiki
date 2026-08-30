# Fehlerbehebung

Zuerst die Meldung links unten in der Statusleiste lesen. Sie enthält den konkretesten Laufzeitfehler.

## Program fehlt in Discord

1. Hooviestar vollständig starten und **Program bereit** abwarten.
2. In Discord **Anwendungen**, nicht den Monitor-Picker öffnen.
3. Nach **Hooviestar – Program** suchen.
4. Program nicht minimieren oder mit Fenstermanagertools verschieben.
5. Unter Linux Portal-Dienste prüfen.

```sh
systemctl --user status xdg-desktop-portal.service
systemctl --user status xdg-desktop-portal-hyprland.service
```

Nach einem Portal-Neustart Discord und Hooviestar neu öffnen.

## Program ist auf dem Desktop sichtbar

- Hyprland: prüfen, dass `HYPRLAND_INSTANCE_SIGNATURE` und `XDG_CURRENT_DESKTOP=Hyprland` in der gestarteten Sitzung vorhanden sind.
- Hyprland nicht manuell auf `special:hooviestar-output` umschalten.
- Andere Wayland-Compositoren werden für unsichtbare Ausgabe derzeit nicht unterstützt; X11-Sitzung verwenden.
- Windows: virtuelle Desktopgeometrie und Drittanbieter-Fenstermanager prüfen.

## Studio bleibt unter Hyprland leer

Hooviestar startet sich unter Hyprland einmalig mit:

```text
GDK_BACKEND=x11
WEBKIT_DISABLE_DMABUF_RENDERER=1
```

Das verhindert einen leeren WebKitGTK-Frame auf betroffenen NVIDIA/XWayland-Systemen. Benutzer müssen diese Werte normalerweise nicht selbst setzen. Endlose Neustarts deuten auf einen beschädigten Launcher oder eine manuell gesetzte interne Variable hin.

## Fenster oder Monitor kann nicht gewählt werden

- PipeWire aktiv?
- Passendes Portal-Backend aktiv?
- Portal-Dialog bestätigt?
- Unter Wayland Sitzung über einen unterstützten Desktop gestartet?

```sh
systemctl --user status pipewire.service
busctl --user introspect org.freedesktop.portal.Desktop \
  /org/freedesktop/portal/desktop org.freedesktop.portal.ScreenCast
```

## Quelle nicht verfügbar

Typische Ursachen:

- Fenster geschlossen oder minimiert.
- Fenstertitel/Prozessbindung nicht mehr eindeutig.
- Portal-Session abgelaufen.
- Mediendatei verschoben oder gelöscht.
- Geschützte Videoinhalte blockieren Capture.

Quelle wieder öffnen. Bleibt sie nicht verfügbar, entfernen und neu hinzufügen.

## Kein Anwendungs-Audio

- Anwendung muss aktuell einen PipeWire-/WASAPI-Audiostream besitzen.
- Richtige Anwendungssitzung wählen.
- Stummschalter im Mixer und an der Quelle prüfen.
- Linux: PipeWire-Nodes nach einem Daemon-Neustart neu enumerieren.
- Windows: Zielanwendung und Hooviestar mit kompatiblen Berechtigungsstufen starten.

## Knacken, Unterlauf oder Überlauf

- CPU/GPU-Last reduzieren.
- Unnötige Medienquellen entfernen.
- Audioquelle und PipeWire/WASAPI-Gerät neu starten.
- Möglichst 48-kHz-Quellen verwenden.
- Status beobachten: erfolgreiche Wiederherstellung wird separat gemeldet.

## Medium startet nicht oder Seek schlägt fehl

- Unterstützte Formate verwenden: MP4, MP3, WAV.
- Unter Linux GStreamer-Plugins Base, Good und Bad installieren.
- MP4 bevorzugt H.264/AAC kodieren.
- Seek-Ziel darf nicht negativ sein und sollte innerhalb der bekannten Dauer liegen.
- Live- oder nicht suchbare Streams unterstützen keine freie Positionierung.

## Hotkey funktioniert nicht

- Syntax wie `Ctrl+Alt+1` verwenden.
- Doppelte Bindungen vermeiden.
- Desktop-/System-Hotkeys auf Konflikte prüfen.
- Fehlermeldung im Szenenpanel beachten; die alte Bindung bleibt bei Fehler aktiv.

## GPU- oder Vulkanfehler

Linux:

```sh
vulkaninfo --summary
```

Windows:

- Grafiktreiber aktualisieren.
- D3D11-fähige GPU prüfen.
- Remote-Desktop- oder VM-Beschränkungen ausschließen.

Hooviestar versucht Geräteverlust wiederherzustellen und meldet Start, Erfolg oder Fehlschlag.

## Projekt zurücksetzen

Nur nach Sicherung. Hooviestar beenden und `project.json` umbenennen. Beim nächsten Start wird ein frisches Projekt erzeugt. Speicherorte: [[Projektdatei-und-Wiederherstellung]].

## Fehlerbericht vorbereiten

Beilegen:

- Betriebssystem und Desktopumgebung
- GPU und Treiberversion
- Hooviestar-Version/Commit
- exakte Statusmeldung
- reproduzierbare Schritte
- relevante Terminalausgabe
- ob Program im App-Picker sichtbar war

Keine privaten Medien, Tokens oder vollständigen persönlichen Desktop-Screenshots veröffentlichen.
