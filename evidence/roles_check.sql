-- Проверка прав ролей. Запуск: psql -U postgres -d service_center -f evidence/roles_check.sql
SET search_path TO sc, public;

\echo '--- оператор: SELECT разрешён ---'
SET ROLE up1101_operator;
SELECT count(*) FROM sc.orders;

\echo '--- оператор: INSERT в orders разрешён ---'
INSERT INTO sc.orders (client_id, device_id, employee_id, order_date, status, total_amount, notes)
VALUES (1, 1, 1, CURRENT_DATE, 'Новый', 0, 'role test')
RETURNING order_id \gset
DELETE FROM sc.orders WHERE notes = 'role test'; -- ОЖИДАЕМ ОТКАЗ
RESET ROLE;

\echo '--- оператор: DELETE запрещён ---'
SET ROLE up1101_operator;
DELETE FROM sc.orders WHERE order_id = 1;  -- ОЖИДАЕМ ОТКАЗ
RESET ROLE;

\echo '--- оператор: запись в employees запрещена ---'
SET ROLE up1101_operator;
UPDATE sc.employees SET is_active = FALSE WHERE employee_id = 1;  -- ОЖИДАЕМ ОТКАЗ
RESET ROLE;

\echo '--- наблюдатель: SELECT разрешён ---'
SET ROLE up1101_observer;
SELECT count(*) FROM sc.orders;

\echo '--- наблюдатель: INSERT запрещён ---'
INSERT INTO sc.clients (full_name, phone) VALUES ('x', '+79990000001'); -- ОЖИДАЕМ ОТКАЗ
RESET ROLE;