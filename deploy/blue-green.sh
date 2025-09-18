#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

cmd=${1:-help}
target=${2:-blue}

case "$cmd" in
  up)
    echo "[BG] Starting stack with '$target' active..."
    docker compose up -d
    if [ "$target" = "blue" ]; then
      cp -f nginx/upstream-blue.conf nginx/upstream.conf
    else
      cp -f nginx/upstream-green.conf nginx/upstream.conf
    fi
    docker compose restart proxy
    echo "[BG] Stack ready at http://localhost:8080"
    ;;
  switch)
    echo "[BG] Switching traffic to '$target'..."
    if [ "$target" = "blue" ]; then
      cp -f nginx/upstream-blue.conf nginx/upstream.conf
    else
      cp -f nginx/upstream-green.conf nginx/upstream.conf
    fi
    docker compose restart proxy
    echo "[BG] Switched to '$target'."
    ;;
  down)
    echo "[BG] Stopping stack..."
    docker compose down -v
    ;;
  *)
    echo "Usage:"
    echo "  $0 up [blue|green]     # levantar entorno con color activo"
    echo "  $0 switch [blue|green] # cambiar color activo"
    echo "  $0 down                # apagar y limpiar"
    ;;
esac
