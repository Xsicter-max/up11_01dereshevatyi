# УП 11.01 — Разработка, администрирование и защита баз данных

**Предметная область:** сервисный центр (приём и ремонт техники).  
**СУБД:** PostgreSQL 15+.  
**Схема:** `sc`. **БД:** `service_center`.

## Возможности

- 6 связанных таблиц в 3НФ: `clients`, `devices`, `employees`, `services`, `orders`, `order_items`.
- Полный набор ограничений: PK, FK (включая составной), NOT NULL, UNIQUE, CHECK, DEFAULT.
- 10 аналитических SQL-запросов (Q01–Q10).
- 4 сценария DML с транзакциями (D01–D04).
- Нагрузочный набор до 10 000+ заказов.
- 3 индекса (включая составной) с сравнением планов `EXPLAIN (ANALYZE, BUFFERS)`.
- Роли `up1101_operator` и `up1101_observer` с матрицей прав.
- Резервное копирование и восстановление через `pg_dump` / `pg_restore`.

## ER-диаграмма

См. [`design/erd.md`](design/erd.md) (Mermaid) и `design/erd.png`.

## Состав

```
sql/01_create_database.sql      — создание БД и схемы
sql/02_schema.sql               — таблицы и ограничения
sql/03_seed.sql                 — демо-данные (20/30/5/10/50/100)
sql/04_queries.sql              — Q01–Q10
sql/05_dml_transactions.sql     — D01–D04
sql/06_benchmark_data.sql       — нагрузка до 10 000 заказов
sql/07_indexes.sql              — индексы I01–I03
sql/08_roles.sql                — роли и права
design/erd.md                   — ER-диаграмма
design/data_dictionary.md       — словарь данных
evidence/acceptance.md          — карта приёмки A01–A13
evidence/checks_A01_A13.sql     — SQL-проверки критериев
evidence/plans_before.txt       — планы до индексов
evidence/plans_after.txt        — планы после
backup/database.dump            — резервная копия
report/report.md                — отчёт по методичке
```

## Запуск

```bash
createdb -U postgres service_center       # либо через 01_create_database.sql
psql -U postgres -d service_center -f sql/02_schema.sql
psql -U postgres -d service_center -f sql/03_seed.sql
psql -U postgres -d service_center -f sql/04_queries.sql
psql -U postgres -d service_center -f sql/05_dml_transactions.sql
psql -U postgres -d service_center -f sql/06_benchmark_data.sql
# сохранить планы «до» (см. evidence/plans_before.txt — команды в шапке)
psql -U postgres -d service_center -f sql/07_indexes.sql
# сохранить планы «после»
psql -U postgres -d service_center -f sql/08_roles.sql
psql -U postgres -d service_center -f evidence/checks_A01_A13.sql
```

## Резервное копирование

```bash
pg_dump -U postgres -Fc -d service_center -f backup/database.dump
createdb -U postgres service_center_restore
pg_restore -U postgres -d service_center_restore backup/database.dump
```

## Автор

_Фамилия И.О., группа, УП 11.01, декабрь 2026._