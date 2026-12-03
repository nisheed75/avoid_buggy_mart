-- "final_table" stands in for the finished table you are checking on pages 8 and 9.
-- It is built from the paid orders with order 103 dropped on purpose,
-- so the controls have something to catch.
create table final_table as
select order_id, customer_id, amount, order_date
from orders
where status = 'paid'
  and order_id <> 103;
