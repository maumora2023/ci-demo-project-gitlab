#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if grep -q 'app-green' nginx/upstream.conf 2>/dev/null; then
  prev="blue"
else
  prev="green"
fi
echo "[BG] Rolling back to '$prev'..."
./blue-green.sh switch "$prev"
