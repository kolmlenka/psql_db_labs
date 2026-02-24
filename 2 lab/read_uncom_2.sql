--показать грязные чтения и потерянные изменения

BEGIN;

SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

SELECT * FROM Prices_for_rates WHERE price_id = 100;

----

COMMIT;

SELECT * FROM Prices_for_rates WHERE price_id = 100;










BEGIN;

SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

UPDATE Prices_for_rates SET price = 1000 WHERE price_id = 100;

----

COMMIT;