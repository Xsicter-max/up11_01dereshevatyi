# ER-диаграмма — сервисный центр (УП 11.01)

```mermaid
erDiagram
    clients ||--o{ devices : "владеет"
    clients ||--o{ orders : "оформляет"
    devices ||--o{ orders : "принимается по"
    employees ||--o{ orders : "исполняет"
    orders ||--o{ order_items : "содержит"
    services ||--o{ order_items : "входит в"

    clients {
        int client_id PK
        varchar full_name
        varchar phone UK
        varchar email UK
        date created_at
    }
    devices {
        int device_id PK
        int client_id FK
        varchar device_type
        varchar brand
        varchar model
        varchar serial_number UK
        date created_at
    }
    employees {
        int employee_id PK
        varchar full_name
        varchar position
        varchar phone UK
        date hired_at
        boolean is_active
    }
    services {
        int service_id PK
        varchar service_name UK
        numeric base_price
        int duration_minutes
        boolean is_active
    }
    orders {
        int order_id PK
        int client_id FK
        int device_id FK
        int employee_id FK
        date order_date
        varchar status
        numeric total_amount
        text notes
        timestamptz created_at
    }
    order_items {
        int order_item_id PK
        int order_id FK
        int service_id FK
        int quantity
        numeric price
    }
```