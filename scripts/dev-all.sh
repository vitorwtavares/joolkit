#!/bin/sh
# Local Supabase, the app and the scanner service
set -e
cd "$(dirname "$0")/.."

SCANNER_DIR="${SCANNER_DIR:-../joolkit-scanner}"
if [ ! -d "$SCANNER_DIR" ]; then
  echo "Scanner not found at $SCANNER_DIR. Use 'pnpm dev' to run without it." >&2
  exit 1
fi

supabase start

# Ctrl-C must also stop the scanner running in the background
trap 'trap - EXIT INT TERM; kill 0' EXIT INT TERM
(cd "$SCANNER_DIR" && pnpm dev) &
pnpm dev
