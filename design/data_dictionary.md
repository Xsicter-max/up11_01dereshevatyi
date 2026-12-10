# Словарь данных — сервисный центр

## clients — клиенты сервисного центра
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| client_id | SERIAL | PK | Уникальный идентификатор клиента |
| full_name | VARCHAR(120) | NOT NULL | ФИО клиента |
| phone | VARCHAR(20) | NOT NULL, UNIQUE, CHECK | Телефон в формате `+7...` |
| email | VARCHAR(100) | UNIQUE | Электронная почта |
| created_at | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата регистрации |

## devices — устройства клиентов
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| device_id | SERIAL | PK | Идентификатор устройства |
| client_id | INTEGER | FK → clients, NOT NULL, ON DELETE CASCADE | Владелец |
| device_type | VARCHAR(30) | NOT NULL, CHECK | Тип: Ноутбук/ПК/Принтер/МФУ/Планшет/Телефон |
| brand | VARCHAR(50) | NOT NULL | Производитель |
| model | VARCHAR(50) | NOT NULL | Модель |
| serial_number | VARCHAR(50) | NOT NULL, UNIQUE | Серийный номер |
| created_at | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата добавления |

Составной UNIQUE `(device_id, client_id)` — для составного FK из `orders`.

## employees — сотрудники
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| employee_id | SERIAL | PK | Идентификатор |
| full_name | VARCHAR(120) | NOT NULL | ФИО |
| position | VARCHAR(30) | NOT NULL, CHECK | Должность |
| phone | VARCHAR(20) | UNIQUE | Телефон |
| hired_at | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата приёма |
| is_active | BOOLEAN | NOT NULL, DEFAULT TRUE | Работает ли сейчас |

## services — услуги сервисного центра
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| service_id | SERIAL | PK | Идентификатор услуги |
| service_name | VARCHAR(100) | NOT NULL, UNIQUE | Название |
| base_price | NUMERIC(10,2) | NOT NULL, CHECK ≥ 0 | Базовая цена, ₽ |
| duration_minutes | INTEGER | NOT NULL, CHECK > 0 | Длительность, мин |
| is_active | BOOLEAN | NOT NULL, DEFAULT TRUE | Доступна ли услуга |

## orders — заказы
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| order_id | SERIAL | PK | Номер заказа |
| client_id | INTEGER | FK → clients, NOT NULL | Клиент |
| device_id | INTEGER | FK → devices, NOT NULL | Устройство |
| employee_id | INTEGER | FK → employees, NOT NULL, ON DELETE RESTRICT | Исполнитель |
| order_date | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата оформления |
| status | VARCHAR(20) | NOT NULL, DEFAULT 'Новый', CHECK | Статус заказа |
| total_amount | NUMERIC(12,2) | NOT NULL, DEFAULT 0, CHECK ≥ 0 | Итоговая сумма, ₽ |
| notes | TEXT | — | Комментарий |
| created_at | TIMESTAMPTZ | NOT NULL, DEFAULT now() | Техническая метка |

Составной FK `(device_id, client_id) → devices(device_id, client_id)` — заказ только на устройство своего владельца.

## order_items — позиции заказа
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| order_item_id | SERIAL | PK | Идентификатор позиции |
| order_id | INTEGER | FK → orders, NOT NULL, ON DELETE CASCADE | Заказ |
| service_id | INTEGER | FK → services, NOT NULL, ON DELETE RESTRICT | Услуга |
| quantity | INTEGER | NOT NULL, DEFAULT 1, CHECK > 0 | Количество |
| price | NUMERIC(10,2) | NOT NULL, CHECK ≥ 0 | Цена на момент оформления |

UNIQUE `(order_id, service_id)` — одна услуга в заказе встречается один раз (количество — в `quantity`).

## Нормализация

- **1НФ**: все атрибуты атомарны, нет повторяющихся групп.
- **2НФ**: все неключевые поля зависят от полного PK (все PK — суррогатные, составных PK нет).
- **3НФ**: транзитивных зависимостей нет — `price` в `order_items` фиксируется на момент заказа (это осознанное решение для истории, не нарушение 3НФ: цена заказа — отдельный факт).