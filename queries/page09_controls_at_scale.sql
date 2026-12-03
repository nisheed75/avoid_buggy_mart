-- Page 9: on big tables, run the same controls on summaries first.
-- Needs ddl/03_final_table.sql.

-- 1. Compare per day, not in total.
with s as (select order_date d, count(*) n, sum(amount) amt
           from orders where status = 'paid' group by 1),
     f as (select order_date d, count(*) n, sum(amount) amt
           from final_table group by 1)
select * from s full join f using (d)
where (s.n, s.amt) is distinct from (f.n, f.amt);
-- returns 2026-03-03: 1 row, 40.00 vs nothing

-- Drill into only the failing day with the exact key difference.
select order_id from orders where status = 'paid' and order_date = '2026-03-03'
except
select order_id from final_table where order_date = '2026-03-03';
-- returns 103

-- Without a bitmap column: a hash total. A mismatch says rows differ, not which.
select (select sum(hashtext(order_id::text)::bigint) from orders where status = 'paid') as source_hash,
       (select sum(hashtext(order_id::text)::bigint) from final_table)                   as final_hash;

-- Sample the keys: compare full rows for one hash bucket.
select order_id from orders
where status = 'paid' and abs(hashtext(order_id::text)) % 2 = 0
order by 1;
