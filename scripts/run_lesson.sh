#!/usr/bin/env bash
# Run one lesson: its setup files, then every query file, printing the results.
# Usage: scripts/run_lesson.sh <lesson-folder> [dbname]
# Example: scripts/run_lesson.sh lessons/01-grain-joins-dates-controls
set -euo pipefail
LESSON="${1:?usage: scripts/run_lesson.sh <lesson-folder> [dbname]}"
DB="${2:-avoid_buggy_mart}"
cd "$(dirname "$0")/.."
for f in "$LESSON"/setup/*.sql; do
  [ -e "$f" ] && psql -v ON_ERROR_STOP=1 -q -d "$DB" -f "$f"
done
for f in "$LESSON"/queries/page*.sql; do
  case "$f" in *NOT_RUN*) continue;; esac
  echo "=== $f"
  psql -v ON_ERROR_STOP=1 -d "$DB" -f "$f"
done
