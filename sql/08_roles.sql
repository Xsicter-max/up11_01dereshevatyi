SET search_path TO sc, public;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'up1101_operator') THEN
        CREATE ROLE up1101_operator LOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'up1101_observer') THEN
        CREATE ROLE up1101_observer LOGIN;
    END IF;
END $$;

REVOKE ALL ON SCHEMA sc FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA sc FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA sc FROM PUBLIC;

GRANT USAGE ON SCHEMA sc TO up1101_operator, up1101_observer;
GRANT SELECT ON ALL TABLES IN SCHEMA sc TO up1101_operator, up1101_observer;
GRANT INSERT, UPDATE ON sc.clients, sc.devices, sc.orders, sc.order_items TO up1101_operator;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sc TO up1101_operator;

SET ROLE up1101_operator;
SELECT count(*) FROM sc.orders;
RESET ROLE;

SET ROLE up1101_observer;
SELECT count(*) FROM sc.orders;
RESET ROLE;