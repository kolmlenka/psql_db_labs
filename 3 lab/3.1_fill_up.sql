SELECT * FROM Users LIMIT 10;
SELECT * FROM Users ORDER BY user_id DESC LIMIT 10;

----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION random_rates_info() RETURNS void AS $$
DECLARE
    i INTEGER;
	rate_names text[] := ARRAY['MAXI One',
								'MAXI Smart',
								'МТС.Open',
								'RED',
								'Smart 022015',
								'Smart Забугорище',
								'ULTRA 032015',
								'VIP',
								'X',
								'Все свои'];
BEGIN
    FOR i IN 1..1000000 LOOP
        INSERT INTO RateConnections (user_id, rate_name, individual_rate_fee)
        VALUES (
            i,
            rate_names[FLOOR(RANDOM() * 10) + 1], 
			ARRAY[RANDOM()*100, RANDOM() * 500, RANDOM() * 1000, RANDOM() * 10000]       
		);
    END LOOP;
END;
$$ LANGUAGE plpgsql;

BEGIN;
SELECT random_rates_info();
COMMIT;

SELECT * FROM RateConnections LIMIT 10;
SELECT * FROM RateConnections ORDER BY connection_id DESC LIMIT 10;


------------------------------------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION insert_internet_usage() RETURNS VOID AS $$
DECLARE
    i INTEGER;
    internet_data INTEGER;
    speed REAL;
	usage_week INTEGER;
	usage_month INTEGER;
	usage_year INTEGER;
BEGIN
	FOR i IN 1..100000000 LOOP
		usage_week := CASE WHEN RANDOM() < 0.5 THEN NULL ELSE FLOOR(RANDOM() * 4) + 1 END;
		usage_month := CASE WHEN RANDOM() < 0.5 THEN NULL ELSE FLOOR(RANDOM() * 12) + 1 END;
		usage_year := FLOOR(RANDOM() * 3) + 2022; -- год от 2022 до 2024
		
		IF usage_week IS NULL AND usage_month IS NULL THEN    --cчитаем среднюю скорость за год
			internet_data := FLOOR(RANDOM() * 1200000) + 1;
			speed := internet_data / 365.0;
		ELSIF usage_week IS NULL THEN                         --считаем среднюю скорость за месяц
			internet_data := FLOOR(RANDOM() * 100000) + 1;
			speed := internet_data / 30.0;
		ELSE                                                  --считаем среднюю скорость за неделю
			internet_data := FLOOR(RANDOM() * 50000) + 1;
			speed := internet_data / 7.0;
		END IF;

		INSERT INTO InternetUsage (connection_id, usage_week, usage_month, usage_year, internet_data, speed)
		VALUES (
			i, 
			usage_week,
			usage_month,
			usage_year,
			internet_data,
			speed
		);
	END LOOP;
END;
$$ LANGUAGE plpgsql;

BEGIN;
SELECT insert_internet_usage();
COMMIT;

SELECT * FROM InternetUsage LIMIT 10;
SELECT * FROM InternetUsage ORDER BY usage_id DESC LIMIT 10;