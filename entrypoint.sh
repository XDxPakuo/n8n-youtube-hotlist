#!/bin/sh
set -e

echo "[entrypoint] Importing workflows from /workflows (if present)..."
if [ -d "/workflows" ]; then
  n8n import:workflow --input=/workflows --separate --force || true
fi

echo "[entrypoint] Starting n8n..."
exec n8n start
