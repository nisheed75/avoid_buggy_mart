-- Page 5: two child tables on one parent multiply each other.

-- WRONG: join both children, then sum. Maya's paid total comes back as 90.00
-- and her ticket count as 6. The true values are 30.00 and 3.
select sum(o.amount) paid,
  count(t.ticket_id) n_tickets
from customers c
left join orders o
  on o.customer_id = c.customer_id
 and o.status = 'paid'
left join tickets t
  on t.customer_id = c.customer_id
where c.customer_id = 1;

-- The multiplied rows, so you can see them: 6 rows where Maya has 2 orders.
select o.order_id, o.amount, t.ticket_id
from customers c
left join orders o
  on o.customer_id = c.customer_id
 and o.status = 'paid'
left join tickets t
  on t.customer_id = c.customer_id
where c.customer_id = 1
order by o.order_id, t.ticket_id;

-- RIGHT: roll each child up to one row per customer first, then join.
with o as (select customer_id,
  count(*) n_orders, sum(amount) paid
  from orders where status = 'paid'
  group by 1),
t as (select customer_id, count(*) n_tickets
  from tickets group by 1)
select c.full_name,
  coalesce(o.n_orders, 0) n_orders,
  coalesce(o.paid, 0) paid,
  coalesce(t.n_tickets, 0) n_tickets
from customers c
left join o using (customer_id)
left join t using (customer_id)
order by c.customer_id;
