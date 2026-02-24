--показать неповторяющиеся чтения и фантомы

BEGIN;

SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

SELECT * FROM Prices_for_rates WHERE price_id = 9;

----

SELECT * FROM Prices_for_rates WHERE price_id = 9;

----

COMMIT;







BEGIN;

SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

SELECT COUNT(*) FROM Prices_for_rates WHERE service_id = 8;

----

SELECT COUNT(*) FROM Prices_for_rates WHERE service_id = 8;

----

COMMIT;

SELECT COUNT(*) FROM Prices_for_rates WHERE service_id = 8;