SET search_path TO sc, public;

BEGIN;
INSERT INTO sc.orders (client_id, device_id, employee_id, order_date, status, total_amount, notes)
VALUES (1, 1, 1, DATE '2026-12-09', 'Новый', 0, 'D01_TEST')
RETURNING order_id AS new_order_id \gset

INSERT INTO sc.order_items (order_id, service_id, quantity, price)
VALUES (:new_order_id, 1, 1, 500), (:new_order_id, 2, 2, 800);

UPDATE sc.orders SET total_amount = (SELECT SUM(quantity * price) FROM sc.order_items WHERE order_id = :new_order_id)
WHERE order_id = :new_order_id;
COMMIT;

SELECT * FROM sc.orders WHERE notes = 'D01_TEST';

BEGIN;
UPDATE sc.orders SET status = 'В работе', notes = notes || ' | D02 updated' WHERE notes = 'D01_TEST';
COMMIT;

BEGIN;
DELETE FROM sc.orders WHERE notes LIKE 'D01_TEST%';
COMMIT;

SELECT count(*) AS d01_test_left FROM sc.orders WHERE notes LIKE 'D01_TEST%';

BEGIN;
UPDATE sc.orders SET status = 'Отменен' WHERE order_id = 1;
SELECT order_id, status FROM sc.orders WHERE order_id = 1;
ROLLBACK;
SELECT order_id, status FROM sc.orders WHERE order_id = 1;