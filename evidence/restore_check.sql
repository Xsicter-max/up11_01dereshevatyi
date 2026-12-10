-- Запускать в восстановленной БД:
-- psql -U postgres -d service_center_restore -f evidence/restore_check.sql
SET search_path TO sc, public;
SELECT 'clients'    AS t, count(*) FROM sc.clients
UNION ALL SELECT 'devices',    count(*) FROM sc.devices
UNION ALL SELECT 'employees',  count(*) FROM sc.employees
UNION ALL SELECT 'services',   count(*) FROM sc.services
UNION ALL SELECT 'orders',     count(*) FROM sc.orders
UNION ALL SELECT 'order_items',count(*) FROM sc.order_items
UNION ALL SELECT 'indexes',    count(*) FROM pg_indexes WHERE schemaname='sc'
UNION ALL SELECT 'constraints',count(*) FROM information_schema.table_constraints
                                 WHERE table_schema='sc';