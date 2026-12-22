#!/bin/zsh
# Bricht den Bau ab, sobald ein Programm in der App Internet-Bausteine von macOS benutzt.
# Aufruf: pruefe-offline.sh <App>
set -euo pipefail
APP="$1"
VERBOTEN='NSURLSession|NSURLConnection|NSURLDownload|NSMutableURLRequest|NSURLRequest|URLRequestV|URLSession|_nw_|s7Network|NWPath|CFHTTP|CFReadStreamCreateForHTTP|CFSocket|CFStreamCreatePairWith|CFHost|WKWebView|DNSService|NSNetService|_getaddrinfo|_gethostby|_socket$|_connect$|_connectx$|_sendto$|_sendmsg$|_res_9_'
ADRESSEN='screenshots\.vorssaint\.com|screenshots\.innotools|raw\.githubusercontent\.com/(vorssaint|innotools)|innotools\.com|/innotools|speed\.cloudflare\.com|api\.github\.com'
fehler=0; anzahl=0
while IFS= read -r datei; do
    /usr/bin/file -b "$datei" | grep -q 'Mach-O' || continue
    anzahl=$((anzahl + 1))
    treffer="$(xcrun dyld_info -imports "$datei" | awk '{for(i=1;i<=NF;i++) if($i ~ /^[_$]/) print $i}' | grep -E "$VERBOTEN" || true)"
    [[ -n "$treffer" ]] && { echo "✗ Internet-Baustein in ${datei#$APP/}:"; echo "$treffer"; fehler=1; }
    adressen="$(/usr/bin/strings -a "$datei" | grep -E "$ADRESSEN" || true)"
    [[ -n "$adressen" ]] && { echo "✗ Serveradresse in ${datei#$APP/}:"; echo "$adressen"; fehler=1; }
done < <(find "$APP" -type f)
(( anzahl >= 4 )) || { echo "✗ Nur $anzahl Programme gefunden, erwartet mindestens 4"; exit 1; }
(( fehler )) && exit 1
echo "✓ $anzahl Programme geprüft: keine Internet-Bausteine"
