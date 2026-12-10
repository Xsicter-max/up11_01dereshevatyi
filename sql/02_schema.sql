SET search_path TO sc, public;

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS services CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS devices CASCADE;
DROP TABLE IF EXISTS clients CASCADE;

CREATE TABLE clients (
    client_id   SERIAL PRIMARY KEY,
    full_name   VARCHAR(120) NOT NULL,
    phone       VARCHAR(20) NOT NULL UNIQUE,
    email       VARCHAR(100) UNIQUE,
    created_at  DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_clients_phone CHECK (phone ~ '^[0-9+() -]{7,20}$')
);

CREATE TABLE devices (
    device_id     SERIAL PRIMARY KEY,
    client_id     INTEGER NOT NULL REFERENCES clients(client_id) ON DELETE CASCADE,
    device_type   VARCHAR(30) NOT NULL
                  CHECK (device_type IN ('Ноутбук','ПК','Принтер','МФУ','Планшет','Телефон')),
    brand         VARCHAR(50) NOT NULL,
    model         VARCHAR(50) NOT NULL,
    serial_number VARCHAR(50) NOT NULL UNIQUE,
    created_at    DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (device_id, client_id)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name   VARCHAR(120) NOT NULL,
    position    VARCHAR(30) NOT NULL
                CHECK (position IN ('Оператор','Инженер','Менеджер','Администратор')),
    phone       VARCHAR(20) UNIQUE,
    hired_at    DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active   BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE services (
    service_id       SERIAL PRIMARY KEY,
    service_name     VARCHAR(100) NOT NULL UNIQUE,
    base_price       NUMERIC(10,2) NOT NULL CHECK (base_price >= 0),
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
    is_active        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE orders (
    order_id     SERIAL PRIMARY KEY,
    client_id    INTEGER NOT NULL,
    device_id    INTEGER NOT NULL,
    employee_id  INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    status       VARCHAR(20) NOT NULL DEFAULT 'Новый'
                 CHECK (status IN ('Новый','В работе','Готов','Выдан','Отменен')),
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    notes        TEXT,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE RESTRICT,
    FOREIGN KEY (device_id, client_id) REFERENCES devices(device_id, client_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    service_id    INTEGER NOT NULL REFERENCES services(service_id) ON DELETE RESTRICT,
    quantity      INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
    price         NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    UNIQUE (order_id, service_id)
);