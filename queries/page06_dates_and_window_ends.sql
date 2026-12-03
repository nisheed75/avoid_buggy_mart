-- Page 6: check the sign, the window ends and the type.

-- The sign and the type
select
  (date '2026-03-10' - date '2026-03-01')                                  as date_minus_date,        -- integer: 9
  (timestamp '2026-03-10 06:00' - timestamp '2026-03-01 00:00')            as timestamp_minus_timestamp, -- interval
  (date '2026-01-31' + interval '1 month')                                 as jan31_plus_1_month,     -- a timestamp, not a date
  date_trunc('month', date '2026-03-15')                                   as trunc_returns_timestamptz, -- a date goes in, a timestamp with time zone comes out
  date_trunc('month', date '2026-03-15')::date                             as trunc_cast_to_date,
  (date '2026-03-01' - date '2026-03-10')                                  as reversed_sign;          -- -9

-- BETWEEN includes both ends. Same week, different answers.
select count(*) as between_mar_1_and_7
from orders
where order_date
  between '2026-03-01'
      and '2026-03-07';

select count(*) as between_mar_1_and_6
from orders
where order_date
  between '2026-03-01'
      and '2026-03-06';

-- Half-open window: start is in, end is out. Same 5 orders as BETWEEN the 1st and the 7th.
select count(*) as half_open_mar_1_to_8
from orders
where order_date >= '2026-03-01'   -- start is in
  and order_date <  '2026-03-08';  -- end is out
