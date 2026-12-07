#!/usr/bin/env bash
# Pulls the public map files from the Apps Script web app and writes them into site/.
# Runs on a GitHub server, which has no Google sign-in, so the multi-account
# error that phones hit on script.google.com never applies here (ticket 24).
# If any file looks wrong (an error page, or too small), the script stops and the
# last good copy stays live on GitHub Pages.
set -euo pipefail
EXEC="${EXEC_URL:?set EXEC_URL}"
OUT="${1:-site}"
mkdir -p "$OUT"
cp -R static/. "$OUT"/

get() {  # url  file  smallest-ok-size  first-text-it-must-start-with
  local url="$1" file="$OUT/$2" min="$3" start="$4"
  curl -fsSL --retry 3 --retry-delay 5 -A "aia-locations-map-publisher" "$url" -o "$file"
  local size; size=$(wc -c < "$file")
  if [ "$size" -lt "$min" ]; then echo "::error::$2 is only $size bytes (expected $min+). Keeping the last good copy."; exit 1; fi
  if ! head -c 40 "$file" | grep -qF "$start"; then echo "::error::$2 does not look like the map script. Keeping the last good copy."; head -c 300 "$file"; exit 1; fi
  echo "$2: $size bytes"
}

get "$EXEC"                       map.js            50000  "(function aiaPublicMap_"
get "$EXEC?test=1"                map-test.js       50000  "(function aiaPublicMap_"
get "$EXEC?cities=1"              places.js         100000 "window.aiaMapPlaces_"
get "$EXEC?colleges=1"            colleges.js       50000  "window.aiaMapColleges_"
get "$EXEC?colleges=1&test=1"     colleges-test.js  50000  "window.aiaMapColleges_"
date -u +"%Y-%m-%dT%H:%M:%SZ" > "$OUT/updated.txt"
