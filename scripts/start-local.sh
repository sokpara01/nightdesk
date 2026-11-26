#!/usr/bin/env bash
# Local offline Night Desk for this machine (no Docker).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PORT="${NIGHTDESK_PORT:-18787}"
LAKE="${NIGHTDESK_LAKE:-/tmp/nightdesk-lake}"
cd "$ROOT"
# Drop stale listeners on this port (uv/python nightdesk only).
if command -v fuser >/dev/null 2>&1; then
  fuser -k "${PORT}/tcp" 2>/dev/null || true
fi
exec uv run nightdesk --offline --port "$PORT" --lake "$LAKE" "$@"
