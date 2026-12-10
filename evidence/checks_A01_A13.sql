-- Единый файл проверок A01–A13
-- Запуск: psql -U postgres -d service_center -f evidence/checks_A01_A13.sql
SET search_path TO sc, public;

\echo '=== A01: БД и схема ==='
SELECT current_database() AS db,
       EXISTS (SELECT 1 FROM information_schema.schemata WHERE schema_name='sc') AS schema_exists;

\echo '=== A02: не менее 6 таблиц ==='
SELECT count(*) AS table_count
FROM information_schema.tables
WHERE table_schema='sc' AND table_type='BASE TABLE';

\echo '=== A03: типы ограничений ==='
SELECT constraint_type, count(*) AS cnt
FROM information_schema.table_constraints
WHERE table_schema='sc'
GROUP BY constraint_type
ORDER BY constraint_type;

\echo '=== A04: нарушения ограничений отклоняются ==='
DO $$
BEGIN
    BEGIN
        INSERT INTO sc.clients (client_id, full_name, phone)
        VALUES (1, 'Дубль', '+79990000000');
        RAISE EXCEPTION 'PK не сработал';
    EXCEPTION WHEN unique_violation THEN
        RAISE NOTICE 'A04-PK OK';
    END;
    BEGIN
        INSERT INTO sc.orders (client_id, device_id, employee_id)
        VALUES (999999, 1, 1);
        RAISE EXCEPTION 'FK не сработал';
    EXCEPTION WHEN foreign_key_violation THEN
        RAISE NOTICE 'A04-FK OK';
    END;
    BEGIN
        INSERT INTO sc.clients (full_name) VALUES ('Без телефона');
        RAISE EXCEPTION 'NOT NULL не сработал';
    EXCEPTION WHEN not_null_violation THEN
        RAISE NOTICE 'A04-NOT NULL OK';
    END;
    BEGIN
        INSERT INTO sc.services (service_name, base_price, duration_minutes)
        VALUES ('Отрицательная цена', -1, 10);
        RAISE EXCEPTION 'CHECK не сработал';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE 'A04-CHECK OK';
    END;
END $$;

\echo '=== A05: объём данных ==='
SELECT
    (SELECT count(*) FROM sc.clients)    AS clients,
    (SELECT count(*) FROM sc.devices)    AS devices,
    (SELECT count(*) FROM sc.employees)  AS employees,
    (SELECT count(*) FROM sc.services)   AS services,
    (SELECT count(*) FROM sc.orders)     AS orders,
    (SELECT count(*) FROM sc.order_items) AS order_items;

\echo '=== A06: Q01–Q10 выполняются без ошибок (запускаем 04_queries.sql) ==='
\i sql/04_queries.sql

\echo '=== A07–A08: транзакции D01–D04 ==='
\i sql/05_dml_transactions.sql

\echo '=== A09: индексы I01–I03 ==='
SELECT indexname
FROM pg_indexes
WHERE schemaname='sc'
  AND indexname IN ('idx_orders_order_date','idx_orders_status_order_date','idx_order_items_service_order')
ORDER BY indexname;

\echo '=== A10: права operator ==='
SELECT table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee='up1101_operator' AND table_schema='sc'
ORDER BY table_name, privilege_type;

\echo '=== A11: права observer (только SELECT) ==='
SELECT table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee='up1101_observer' AND table_schema='sc'
ORDER BY table_name, privilege_type;

\echo '=== A12: сверка с восстановленной БД (ручной запуск в service_center_restore) ==='
-- psql -U postgres -d service_center_restore -c "SELECT count(*) FROM sc.orders;"

\echo '=== A13: список обязательных файлов ==='
-- проверяется вручную или в CI: 8 SQL + erd + dictionary + README + plans + dump + report