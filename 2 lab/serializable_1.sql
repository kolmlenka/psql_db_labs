--показать наличие фантомов

BEGIN;

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

INSERT INTO Prices_for_rates (price_id, rate_id, service_id, price) VALUES (117, 9, 15, 888888);

COMMIT;