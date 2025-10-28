drop table if exists orders;
create table orders (
  order_id serial primary key,
  user_id integer,
  product_name character varying(100),
  amount numeric (10, 2),
  order_date date
);

create index user_id_orders_idx on orders(user_id);
create index product_name_orders_idx on orders(product_name);
create index amount_orders_idx on orders(amount);