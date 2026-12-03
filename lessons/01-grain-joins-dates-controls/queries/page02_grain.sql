-- Page 2: state the grain of your result before you write anything.
-- Grain here: one row per customer who has orders.
select customer_id, count(*) as n_orders   -- grain: one row per customer
from orders
group by customer_id                       -- the key, never full_name
order by n_orders desc, customer_id;       -- key last: stable ties
