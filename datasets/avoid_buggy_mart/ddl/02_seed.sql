-- Avoid Buggy Mart data: 5 customers, 5 orders, 6 tickets.
-- Tom has no orders or tickets. Ines has tickets only. Lena has a refunded order.
insert into customers values
  (1, 'Maya', '2026-01-31'),
  (2, 'Omar', '2026-02-10'),
  (3, 'Lena', '2026-02-15'),
  (4, 'Tom',  '2026-03-01'),
  (5, 'Ines', '2026-03-02');

insert into orders values
  (101, 1, 10.00, 'paid',     '2026-03-01'),
  (102, 1, 20.00, 'paid',     '2026-03-07'),
  (103, 2, 40.00, 'paid',     '2026-03-03'),
  (104, 3, 15.00, 'paid',     '2026-03-04'),
  (105, 3, 15.00, 'refunded', '2026-03-05');

insert into tickets values
  (201, 1, '2026-03-02 09:00'),
  (202, 1, '2026-03-03 10:00'),
  (203, 1, '2026-03-04 11:00'),
  (204, 2, '2026-03-05 12:00'),
  (205, 5, '2026-03-06 13:00'),
  (206, 5, '2026-03-07 14:00');
