# Avoid Buggy Mart dataset

A tiny shop, built to be checked by hand.

| Table | Rows | One row is |
|---|---|---|
| `customers` | 5 | one customer. `customer_id` is unique. This is the parent. |
| `orders` | 5 | one order. A status change updates the same row, so only the current status is kept. |
| `tickets` | 6 | one support ticket. A customer can have many or none. |

The edge cases are deliberate: Tom has no orders or tickets, Ines has tickets only, and Lena has a refunded order.

Load it with `scripts/setup.sh`. The files in `ddl/` run in order and are safe to run again.
