SET search_path TO sc, public;

SELECT c.client_id, c.full_name, COUNT(o.order_id) AS orders_count
FROM sc.clients c LEFT JOIN sc.orders o ON o.client_id = c.client_id
GROUP BY c.client_id, c.full_name ORDER BY orders_count DESC, c.client_id;

SELECT o.order_id, o.order_date, c.full_name AS client,
       d.brand || ' ' || d.model AS device, e.full_name AS employee,
       o.status, o.total_amount
FROM sc.orders o
JOIN sc.clients c ON c.client_id = o.client_id
JOIN sc.devices d ON d.device_id = o.device_id
JOIN sc.employees e ON e.employee_id = o.employee_id
ORDER BY o.order_id;

SELECT s.service_id, s.service_name, SUM(oi.quantity) AS total_qty,
       SUM(oi.quantity * oi.price) AS revenue
FROM sc.services s JOIN sc.order_items oi ON oi.service_id = s.service_id
GROUP BY s.service_id, s.service_name ORDER BY revenue DESC;

SELECT c.client_id, c.full_name, SUM(o.total_amount) AS total_sum
FROM sc.clients c JOIN sc.orders o ON o.client_id = c.client_id
GROUP BY c.client_id, c.full_name ORDER BY total_sum DESC LIMIT 5;

SELECT status, COUNT(*) AS orders_count, SUM(total_amount) AS total_sum
FROM sc.orders GROUP BY status ORDER BY status;

SELECT e.employee_id, e.full_name, COUNT(o.order_id) AS orders_count,
       ROUND(AVG(o.total_amount), 2) AS avg_check
FROM sc.employees e LEFT JOIN sc.orders o ON o.employee_id = e.employee_id
GROUP BY e.employee_id, e.full_name ORDER BY avg_check DESC NULLS LAST;

SELECT d.device_id, d.brand, d.model, c.full_name
FROM sc.devices d
JOIN sc.clients c ON c.client_id = d.client_id
LEFT JOIN sc.orders o ON o.device_id = d.device_id
WHERE o.order_id IS NULL ORDER BY d.device_id;

SELECT s.service_id, s.service_name
FROM sc.services s LEFT JOIN sc.order_items oi ON oi.service_id = s.service_id
WHERE oi.order_item_id IS NULL ORDER BY s.service_id;

SELECT o.order_id, o.order_date, c.full_name AS client, s.service_name,
       oi.quantity, oi.price, (oi.quantity * oi.price) AS line_total
FROM sc.orders o
JOIN sc.clients c ON c.client_id = o.client_id
JOIN sc.order_items oi ON oi.order_id = o.order_id
JOIN sc.services s ON s.service_id = oi.service_id
WHERE o.order_date BETWEEN DATE '2026-11-01' AND DATE '2026-11-30'
ORDER BY o.order_id, s.service_name;

SELECT date_trunc('month', o.order_date)::date AS month,
       COUNT(DISTINCT o.order_id) AS orders_count,
       SUM(oi.quantity * oi.price) AS revenue
FROM sc.orders o JOIN sc.order_items oi ON oi.order_id = o.order_id
GROUP BY date_trunc('month', o.order_date)::date ORDER BY month;