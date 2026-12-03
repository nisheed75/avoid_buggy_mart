# Avoid Buggy Mart

SQL that runs fine and gives the wrong answer. Learn to catch it.

Avoid Buggy Mart is a small invented shop. Its customers buy things and open support tickets, and its data is small enough that you can check every result by hand. You learn SQL by running real queries against it, then checking that the numbers are right.

Built for people starting in data engineering. It starts small and will grow: more tables, more data, harder problems.

## Install PostgreSQL

You need PostgreSQL 16 running locally, with `psql`, `createdb` and a database user who can create databases. Pick your system below, then check the install. For other systems or more detail, see the official [PostgreSQL download and install guide](https://www.postgresql.org/download/).

**macOS (Homebrew)**

```bash
brew install postgresql@16
brew services start postgresql@16
echo 'export PATH="$(brew --prefix postgresql@16)/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

Homebrew creates a database user with your login name, so nothing else is needed.

**Ubuntu or Debian**

```bash
sudo apt update
sudo apt install postgresql-16
sudo -u postgres createuser --superuser "$USER"
```

If `postgresql-16` isn't found, your release ships an older version. Add the official PostgreSQL apt repository first ([instructions](https://www.postgresql.org/download/linux/ubuntu/)), then rerun the install.

**Windows**

The scripts are bash, so use WSL: install Ubuntu from the Microsoft Store, open it, and follow the Ubuntu steps above.

**Check it works**

```bash
psql --version
psql -d postgres -c 'select version();'
```

Both should mention PostgreSQL 16. If the second one fails with a connection error, the server isn't running. If it fails with "role does not exist", the database user step was missed.

## Start here

```bash
git clone <this repo>
cd avoid-buggy-mart
scripts/setup.sh
scripts/run_lesson.sh lessons/01-grain-joins-dates-controls
```

This needs PostgreSQL installed first (see above). If your server needs a host, port or user, set the usual `PGHOST`, `PGPORT` and `PGUSER` variables first.

## What is in the repo

| Folder | What it holds |
|---|---|
| `datasets/avoid_buggy_mart/` | The shop's tables and data. `ddl/` creates the schema and loads the rows. |
| `lessons/` | One folder per lesson, each with its own queries, setup and expected output. |
| `scripts/` | `setup.sh` builds the database. `run_lesson.sh` runs a lesson. |

## Lessons

| # | Lesson | Covers |
|---|---|---|
| 1 | [Grain, joins, dates and controls](lessons/01-grain-joins-dates-controls/) | Grain, left join and WHERE, NULLs, fan-out, dates, intervals, controls |

More lessons will be added here.

## The dataset

Five customers, five orders and six tickets, on purpose. Tom has no orders or tickets, Ines has tickets only, and Lena has a refunded order. Those three cases are where most quiet bugs hide.

```
customers (customer_id, full_name, signup_date)
orders    (order_id, customer_id, amount, status, order_date)
tickets   (ticket_id, customer_id, opened_at)
```

One parent, two children. Orders and tickets both belong to a customer, and they are unrelated to each other.

## How to learn from it

1. Read the lesson and say what you expect each query to return before you run it.
2. Run it and compare. Where you were wrong, work out why.
3. Change the data. Add an order for Tom, or delete a ticket, and see which results move.

## Author

Nisheed Rama, linkedin.com/in/productanddata
