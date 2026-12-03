-- Page 7: intervals in practice.

-- Who ordered within 30 days of signing up? Half-open, on the order date.
select c.full_name
from customers c
where exists (
  select 1 from orders o
  where o.customer_id = c.customer_id
   and o.status = 'paid'
   and o.order_date >= c.signup_date
   and o.order_date
       < c.signup_date + interval '30 days')
order by c.full_name;

-- Who ordered in the last 3 days, counting back from 2026-03-08?
select c.full_name
from customers c
where exists (
  select 1 from orders o
  where o.customer_id = c.customer_id
   and o.status = 'paid'
   and o.order_date >=
       date '2026-03-08' - interval '3 days')
order by c.full_name;
