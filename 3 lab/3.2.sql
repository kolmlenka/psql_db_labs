REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM test;

--Создать пользователя test и выдать ему доступ к базе данных.
CREATE USER test WITH PASSWORD 'test';
GRANT CONNECT ON DATABASE statistics TO test;

------------------------------------------------------------
--Составить и выполнить скрипты присвоения новому пользователю прав доступа к таблицам, созданным в практическом задании №3.1. При этом права доступа к
--различным таблицам должны быть различными, а именно: 
--1.По крайней мере, для одной таблицы новому пользователю присваиваются права SELECT, INSERT, UPDATE в полном объеме.
--2.По крайней мере, для одной таблицы новому пользователю присваиваются права SELECT и UPDATE только избранных столбцов.
--3.По крайней мере, для одной таблицы новому пользователю присваивается только право SELECT.

GRANT SELECT, INSERT, UPDATE ON TABLE RateConnections TO test;

GRANT SELECT(speed) ON TABLE InternetUsage TO test;
GRANT UPDATE(internet_data) ON TABLE InternetUsage TO test;

GRANT SELECT ON TABLE Users TO test;

------------------------------------------------------------
--Составить SQL-скрипты для создания нескольких представлений, которые позволяли бы упростить манипуляции с данными 
--или позволяли бы ограничить доступ к данным, предоставляя только необходимую информацию.
CREATE VIEW RatesView AS
SELECT 
    u.user_id,
    u.user_info->>'full_name' AS full_name,
    u.user_info->>'phone_number' AS phone_number,
    u.user_info->>'address' AS address,
    rc.rate_name,
    rc.individual_rate_fee
FROM 
    Users AS u
JOIN 
    RateConnections AS rc ON u.user_id = rc.user_id;

SELECT * FROM RatesView LIMIT 10;

DROP VIEW UsageView;

CREATE VIEW UsageView AS
SELECT 
    u.user_id,
    rc.rate_name,
    iu.usage_week,
    iu.usage_month,
    iu.usage_year,
    iu.internet_data,
    iu.speed
FROM 
    Users AS u
JOIN 
    RateConnections AS rc ON u.user_id = rc.user_id
JOIN 
    InternetUsage AS iu ON rc.connection_id = iu.connection_id
WITH LOCAL CHECK OPTION;

--DROP VIEW NewView;
-----------------------
CREATE VIEW NewView AS
SELECT 
	rate_name,
	individual_rate_fee
FROM
	RateConnections
WHERE
	individual_rate_fee[1] < 10
WITH LOCAL CHECK OPTION;
------------------------

SELECT 
	rate_name
FROM
	RateConnections
WHERE
	individual_rate_fee[1] < 100;

--------------------------------------------------------------------------------
--Присвоить новому пользователю право доступа (SELECT) к одному из представлений
GRANT SELECT ON TABLE NewView TO test;

--------------------------------------------------------------------------------
--Создать стандартную роль уровня базы данных, присвоить ей право доступа (UPDATE на некоторые столбцы) к одному из представлений, назначить новому пользователю созданную роль.
CREATE ROLE Updater;

GRANT UPDATE (rate_name) ON NewView TO Updater;

GRANT Updater TO test;