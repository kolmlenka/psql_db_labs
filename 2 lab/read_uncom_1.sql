--показать грязные чтения и потерянные изменения

BEGIN;

SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

UPDATE Prices_for_rates SET price = 99 WHERE price_id = 100;

----

COMMIT;








BEGIN;

SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

UPDATE Prices_for_rates SET price = 999 WHERE price_id = 100;

----

COMMIT;