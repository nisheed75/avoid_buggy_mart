# Lesson 1: grain, joins, dates and controls

The queries behind the 10-page guide. Page 1 is the cover and page 10 is the interview checklist, so neither has queries.

## Run it

From the repo root:

```bash
scripts/setup.sh
scripts/run_lesson.sh lessons/01-grain-joins-dates-controls
```

`setup/final_table.sql` builds `final_table`, a copy of the paid orders with order 103 dropped on purpose. Pages 8 and 9 use it to show controls catching a missing row. `run_lesson.sh` loads it for you.

`expected/all_queries_output.txt` holds the output from a clean run. It was produced with `PGTZ=UTC`. A `date_trunc` on a date shows your session time zone, so that one column can differ.

## The queries by page

| Page | Topic | File |
|---|---|---|
| 2 | Understand the data and grain | `queries/page02_grain.sql` |
| 3 | Left join and WHERE | `queries/page03_left_join_where.sql` |
| 4 | NULLs in count, sum and lists | `queries/page04_nulls.sql` |
| 5 | Fan-out from two child tables | `queries/page05_fan_out.sql` |
| 6 | Dates and window ends | `queries/page06_dates_and_window_ends.sql` |
| 7 | Intervals in practice | `queries/page07_intervals.sql` |
| 8 | Controls: prove nothing was lost or duplicated | `queries/page08_controls.sql` |
| 9 | Controls on big tables | `queries/page09_controls_at_scale.sql` |
| 9 | Roaring bitmap version (not run) | `queries/page09b_roaring_bitmaps_NOT_RUN.sql` |

## What was and was not tested

Every query except the bitmap file was run on PostgreSQL 16 against this exact data. The bitmap example needs the `pg_roaringbitmap` extension, which was not installed when the guide was checked, so its `rb64_` function names come from the extension's documentation and are untested. Try it on your own server before relying on it.
