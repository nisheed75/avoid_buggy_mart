#!/usr/bin/env bash
# Create the Avoid Buggy Mart database: schema and data.
# Usage: scripts/setup.sh [dbname]    (uses your normal psql connection settings)
set -euo pipefail
DB="${1:-avoid_buggy_mart}"
cd "$(dirname "$0")/.."
createdb "$DB" 2>/dev/null || echo "database $DB already exists, reusing it"
for f in datasets/avoid_buggy_mart/ddl/*.sql; do
  psql -v ON_ERROR_STOP=1 -q -d "$DB" -f "$f"
done
echo "ready: psql -d $DB"
