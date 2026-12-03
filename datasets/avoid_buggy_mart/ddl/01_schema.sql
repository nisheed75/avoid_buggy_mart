-- Avoid Buggy Mart: one parent (customers), two children (orders, tickets).
-- Runs on PostgreSQL 16. Safe to run again: it drops and recreates the tables.
drop table if exists final_table cascade; -- also built by the lesson setup
drop table if exists tickets cascade;
drop table if exists orders cascade;
drop table if exists customers cascade;

create table customers (
  customer_id  int primary key,
  full_name    text,
  signup_date  date
);

create table orders (
  order_id     int primary key,
  customer_id  int references customers (customer_id),
  amount       numeric(10,2),
  status       text,
  order_date   date
);

create table tickets (
  ticket_id    int primary key,
  customer_id  int references customers (customer_id),
  opened_at    timestamp
);
