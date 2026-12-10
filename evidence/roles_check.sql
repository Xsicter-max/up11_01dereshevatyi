SET search_path TO sc, public;

SET ROLE up1101_operator;
DELETE FROM sc.orders WHERE order_id = 1;
RESET ROLE;

SET ROLE up1101_operator;
UPDATE sc.employees SET is_active = FALSE WHERE employee_id = 1;
RESET ROLE;

SET ROLE up1101_observer;
INSERT INTO sc.clients (full_name, phone) VALUES ('x', '+79990000001');
RESET ROLE;