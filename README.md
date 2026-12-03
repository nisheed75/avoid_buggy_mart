# SQL cheat sheet: grain, joins, dates and controls

The queries and database setup behind the 10-page SQL cheat sheet for people starting in data engineering. One small dataset runs through every page: 5 customers, their orders and their tickets. You can check every result by hand.

## What you need

- PostgreSQL 16 (the version everything was run on)
- `psql` on your path

## Set it up

```bash
git clone <this repo>
cd sql-cheat-sheet
scripts/setup.sh
```

This creates a database called `sqlcheatsheet` and runs the three files in `ddl/` in order:

| File | What it does |
|---|---|
| `ddl/01_schema.sql` | Creates `customers`, `orders` and `tickets`. Safe to run again. |
| `ddl/02_seed.sql` | Loads 5 customers, 5 orders and 6 tickets. |
| `ddl/03_final_table.sql` | Builds `final_table`, a copy of the paid orders with order 103 dropped on purpose. Pages 8 and 9 use it to show controls catching a missing row. |

To use a different database name, pass it: `scripts/setup.sh mydb`. If your server needs a host, port or user, set the usual `PGHOST`, `PGPORT` and `PGUSER` variables first.

## Run the queries

Run one page:

```bash
psql -d sqlcheatsheet -f queries/page05_fan_out.sql
```

Or run all of them:

```bash
scripts/run_all.sh
```

`expected/all_queries_output.txt` holds the output from a clean run, so you can compare. It was produced with `PGTZ=UTC`. A `date_trunc` on a date shows your session time zone, so that one column can differ.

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

Page 1 is the cover and page 10 is the interview checklist, so neither has queries.

## How to learn from it

1. Read a page of the sheet and say what you expect each query to return before you run it.
2. Run the file and compare. Where you were wrong, work out why.
3. Change the data. Add an order for Tom, or delete a ticket, and see which results move.

## What was and was not tested

Every query except the bitmap file was run on PostgreSQL 16 against this exact data. The bitmap example needs the `pg_roaringbitmap` extension, which was not installed when the sheet was checked, so its `rb64_` function names come from the extension's documentation and are untested. Try it on your own server before relying on it.

## Author

Nisheed Rama, linkedin.com/in/productanddata
