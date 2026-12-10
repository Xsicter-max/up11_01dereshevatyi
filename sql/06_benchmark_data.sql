SET search_path TO sc, public;

INSERT INTO sc.orders (client_id, device_id, employee_id, order_date, status, total_amount, notes)
SELECT s.c,
       s.c + CASE WHEN s.g > 20 AND s.c <= 10 THEN 20 ELSE 0 END,
       ((s.g - 1) % 5) + 1,
       DATE '2026-01-01' + ((s.g - 1) % 300),
       (ARRAY['Новый','В работе','Готов','Выдан','Отменен'])[((s.g - 1) % 5) + 1],
       ((s.g % 100) + 1) * 500,
       'Нагрузочный заказ ' || s.g
FROM (SELECT g, ((g - 1) % 20) + 1 AS c FROM generate_series(51, 10000) AS g) AS s;

ANALYZE sc.orders;
ANALYZE sc.order_items;

SELECT count(*) AS orders_total FROM sc.orders;