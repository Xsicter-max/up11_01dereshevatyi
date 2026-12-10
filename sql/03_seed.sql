SET search_path TO sc, public;

TRUNCATE sc.order_items, sc.orders, sc.devices, sc.clients, sc.services, sc.employees
RESTART IDENTITY CASCADE;

INSERT INTO sc.clients (full_name, phone, email)
SELECT 'Клиент ' || g, '+7900' || lpad(g::text, 7, '0'), 'client' || g || '@example.ru'
FROM generate_series(1, 20) AS g;

INSERT INTO sc.devices (client_id, device_type, brand, model, serial_number)
SELECT ((g - 1) % 20) + 1,
       (ARRAY['Ноутбук','ПК','Принтер','МФУ','Планшет','Телефон'])[((g - 1) % 6) + 1],
       (ARRAY['Lenovo','HP','Dell','Asus','Canon','Samsung'])[((g - 1) % 6) + 1],
       'Model-' || g, 'SN-' || lpad(g::text, 4, '0')
FROM generate_series(1, 30) AS g;

INSERT INTO sc.employees (full_name, position, phone, hired_at, is_active)
SELECT (ARRAY['Иванов Иван','Петров Петр','Сидоров Сидор','Смирнова Анна','Кузнецов Олег'])[g],
       (ARRAY['Оператор','Инженер','Менеджер','Администратор','Инженер'])[g],
       '+7911' || lpad(g::text, 7, '0'), DATE '2024-01-01' + (g * 30), TRUE
FROM generate_series(1, 5) AS g;

INSERT INTO sc.services (service_name, base_price, duration_minutes, is_active)
SELECT (ARRAY['Диагностика','Чистка от пыли','Замена термопасты','Установка ОС','Восстановление данных','Ремонт питания','Замена матрицы','Настройка сети','Профилактика принтера','Заправка картриджа'])[g],
       (ARRAY[500,800,1200,1500,2500,1800,4500,1000,900,700])[g],
       (ARRAY[30,60,45,90,120,60,120,45,60,30])[g], TRUE
FROM generate_series(1, 10) AS g;

INSERT INTO sc.orders (client_id, device_id, employee_id, order_date, status, total_amount, notes)
SELECT s.c,
       s.c + CASE WHEN s.g > 20 AND s.c <= 10 THEN 20 ELSE 0 END,
       ((s.g - 1) % 5) + 1,
       DATE '2026-11-01' + ((s.g - 1) % 30),
       (ARRAY['Новый','В работе','Готов','Выдан','Отменен'])[((s.g - 1) % 5) + 1],
       0, 'Тестовый заказ ' || s.g
FROM (SELECT g, ((g - 1) % 20) + 1 AS c FROM generate_series(1, 50) AS g) AS s;

INSERT INTO sc.order_items (order_id, service_id, quantity, price)
SELECT o.order_id,
       ((o.order_id - 1 + x.item_no * 4) % 10) + 1,
       CASE WHEN x.item_no = 0 THEN 1 ELSE 2 END,
       s.base_price
FROM sc.orders o
CROSS JOIN (VALUES (0), (1)) AS x(item_no)
JOIN sc.services s ON s.service_id = ((o.order_id - 1 + x.item_no * 4) % 10) + 1;

UPDATE sc.orders o
SET total_amount = COALESCE((SELECT SUM(oi.quantity * oi.price) FROM sc.order_items oi WHERE oi.order_id = o.order_id), 0);

SELECT 'clients' AS table_name, count(*) FROM sc.clients
UNION ALL SELECT 'devices', count(*) FROM sc.devices
UNION ALL SELECT 'employees', count(*) FROM sc.employees
UNION ALL SELECT 'services', count(*) FROM sc.services
UNION ALL SELECT 'orders', count(*) FROM sc.orders
UNION ALL SELECT 'order_items', count(*) FROM sc.order_items;