#!/usr/bin/env bash
# Create the database and load the schema, data and final_table.
# Usage: scripts/setup.sh [dbname]    (uses your normal psql connection settings)
set -euo pipefail
DB="${1:-sqlcheatsheet}"
cd "$(dirname "$0")/.."
createdb "$DB" 2>/dev/null || echo "database $DB already exists, reusing it"
for f in ddl/01_schema.sql ddl/02_seed.sql ddl/03_final_table.sql; do
  psql -v ON_ERROR_STOP=1 -q -d "$DB" -f "$f"
done
echo "ready: psql -d $DB"
