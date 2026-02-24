CREATE OR REPLACE FUNCTION checkk()
RETURNS TRIGGER AS $$
BEGIN
    IF (NEW.minute_limits + NEW.message_limits + NEW.internet_limits) != 0 THEN
        RAISE EXCEPTION 'А почему тариф не безлимитный???';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;



CREATE TRIGGER check_before BEFORE INSERT OR UPDATE ON Rates FOR EACH ROW EXECUTE FUNCTION checkk();

--	(9, 'Все свои', 'Федеральный номер / Городской номер', 3, 'Ежедневно', 0, 0, 0, 'not active');

INSERT INTO Rates (rate_id, rate_name, rate_description, rate_fee, type_of_fee, minute_limits, internet_limits, message_limits, is_active) VALUES 
(14, 'New 1', 'fjfbvjfv', 100.0, 'ежедневно', 0, 0, 0, 'not active');
INSERT INTO Rates (rate_id, rate_name, rate_description, rate_fee, type_of_fee, minute_limits, internet_limits, message_limits, is_active) VALUES 
(15, 'New 2', 'fjfmfevrfvjfv', 101.0, 'ежедневно', 0, 0, 100, 'not active');


UPDATE Rates SET minute_limits = 150.0 WHERE rate_id = 12;


CREATE OR REPLACE FUNCTION check_connection()
RETURNS TRIGGER AS $$
BEGIN
	IF NOT EXISTS(SELECT * FROM Services WHERE service_id = NEW.service_id) THEN
        RAISE EXCEPTION 'Записи с service_id % не существует в таблице Services', NEW.service_id;
    END IF;
	IF NOT EXISTS(SELECT * FROM Rates WHERE rate_id = NEW.rate_id) THEN
        RAISE EXCEPTION 'Записи с rate_id % не существует в таблице Rates', NEW.rate_id;
	END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_connection_before BEFORE INSERT OR UPDATE ON Prices_for_rates FOR EACH ROW EXECUTE FUNCTION check_connection();

INSERT INTO Prices_for_rates (price_id, rate_id, service_id, price) VALUES
	(200, 77, 0, 0.68);