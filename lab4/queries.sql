create index user_id_orders_idx on orders(user_id);
create index product_name_orders_idx on orders(product_name);
create index amount_orders_idx on orders(amount);

drop index if exists user_id_orders_idx;
drop index if exists product_name_orders_idx;
drop index if exists amount_orders_idx;

delete from orders;
TRUNCATE TABLE orders;
select * from orders;

SELECT * FROM orders WHERE user_id = 123 AND
product_name IN ('Рис', 'Картофель', 'Морковь') AND amount > 50 ORDER BY
order_date;

EXPLAIN ANALYZE SELECT * FROM orders WHERE user_id = 123 AND
product_name IN ('Рис', 'Картофель', 'Морковь') AND amount > 50 ORDER BY
order_date;