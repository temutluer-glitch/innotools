# Neue Version übernehmen

Nur auf ausdrücklichen Auftrag von Timur. Reihenfolge einhalten, nichts überspringen.

1. **Holen:** `innotools/neue-vorlage.sh vX.Y.Z`. Das legt die neue Version in den Zweig `vorlage`, übernommen wird nichts.
2. **Prüfen:** `git diff vorlage-<alt> vorlage-<neu>` vollständig nach Schadcode durchsehen (Skill `repo-security-check`): neue Internetadressen, neue Programmstarts (`Process`, `posix_spawn`), Admin-Rechte, Lüfter-Helfer (`Sources/FanControlHelper`), Tastatur und Zwischenablage, `build.sh`.
3. **Neue Funktionen:** Sie bleiben automatisch versteckt. Erst nach Prüfung in `AppFeature.allCases` (`Sources/Vorssaint/Core/FeatureCatalog.swift`) eintragen.
4. **Übernehmen:** `git merge vorlage` auf `main`. Bei Konflikten gilt: Internet bleibt draußen.
5. **Bauen:** `innotools/bauen.sh`. Der Bau bricht ab, sobald wieder ein Internet-Baustein in der App steckt. Die Prüfung nie abschwächen, sondern den Baustein entfernen.
6. **Testen, dann veröffentlichen:** App starten, danach ZIP als neue Version im privaten Repo ablegen.

Es gibt keine automatischen Updates. Wichtige Sicherheitskorrekturen des Originals kommen nur an, wenn jemand diese Schritte macht.
