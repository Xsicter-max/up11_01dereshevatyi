# УП 11.01 — Разработка, администрирование и защита баз данных

**Автор:** Иванов Иван Иванович, группа ИС-31
**Период:** 08.12.2026 – 14.12.2026
**СУБД:** PostgreSQL 15+
**БД:** `service_center`, схема `sc`

## 1. Предметная область
Сервисный центр по ремонту техники. Сущности: клиенты, устройства, сотрудники, услуги, заказы, позиции заказов. Связь M:N между заказами и услугами через `order_items`. Модель в 3НФ.

## 2. Версия СУБД
PostgreSQL 15+ (`psql --version`).

## 3. Порядок развёртывания
```bash
psql -U postgres -f sql/01_create_database.sql
psql -U postgres -d service_center -f sql/02_schema.sql
psql -U postgres -d service_center -f sql/03_seed.sql
psql -U postgres -d service_center -f sql/06_benchmark_data.sql
psql -U postgres -d service_center -f sql/07_indexes.sql
psql -U postgres -d service_center -f sql/08_roles.sql
```

## 4. Запросы
```bash
psql -U postgres -d service_center -f sql/04_queries.sql
psql -U postgres -d service_center -f sql/05_dml_transactions.sql
```

## 5. Замеры
См. `evidence/plans_before.txt` и `evidence/plans_after.txt`. Команды — в конце `sql/04_queries.sql`, выполняются вручную через `psql` с `\o`.

## 6. Роли
- `up1101_operator` — SELECT + INSERT/UPDATE по `clients, devices, orders, order_items`.
- `up1101_observer` — только SELECT.
- Пароли не публикуются.
- Негативные проверки — `evidence/roles_check.sql`.

## 7. Восстановление
```bash
pg_dump -U postgres -Fc -d service_center -f backup/database.dump
dropdb -U postgres --if-exists service_center_restore
createdb -U postgres service_center_restore
pg_restore -U postgres -d service_center_restore backup/database.dump
```