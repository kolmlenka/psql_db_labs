--показать неповторяющиеся чтения и фантомы

BEGIN;

SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

UPDATE Prices_for_rates SET price = 11 WHERE price_id = 9;

----

COMMIT;










BEGIN;

SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

INSERT INTO Prices_for_rates (price_id, rate_id, service_id, price) VALUES (118, 9, 8, 7777777);

COMMIT;