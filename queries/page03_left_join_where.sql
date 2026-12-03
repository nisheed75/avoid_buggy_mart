-- Page 3: a WHERE on the child table turns a left join into an inner join.

-- A. No filter: all 5 customers appear.
select count(distinct c.customer_id) as customers_kept
from customers c
left join orders o
  on o.customer_id = c.customer_id;

-- B. Filter in ON: still all 5 customers. Tom and Ines get NULL order columns.
select count(distinct c.customer_id) as customers_kept
from customers c
left join orders o
  on o.customer_id = c.customer_id
 and o.status = 'paid';

-- C. Filter in WHERE: Tom and Ines are deleted. Only 3 customers remain.
select count(distinct c.customer_id) as customers_kept
from customers c
left join orders o
  on o.customer_id = c.customer_id
where o.status = 'paid';
