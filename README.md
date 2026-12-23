<p align="center">
  <img src="innotools/symbol/AppIcon-Default.png" alt="Symbol von InnoTools" width="128">
</p>

<h1 align="center">InnoTools</h1>

<p align="center">
  Viele kleine Werkzeuge für den Mac in einer App, oben in der Menüleiste.<br>
  Läuft komplett auf deinem Rechner, ohne Internetzugriff.
</p>

<h3 align="center">
  <a href="https://github.com/temutluer-glitch/innotools/releases/latest/download/InnoTools.zip">⬇︎ InnoTools herunterladen</a>
</h3>

<p align="center">
  Für Macs mit Apple-Chip (M1 oder neuer) und macOS 14 oder neuer. Von Apple geprüft und freigegeben.
</p>

## Installieren

1. Oben auf **InnoTools herunterladen** klicken.
2. Die geladene Datei `InnoTools.zip` doppelklicken.
3. `InnoTools` in den Ordner **Programme** ziehen.
4. `InnoTools` öffnen und die Nachfrage von macOS mit **Öffnen** bestätigen.

Danach führt dich die App durch die Einrichtung. Das Symbol sitzt oben rechts in der Menüleiste.

> **Tipp:** Schalte am Anfang nur ein, was du wirklich brauchst. Alles andere lässt sich jederzeit unter **Einstellungen > Funktionen** nachholen.

## Was die App kann

| Bereich | Beispiele |
|---|---|
| **Fenster und Dock** | Fenster per Kurzbefehl anordnen, mit Vorschau zwischen Fenstern wechseln, Fenstervorschau am Dock |
| **Maus und Tastatur** | Scrollrichtung der Maus umkehren, Seitentasten belegen, Textbausteine |
| **Zwischenablage und Dateien** | Verlauf des Kopierten, Text ohne Formatierung einsetzen, Dateien im Finder ausschneiden |
| **Ton** | Lautstärke je App regeln, Tonausgang wechseln, Mikrofon stummschalten |
| **Energie und Display** | Mac wach halten, Helligkeit regeln |
| **Werkzeuge** | Bildschirmfoto, Bildschirmaufnahme, Text vom Bildschirm kopieren, Farbpipette, Bilder und Videos verkleinern, Apps samt Resten entfernen |
| **Systemmonitor** | Auslastung, Temperatur, Speicher, Batterie, Lüftersteuerung |

**Noch nicht getestet:** die Lüftersteuerung. Bitte lass sie vorerst ausgeschaltet.

**Aufpassen bei „Aufräumen“ und „Deinstallationsprogramm“:** Beide entfernen Dateien. Schau dir vorher an, was ausgewählt ist.

## Warum fragt die App nach Berechtigungen?

macOS schützt bestimmte Bereiche. InnoTools braucht nur die Freigaben für Funktionen, die du einschaltest. Jede ist freiwillig und lässt sich in den Systemeinstellungen unter **Datenschutz & Sicherheit** wieder entziehen.

| Berechtigung | Wofür |
|---|---|
| **Bedienungshilfen** | Fenster bewegen, auf Tasten und Mausklicks reagieren |
| **Bildschirmaufnahme** | Bildschirmfotos, Aufnahmen, Fenstervorschauen, Text vom Bildschirm |
| **Mikrofon, Kamera, App-Audio** | Aufnahmen mit Ton, Kameravorschau, Lautstärke je App |
| **Festplattenvollzugriff** | Reste von gelöschten Apps finden |
| **Mac-Passwort** | Nur für einzelne Funktionen, zum Beispiel die Lüftersteuerung |

## Bleiben meine Daten auf dem Mac?

Ja. Alles, was ins Internet gehen könnte, wurde aus der App entfernt: Teilen per Link, automatische Updates, Feedback, Tempotest, Liedtexte und ähnliche Dienste. Jede neue Fassung wird vor dem Verpacken automatisch darauf geprüft.

Klickst du selbst auf einen Link, öffnet ihn wie gewohnt dein Browser.

## Aktualisieren

Die App aktualisiert sich nicht selbst. Gibt es eine neue Fassung:

1. InnoTools über das Symbol in der Menüleiste beenden.
2. Die Datei oben neu herunterladen und doppelklicken.
3. `InnoTools` in **Programme** ziehen und **Ersetzen** wählen.

Deine Einstellungen bleiben erhalten. Welche Fassungen es gibt, steht unter [Releases](https://github.com/temutluer-glitch/innotools/releases).

## Entfernen

**Einstellungen > Erweitert > InnoTools vollständig deinstallieren.** Das nimmt auch die Einstellungen und Berechtigungen mit.

## Wenn etwas nicht klappt

- **Das Symbol fehlt in der Menüleiste:** InnoTools im Ordner **Programme** noch einmal öffnen. Bei vielen Symbolen kann es auf MacBooks hinter der Kamera-Aussparung verschwinden. Dann hilft es, andere Symbole auszublenden.
- **Eine Funktion reagiert nicht:** unter **Einstellungen > Funktionen > Berechtigungen** nachsehen, ob eine Freigabe fehlt.
- **Die App hat sich nach einer Freigabe geschlossen:** Das kann nach der Freigabe „Bildschirmaufnahme“ passieren. Einfach neu öffnen.
- **Etwas anderes:** Melde dich bei Timur, am besten mit einem Bildschirmfoto.

## Herkunft und Lizenz

InnoTools ist eine geänderte Fassung von [Vorssaint](https://github.com/vorssaint/vorssaint-utils) 3.4.7. Es ist kein offizielles Vorssaint-Produkt und wird von dessen Entwicklern nicht unterstützt. Bitte melde Fehler in InnoTools nicht dort.

Lizenz: [GPL-3.0](LICENSE). Der vollständige Quelltext liegt in diesem Repo.

<details>
<summary><b>Für die Weiterentwicklung</b></summary>

- `innotools/bauen.sh` baut die App, prüft sie auf Internet-Bausteine und packt die ZIP.
- [`innotools/UPDATE.md`](innotools/UPDATE.md) beschreibt, wie eine neue Version des Originals geprüft, übernommen und veröffentlicht wird.
- Zweig `vorlage`: das Original, unverändert (ohne Bilder und Videos der Doku). Zweig `main`: unsere Fassung.
- Die übrigen Dateien unter `docs/` stammen vom Original und beschreiben teilweise Funktionen, die es in InnoTools nicht gibt.

</details>
