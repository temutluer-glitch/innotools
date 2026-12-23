#!/bin/zsh
# Baut InnoTools aus dem gesicherten Stand (HEAD) und packt die ZIP.
#   innotools/bauen.sh                 bauen, signieren, prüfen, ZIP
#   NOTAR_PROFIL=<name> innotools/bauen.sh   zusätzlich von Apple beglaubigen lassen
# Gebaut wird außerhalb des Schreibtischs, weil iCloud dort Dateien auslagert.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
BAU="$HOME/Library/Caches/InnoTools-Bau"
QUELLE="$BAU/quelle"; AUSGABE="$BAU/fertig"
cd "$REPO"
[[ -z "$(git status --porcelain)" ]] || { echo "✗ Es gibt ungesicherte Änderungen. Erst committen." >&2; exit 1; }
STAND="$(git rev-parse --short HEAD)"
rm -rf "$QUELLE" "$AUSGABE"; mkdir -p "$QUELLE" "$AUSGABE"
git archive HEAD | tar xf - -C "$QUELLE"
python3 innotools/umbenennen.py "$QUELLE"
(cd "$QUELLE" && ./build.sh)
APP="$QUELLE/build/stage/InnoTools.app"
"$REPO/innotools/pruefe-offline.sh" "$APP"
"$QUELLE/build/InnoTools" --selftest
codesign --verify --deep --strict -R='identifier "de.innosolv.innotools" and anchor apple generic and certificate leaf[subject.OU] = "N5QKANW6QY"' "$APP"
VERSION="$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$APP/Contents/Info.plist")"
# Fester Name ohne Version: Der Download-Link in der README zeigt darauf.
ZIP="$AUSGABE/InnoTools.zip"
if [[ -n "${NOTAR_PROFIL:-}" ]]; then
    ditto -c -k --keepParent "$APP" "$ZIP"
    xcrun notarytool submit "$ZIP" --keychain-profile "$NOTAR_PROFIL" --wait
    xcrun stapler staple "$APP"
    spctl -a -t exec -vv "$APP"
    rm "$ZIP"
fi
ditto -c -k --keepParent "$APP" "$ZIP"
(cd "$AUSGABE" && shasum -a 256 "$(basename "$ZIP")" | tee "$(basename "$ZIP").sha256")
echo "✓ Fertig, Version $VERSION aus Stand $STAND: $ZIP"
