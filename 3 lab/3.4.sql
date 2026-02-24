--Запрос к одной таблице, содержащий фильтрацию по нескольким полям.
EXPLAIN ANALYZE
SELECT * FROM Users
WHERE user_info->>'full_name' LIKE 'Betty %' AND user_id < 20000;

CREATE INDEX idx_users_full_name ON Users ((user_info->>'full_name'));
DROP INDEX idx_users_full_name;
------------------------------------------------------------------------------
--Запрос к нескольким связанным таблицам, содержащий фильтрацию по нескольким полям.
EXPLAIN ANALYZE
SELECT u.user_id, u.user_info, rc.rate_name, iu.internet_data, iu.speed
FROM Users AS u
JOIN RateConnections AS rc ON u.user_id = rc.user_id
JOIN InternetUsage AS iu ON rc.connection_id = iu.connection_id
WHERE u.user_info->>'full_name' LIKE 'Jack %' AND iu.speed < 3000.0 AND iu.internet_data < 10000 AND to_tsvector(rc.rate_name) @@ to_tsquery('MAXI');

CREATE INDEX idx_internet_usage_speed_data ON InternetUsage (speed, internet_data);
CREATE INDEX idx_internet_usage_connection_id ON InternetUsage (connection_id);
CREATE INDEX idx_rate_connections_rate_name ON RateConnections (rate_name);
DROP INDEX idx_rate_connections_rate_name, idx_internet_usage_speed_data, idx_internet_usage_connection_id;
DROP INDEX idx_internet_usage_speed_data;
----------------------------------------------------------------------------------------------------------------------------------------
--Только полнотекстовый поиск

EXPLAIN ANALYZE
SELECT * FROM RateConnections
WHERE to_tsvector(rate_name) @@ to_tsquery('MAXI:*');

DROP INDEX idx_rate_names;
CREATE INDEX idx_rate_names ON RateConnections USING GIN (to_tsvector('english', rate_name));
---------------------------------------------------------------------------------------------------------------------------------------------
--Только фильтрация с использованием массива
EXPLAIN ANALYZE
SELECT * FROM RateConnections
WHERE individual_rate_fee[1] < 1.0 AND individual_rate_fee[2] < 1.0;

DROP INDEX idx_individual_rate_fee;
CREATE INDEX idx_individual_rate_fee ON RateConnections ((individual_rate_fee[1]) asc, (individual_rate_fee[2]) asc);
------------------------------------------------------------------------------------------------------------------------------------------------
--Только фильтрации с использованием json-формата
EXPLAIN ANALYZE
SELECT * FROM Users
WHERE user_info->>'full_name' LIKE 'Joseph %' AND user_info->>'phone_number' LIKE '(94%';

CREATE INDEX idx_users ON Users (user_info);
DROP INDEX idx_users;
-----------------------------------------------------------------------------------------------------------------------------------------------
--Индекс по выражению
EXPLAIN ANALYZE 
SELECT * FROM RateConnections WHERE bit_length(rate_name) = 8;

DROP INDEX try_idx;
CREATE INDEX try_idx ON RateConnections (bit_length(rate_name));
---------------------------------------------------------------------------------
EXPLAIN ANALYZE
SELECT * FROM InternetUsage WHERE internet_data < 10 ORDER BY internet_data;

EXPLAIN ANALYZE
SELECT * FROM InternetUsage WHERE internet_data = 12 ORDER BY internet_data;

CREATE INDEX users_idx_partition ON InternetUsage (internet_data) WHERE internet_data < 10;