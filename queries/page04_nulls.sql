-- Page 4: NULL changes what counts.

-- 1. count(*) vs count(col). Tom gets count_star 1 and count_col 0.
select c.full_name, count(*) as count_star, count(o.order_id) as count_col
from customers c
left join orders o
  on o.customer_id = c.customer_id
 and o.status = 'paid'
group by c.customer_id, c.full_name
order by c.customer_id;

-- 2. A sum of nothing is NULL. coalesce turns it into 0.
select c.full_name, sum(o.amount) as raw_sum,
  coalesce(sum(o.amount), 0) as paid_sum
from customers c
left join orders o
  on o.customer_id = c.customer_id
 and o.status = 'paid'
group by c.customer_id, c.full_name
order by c.customer_id;

-- 3. Lists carry the NULL too: array_agg gives {NULL} for Tom and Ines.
select c.full_name,
  array_agg(o.order_id) as raw_list,
  coalesce(array_agg(o.order_id) filter (where o.order_id is not null), '{}') as clean_list
from customers c
left join orders o
  on o.customer_id = c.customer_id
 and o.status = 'paid'
group by c.customer_id, c.full_name
order by c.customer_id;
