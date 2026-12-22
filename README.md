# InnoTools

Private Werkzeug-App für die Mac-Menüleiste. Geänderte Fassung von [Vorssaint](https://github.com/vorssaint/vorssaint-utils) 3.4.7, Lizenz GPL-3.0 (siehe `LICENSE`). Kein offizielles Vorssaint-Produkt.

## Was anders ist als beim Original

- **Kein Internetzugriff.** Entfernt: Teilen per Link, automatische Updates, Feedback, Tempotest, Liedtexte, Cover-Suche, Website-Symbole, App-Update-Prüfung, Homebrew, KI-Anzeige.
- **Geblieben:** alles, was nur auf dem Mac läuft, auch die Lüftersteuerung.
- Eigener Name, eigenes Symbol, eigene Signatur.

Links, die man selbst anklickt, öffnet weiterhin der Browser.

## Auf einem Mac installieren

Voraussetzung: Mac mit Apple-Chip, macOS 14 oder neuer.

1. In diesem Repo rechts auf **Releases** klicken und die Datei `InnoTools-….zip` laden.
2. ZIP doppelklicken und `InnoTools` in den Ordner **Programme** ziehen.
3. `InnoTools` öffnen. Solange die App nicht von Apple beglaubigt ist, blockiert macOS den ersten Start: dann **Systemeinstellungen > Datenschutz & Sicherheit** öffnen, nach unten scrollen und bei InnoTools **Dennoch öffnen** klicken.
4. Nur die Funktionen einschalten, die gebraucht werden.

Ein Update läuft genauso: neue ZIP laden, alte App in **Programme** ersetzen. Einstellungen und Rechte bleiben erhalten.

## Für die Weiterentwicklung

- `innotools/bauen.sh` baut die App und packt die ZIP.
- `innotools/UPDATE.md` beschreibt, wie eine neue Version des Originals geprüft und übernommen wird.
- Zweig `vorlage`: das Original, unverändert (ohne Bilder und Videos der Doku). Zweig `main`: unsere Fassung.
