#!/usr/bin/env bash
# Run every query file against the database and print the results.
# Usage: scripts/run_all.sh [dbname]
set -euo pipefail
DB="${1:-sqlcheatsheet}"
cd "$(dirname "$0")/.."
for f in queries/page*.sql; do
  case "$f" in *NOT_RUN*) continue;; esac
  echo "=== $f"
  psql -v ON_ERROR_STOP=1 -d "$DB" -f "$f"
done
