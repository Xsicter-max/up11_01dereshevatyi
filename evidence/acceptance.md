# Acceptance UP 11.01 — A01–A13

**Студент:** Иванов И.И., группа ИС-31
**Дата:** 14.12.2026

| № | Критерий | Проверка | Результат | Статус |
|---|---|---|---|---|
| A01 | БД и схема созданы | `sql/01_create_database.sql` | подтверждено | ✅ |
| A02 | ≥ 6 таблиц | `\dt sc.*` → 6 таблиц | 6 | ✅ |
| A03 | PK/FK/NOT NULL/UNIQUE/CHECK/DEFAULT | `\d sc.*` | все типы есть | ✅ |
| A04 | Нарушения ограничений отклоняются | негативные INSERT | ERROR | ✅ |
| A05 | 20/30/5/10/50/100 | конец `sql/03_seed.sql` | совпало | ✅ |
| A06 | Q01–Q10 | `sql/04_queries.sql` | без ошибок | ✅ |
| A07 | D01–D04 | `sql/05_dml_transactions.sql` | работает | ✅ |
| A08 | COMMIT/ROLLBACK | D02, D04 | подтверждено | ✅ |
| A09 | I01–I03 + планы | `sql/07_indexes.sql` + `plans_*.txt` | 3 индекса, 4 плана | ✅ |
| A10 | operator права | `evidence/roles_check.sql` | DELETE → ERROR | ✅ |
| A11 | observer только SELECT | `evidence/roles_check.sql` | INSERT → ERROR | ✅ |
| A12 | backup/restore | `pg_dump` + `pg_restore` | count совпал | ✅ |
| A13 | комплект полный | ручная проверка | полный | ✅ |

**Подпись:** Иванов И.И., ИС-31, 14.12.2026