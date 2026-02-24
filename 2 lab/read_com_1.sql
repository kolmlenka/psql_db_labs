--показать грязные чтения и неповторяющиеся чтения.

BEGIN;

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

UPDATE Prices_for_rates SET price = 6666 WHERE price_id = 99;

----

COMMIT;













BEGIN;

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

UPDATE Prices_for_rates SET price = 6666 WHERE price_id = 99;

COMMIT;