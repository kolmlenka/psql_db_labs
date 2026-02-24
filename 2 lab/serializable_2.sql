--показать наличие фантомов

BEGIN;

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT COUNT(*) FROM Prices_for_rates WHERE service_id = 15;	

----

SELECT COUNT(*) FROM Prices_for_rates WHERE service_id = 15;	

----	

COMMIT;

SELECT * FROM Prices_for_rates WHERE service_id = 15;	
