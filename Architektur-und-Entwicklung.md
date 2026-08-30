# Architektur und Entwicklung

Hooviestar trennt React-Studio, Tauri-Plattformintegration und native Engine. Persistierter Zustand gehört ausschließlich der Engine.

## Komponenten

```mermaid
flowchart TB
    React[React 19 Studio] -->|Tauri IPC Commands| Shell[Tauri 2 Shell]
    Shell --> Engine[hooviestar-engine]
    Engine --> Project[ProjectV1 + Persistence]
    Engine --> Video[Capture + Compositor]
    Engine --> Audio[Audio Capture + Mixer]
    Video --> Program[Program Surface]
    Video --> Preview[Preview Surface]
    Engine -->|Engine Events| Shell
    Shell -->|engine-event| React
```

### React-Studio

- zeigt autoritativen `ProjectV1`-Snapshot
- sendet typisierte Engine-Befehle
- puffert keine zweite persistierte Zustandsmaschine
- serialisiert Mutationen derselben Quelle
- koalesziert schnelle Audioänderungen
- validiert alle externen IPC-Ereignisse vor Verwendung

### Tauri-Shell

- erstellt Studio-, Program- und Preview-Oberflächen
- registriert globale Szenen-Hotkeys
- verbindet Desktop-Portal und Engine
- hält Runtime-Ressourcen für kontrollierten Shutdown
- übersetzt native Fensterhandles in plattformspezifische Surfaces

### Native Engine

- validiert und mutiert das Projekt atomar
- capturt Fenster, Monitore und Audio
- dekodiert Bilder, Text und Medien
- komponiert Program und Preview auf der GPU
- mischt Audio
- speichert Projekte atomar und verzögert
- veröffentlicht Events für Snapshot, Pegel, Geräte und Fehler

## Befehls- und Ereignisfluss

```mermaid
sequenceDiagram
    participant UI as React Studio
    participant T as Tauri Shell
    participant E as Native Engine
    participant GPU as GPU/Audio Runtime
    UI->>T: dispatch(EngineCommand)
    T->>E: command
    E->>E: validieren + atomar anwenden
    E->>GPU: Laufzeit aktualisieren
    E-->>T: Snapshot/Levels/Error Event
    T-->>UI: engine-event
    UI->>UI: Event validieren + rendern
```

Bei fehlgeschlagener Validierung bleibt der vorherige Projektzustand exakt erhalten.

## Plattformmatrix

| Bereich | Windows | Linux |
| --- | --- | --- |
| Komposition | D3D11 | Vulkan 1.2 |
| Fensteraufnahme | Windows Graphics Capture | xdg-desktop-portal + PipeWire |
| Monitoraufnahme | DXGI Desktop Duplication | xdg-desktop-portal + PipeWire |
| Anwendungs-Audio | WASAPI Process Loopback | PipeWire-Nodes |
| Bilder | WIC | Native Decoder/Image Crate |
| Medien | Media Foundation | GStreamer |
| Preview | D3D11-Child im Studio | natives verborgenes Vulkan-Ziel |
| Program-Verbergen | Offscreen-HWND | Hyprland Special Workspace oder X11-Offscreen |

## Fensterlebenszyklus

1. Linux-Hyprland-Grafikumgebung vor GTK/WebKit herstellen.
2. Unsichtbarkeitsstrategie vorbereiten.
3. Program ohne Fokus und Dekoration erzeugen.
4. Program gemappt an Offscreen-/Special-Workspace-Position halten.
5. Preview-Surface erzeugen.
6. Engine mit allen nativen Handles starten.
7. Portal, Hotkeys und Event-Forwarder verbinden.
8. Beim Beenden Engine, Thread, Preview, Plattformregeln und Portal bereinigen.

Ein RAII-Cleanup entfernt Hyprland-Regeln auch bei Fehlern während des Starts.

## Projektkonsistenz

- UUIDs identifizieren Szenen, Quellen und Ebenen.
- Jede Mutation wird vollständig validiert.
- Quellenentfernung räumt Szenenreferenzen kaskadierend auf.
- Hotkeyregistrierung und Projektmutation besitzen Rollback-Pfade.
- Schnell aufeinanderfolgende Text-/Audioänderungen werden geordnet.
- Start-Ereignisse werden bis zum Webview-Handshake gepuffert.

## Repository

```text
src/                          React-Studio und validierte IPC-Verträge
src-tauri/                    Tauri-Shell, Fenster, Hotkeys und Portal
crates/hooviestar-engine/     Projekt, Capture, Audio und Rendering
contracts/                    JSON-Vertragsfixtures
docs/screenshots/             README-Screenshots
.github/workflows/ci.yml      CI, MSRV und Bundle-Builds
```

Quellcode: [github.com/openhoo/hooviestar](https://github.com/openhoo/hooviestar)

## Lokale Entwicklung

```sh
npm ci
npm run tauri dev
```

Frontend allein:

```sh
npm run dev
```

Die produktive App benötigt jedoch Tauri-IPC und die native Engine; ein reiner Browserlauf bildet die Runtime nicht vollständig ab.

## Qualifikation

```sh
npm test
npm run build
cargo fmt --all --check
cargo clippy --workspace --all-targets -- -D warnings
cargo test --workspace
```

Windows-Crosscheck von Linux:

```sh
cargo check --workspace --all-targets --target x86_64-pc-windows-msvc
```

Ein Crosscheck bestätigt nur Übersetzbarkeit. D3D11, WGC, WASAPI, NSIS und tatsächliche Offscreen-Aufnahme müssen zusätzlich auf Windows laufen.

## Verträge

TypeScript und Rust spiegeln:

- `ProjectV1`
- `EngineCommand`
- `EngineEvent`

Gemeinsame JSON-Fixtures sichern Tag-Namen, CamelCase-Felder und Roundtrips. Neue Befehle oder Events müssen auf beiden Seiten plus Fixture ergänzt werden.

## Release-Builds

Linux:

```sh
npm run tauri build -- --bundles appimage,deb --target x86_64-unknown-linux-gnu
```

Windows:

```powershell
npm run tauri build -- --bundles nsis --target x86_64-pc-windows-msvc
```

Installationsdetails: [[Installation]].
