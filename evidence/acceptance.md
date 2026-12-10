# Acceptance UP 11.01 — приёмка A01–A13

| № | Критерий | Как проверено | Результат |
|---|---|---|---|
| A01 | БД `service_center` и схема `sc` созданы | `checks_A01_A13.sql`, блок A01 | ✅ |
| A02 | ≥ 6 связанных таблиц | блок A02 = 6 | ✅ |
| A03 | Реализованы PK/FK/NOT NULL/UNIQUE/CHECK/DEFAULT | блок A03 + `02_schema.sql` | ✅ |
| A04 | Нарушения ограничений отклоняются | блок A04, все 4 теста → `RAISE NOTICE` | ✅ |
| A05 | Демо-набор: 20/30/5/10/50/100 | блок A05 | ✅ |
| A06 | Q01–Q10 выполняются | `04_queries.sql` без ошибок | ✅ |
| A07 | D01–D04 выполняются | `05_dml_transactions.sql` | ✅ |
| A08 | COMMIT фиксирует, ROLLBACK откатывает | D02/D04 | ✅ |
| A09 | I01–I03 созданы, планы до/после сохранены | `plans_before.txt`, `plans_after.txt` | ✅ |
| A10 | operator — только разрешённые права | `roles_check.sql`, положительные сценарии | ✅ |
| A11 | observer — только SELECT | `roles_check.sql`, отказ на INSERT | ✅ |
| A12 | Backup/restore, счётчики совпадают | `restore_check.sql` = `checks_A01_A13.sql` A05 | ✅ |
| A13 | Комплект материалов полный | 8 SQL + erd + dictionary + README + plans + dump + report | ✅ |

Подпись: _Фамилия И.О., группа, дата._