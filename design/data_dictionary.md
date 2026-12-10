# Словарь данных

## clients
| Поле | Тип | Ограничение |
|---|---|---|
| client_id | SERIAL | PK |
| full_name | VARCHAR(120) | NOT NULL |
| phone | VARCHAR(20) | NOT NULL, UNIQUE, CHECK |
| email | VARCHAR(100) | UNIQUE |
| created_at | DATE | NOT NULL, DEFAULT CURRENT_DATE |

## devices
| Поле | Тип | Ограничение |
|---|---|---|
| device_id | SERIAL | PK |
| client_id | INTEGER | FK → clients, ON DELETE CASCADE |
| device_type | VARCHAR(30) | NOT NULL, CHECK |
| brand | VARCHAR(50) | NOT NULL |
| model | VARCHAR(50) | NOT NULL |
| serial_number | VARCHAR(50) | NOT NULL, UNIQUE |
| created_at | DATE | NOT NULL, DEFAULT CURRENT_DATE |

## employees
| Поле | Тип | Ограничение |
|---|---|---|
| employee_id | SERIAL | PK |
| full_name | VARCHAR(120) | NOT NULL |
| position | VARCHAR(30) | NOT NULL, CHECK |
| phone | VARCHAR(20) | UNIQUE |
| hired_at | DATE | NOT NULL, DEFAULT CURRENT_DATE |
| is_active | BOOLEAN | NOT NULL, DEFAULT TRUE |

## services
| Поле | Тип | Ограничение |
|---|---|---|
| service_id | SERIAL | PK |
| service_name | VARCHAR(100) | NOT NULL, UNIQUE |
| base_price | NUMERIC(10,2) | NOT NULL, CHECK ≥ 0 |
| duration_minutes | INTEGER | NOT NULL, CHECK > 0 |
| is_active | BOOLEAN | NOT NULL, DEFAULT TRUE |

## orders
| Поле | Тип | Ограничение |
|---|---|---|
| order_id | SERIAL | PK |
| client_id | INTEGER | FK → clients, NOT NULL |
| device_id | INTEGER | FK → devices, NOT NULL |
| employee_id | INTEGER | FK → employees, ON DELETE RESTRICT |
| order_date | DATE | NOT NULL, DEFAULT CURRENT_DATE |
| status | VARCHAR(20) | NOT NULL, DEFAULT 'Новый', CHECK |
| total_amount | NUMERIC(12,2) | NOT NULL, DEFAULT 0, CHECK ≥ 0 |
| notes | TEXT | — |
| created_at | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

## order_items
| Поле | Тип | Ограничение |
|---|---|---|
| order_item_id | SERIAL | PK |
| order_id | INTEGER | FK → orders, ON DELETE CASCADE |
| service_id | INTEGER | FK → services, ON DELETE RESTRICT |
| quantity | INTEGER | NOT NULL, DEFAULT 1, CHECK > 0 |
| price | NUMERIC(10,2) | NOT NULL, CHECK ≥ 0 |