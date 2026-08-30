# Discord-Freigabe

Discord soll **Hooviestar – Program** aufnehmen. Das Studio selbst bleibt privat.

![Studio-Steuerung links und tatsächliche Program-Ausgabe rechts](assets/screenshots/studio-and-program.png)

## Warum Program gemappt bleibt

Ein vollständig verstecktes oder nicht gemapptes Fenster erscheint nicht zuverlässig in Anwendungs-Pickern. Hooviestar hält Program deshalb sichtbar aus Sicht des Compositors, aber außerhalb des physischen Desktops:

| Plattform | Technik |
| --- | --- |
| Hyprland | XWayland-Fenster im inaktiven Special Workspace `special:hooviestar-output` |
| Klassisches X11 | Gemappt bei Offscreen-Position `-32768,-32768` |
| Windows | Gemappt links außerhalb des virtuellen Desktops, nicht aktiviert, hinter anderen Fenstern |

Program bleibt nicht minimiert und rendert auch ohne Fokus weiter.

## Discord bedienen

1. Sprachkanal oder Direktanruf öffnen.
2. **Bildschirm übertragen** beziehungsweise **Go Live** wählen.
3. Zum Bereich **Anwendungen** wechseln.
4. **Hooviestar – Program** wählen.
5. Auflösung und Bildrate passend zur Discord-Stufe wählen.
6. Freigabe starten.

Nicht wählen:

- **Hooviestar:** enthält Bedienelemente und Dialoge.
- **Hooviestar – Preview:** internes Linux-Renderziel.
- Ganzer Monitor: würde das Studio übertragen.

## Linux-Portal

Unter Wayland verwendet Discord den Desktop-Screencast-Portalpfad. Der Picker startet je nach Umgebung im Reiter **Screen**. Für Hooviestar zu **Window** wechseln; dort ist Program als eigenes Fenster auswählbar.

![Linux-Portal-Picker über dem Hooviestar-Studio](assets/screenshots/linux-portal-picker.png)

Die Aufnahme zeigt den echten Portal-Picker ohne geöffnetes Discord. Private Discord-Inhalte sind nicht Bestandteil der Dokumentation.

## Ergebnis prüfen

Vor Livegang:

1. Szene mit gut erkennbarem Text aktivieren.
2. Discord-Vorschau öffnen.
3. Prüfen, dass nur die 16:9-Program-Ausgabe erscheint.
4. Szenen-Hotkeys wechseln.
5. Mixer stummschalten und Audioindikator beobachten.
6. Quellendialog öffnen; er darf nicht im Discord-Bild erscheinen.

Beispiel der echten Program-Ausgabe:

![1280×720-Program-Ausgabe](assets/screenshots/program-output.png)

## Sichtbarkeit auf dem Desktop

Im Normalbetrieb bleibt nur Studio sichtbar. Program und das Linux-Preview-Ziel sind weiterhin capturebar, aber einem inaktiven/offscreen Bereich zugeordnet. Beim Beenden entfernt Hooviestar dynamische Hyprland-Regeln wieder.

## Grenzen

- Unsichtbare Wayland-Ausgabe ist derzeit nur unter Hyprland implementiert.
- Andere Wayland-Compositoren erhalten eine klare Startfehlermeldung statt versehentlich sichtbarer Program-Ausgabe.
- X11 und Windows verwenden den Offscreen-Pfad.
- Ein echter Discord-Anruf kann zusätzliche Discord-Berechtigungen oder Abonnementgrenzen für Auflösung/Bildrate haben.

Wenn Program fehlt oder schwarz bleibt: [[Fehlerbehebung]].
