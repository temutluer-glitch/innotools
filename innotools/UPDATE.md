# Neue Version übernehmen

Nur auf ausdrücklichen Auftrag von Timur. Reihenfolge einhalten, nichts überspringen.

1. **Holen:** `innotools/neue-vorlage.sh vX.Y.Z`. Das legt die neue Version in den Zweig `vorlage`, übernommen wird nichts.
2. **Prüfen:** `git diff vorlage-<alt> vorlage-<neu>` vollständig nach Schadcode durchsehen (Skill `repo-security-check`): neue Internetadressen, neue Programmstarts (`Process`, `posix_spawn`), Admin-Rechte, Lüfter-Helfer (`Sources/FanControlHelper`), Tastatur und Zwischenablage, `build.sh`.
3. **Neue Funktionen:** Sie bleiben automatisch versteckt. Erst nach Prüfung in `AppFeature.allCases` (`Sources/Vorssaint/Core/FeatureCatalog.swift`) eintragen.
4. **Übernehmen:** `git merge vorlage` auf `main`. Bei Konflikten gilt: Internet bleibt draußen.
5. **Bauen:** `innotools/bauen.sh`. Der Bau bricht ab, sobald wieder ein Internet-Baustein in der App steckt. Die Prüfung nie abschwächen, sondern den Baustein entfernen.
6. **Testen, dann veröffentlichen:** mit `NOTAR_PROFIL=InnoWhisper-Notary innotools/bauen.sh` beglaubigen lassen (geht nur auf dem Mac, auf dem dieser Apple-Zugang liegt), App starten, danach:
   ```sh
   gh release create vX.Y.Z-innotools.1 --title "InnoTools X.Y.Z" --notes "Was ist neu" \
     ~/Library/Caches/InnoTools-Bau/fertig/InnoTools.zip ~/Library/Caches/InnoTools-Bau/fertig/InnoTools.zip.sha256
   ```
   Die Datei muss `InnoTools.zip` heißen und die Fassung darf nicht als Pre-Release markiert sein, sonst zeigt der Download-Link in der README ins Leere.
7. **README anpassen:** Versionsnummer des Originals unter „Herkunft und Lizenz“.

Es gibt keine automatischen Updates. Wichtige Sicherheitskorrekturen des Originals kommen nur an, wenn jemand diese Schritte macht.
