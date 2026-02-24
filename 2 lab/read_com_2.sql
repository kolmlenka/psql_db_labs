--показать грязные чтения и неповторяющиеся чтения.

BEGIN;

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT * FROM Prices_for_rates WHERE price_id = 99;

----

COMMIT;









BEGIN;

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT * FROM Prices_for_rates WHERE price_id = 99;

----

SELECT * FROM Prices_for_rates WHERE price_id = 99;

----

COMMIT;