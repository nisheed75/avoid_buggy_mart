-- Page 8: prove that your joins did not lose or duplicate data.
-- Always check against the raw source table, never a CTE you built.
-- Needs ddl/03_final_table.sql, which drops order 103 on purpose.

-- 1. Key difference: which paid orders are missing from the final table?
select order_id from orders
where status = 'paid'
except
select order_id from final_table;
-- returns 103

-- 2. Totals: sum and row count, source against final table.
select (select sum(amount) from orders where status = 'paid') as source_sum,
       (select sum(amount) from final_table)                  as final_sum,
       (select count(*) from orders where status = 'paid')    as source_rows,
       (select count(*) from final_table)                     as final_rows;

-- 3. Grain: the final table must hold one row per order_id. No rows back means no duplicates.
select order_id, count(*) from final_table group by 1 having count(*) > 1;
