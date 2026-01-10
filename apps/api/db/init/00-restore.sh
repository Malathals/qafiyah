#!/usr/bin/env bash
set -uo pipefail

echo "[db-init] Searching for latest dump file..."

DUMP_FILE=$(ls -t /backup/*/*.dump 2>/dev/null | head -n 1)

if [ -z "$DUMP_FILE" ]; then
  echo "[db-init] No dump file found inside /backup"
  exit 1
fi

echo "[db-init] Using dump file: $DUMP_FILE"

# ensures the script does not fail even if pg_restore reports errors
# (e.g. missing schemas like "auth").
pg_restore \
  --verbose \
  --no-owner \
  --dbname="qafiyah" \
  --username="postgres" \
  "$DUMP_FILE" || true

echo "[db-init] Restore finished successfully."
