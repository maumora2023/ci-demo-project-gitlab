#!/usr/bin/env bash
set -euo pipefail
base_url=${BASE_URL:-http://localhost:8080}
echo "[AT] Hitting ${base_url} ..."
page=$(curl -sS "${base_url}/")
echo "$page" | grep -E 'Version (BLUE|GREEN)' >/dev/null
color=$(echo "$page" | sed -n 's:.*Version \([A-Z]*\).*:\1:p')
test -n "$color" || color="UNKNOWN"
echo "[AT] OK - Active color: ${color}"
