#!/bin/zsh
# Holt eine neue Version des Originals, OHNE sie zu übernehmen.
#   innotools/neue-vorlage.sh v3.4.8
# Danach: Unterschiede prüfen (siehe innotools/UPDATE.md), erst dann übernehmen.
set -euo pipefail
TAG="${1:?Version angeben, zum Beispiel v3.4.8}"
[[ "$TAG" =~ '^v[0-9]+\.[0-9]+\.[0-9]+$' ]] || { echo "✗ Unerwartete Version: $TAG" >&2; exit 1; }
cd "$(dirname "$0")/.."
[[ -z "$(git status --porcelain)" ]] || { echo "✗ Es gibt ungesicherte Änderungen." >&2; exit 1; }
START="$(git branch --show-current)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"; git checkout -q "$START"' EXIT
git clone -q --depth 1 --branch "$TAG" https://github.com/vorssaint/vorssaint-utils "$TMP/neu"
SHA="$(git -C "$TMP/neu" rev-parse HEAD)"
rm -rf "$TMP/neu/.git" "$TMP/neu/.github" "$TMP/neu/ReleaseAssets" "$TMP/neu/docs/assets" "$TMP/neu/docs/demo.gif"
git checkout -q vorlage
VORHER="$(git rev-parse HEAD)"
git ls-files -z | xargs -0 rm -f
cp -R "$TMP/neu/." .
git add -A -f
git commit -q -m "Vorlage: Vorssaint $TAG unverändert ($SHA)"
git tag -a "vorlage-$TAG" -m "Vorssaint $TAG, $SHA"
echo "✓ $TAG liegt im Zweig vorlage, übernommen ist noch nichts."
git diff --stat "$VORHER" HEAD | tail -1
echo "Prüfen mit: git diff ${VORHER:0:8} vorlage"
