SET search_path TO sc, public;

CREATE INDEX IF NOT EXISTS idx_orders_order_date ON sc.orders(order_date);
CREATE INDEX IF NOT EXISTS idx_orders_status_order_date ON sc.orders(status, order_date);
CREATE INDEX IF NOT EXISTS idx_order_items_service_order ON sc.order_items(service_id, order_id);

ANALYZE sc.orders;
ANALYZE sc.order_items;