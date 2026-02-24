SELECT *
FROM information_schema.role_table_grants
WHERE grantee = 'test'
ORDER BY table_name;

SET ROLE test;

--Пользователь test может SELECT, INSERT, UPDATE в таблице RateConnections; 
--SELECT (speed), UPDATE (internet_data) в таблице InternetUsage; 
--SELECT в таблице Users
--А также SELECT в представлении UsageView
--А также UPDATE (usage_week, usage_month) в представленн UsageView

--Выполнить от имени нового пользователя некоторые выборки из таблиц и представлений. Убедиться в правильности контроля прав доступа
SELECT * FROM RateConnections LIMIT 10; --должно работать 

SELECT current_user;

SELECT * FROM InternetUsage LIMIT 10;    --не должно работать
SELECT internet_data FROM InternetUsage LIMIT 10;  --должно работать

SELECT * FROM Users LIMIT 10;  --должно работать

SELECT * FROM RatesView LIMIT 10;  --не должно работать

SELECT * FROM UsageView LIMIT 10;  --должно работать
---------------------------------------------------------------------------------
--Выполнить от имени нового пользователя операторы изменения таблиц с ограниченными правами доступа. Убедиться в правильности контроля прав доступа.
--RateConnections, InternetUsage, PublicUserInternetUsage
UPDATE RateConnections 
SET rate_name = 'Test Tariff'
WHERE connection_id = 1000000;

SELECT * FROM RateConnections ORDER BY connection_id DESC LIMIT 1;

UPDATE InternetUsage 
SET usage_week = 1
WHERE usage_id = 1;

UPDATE InternetUsage
SET internet_data = 66
WHERE speed = 235;

------------------------------------------------------------------------------------
--Представления RatesView( UPDATE(usage_week, usage_month) ) и UsageView(можно SELECT)
UPDATE NewView
SET rate_name = '';

INSERT INTO NewView (rate_name) VALUES ('gdgdgerger');

SELECT * FROM NewView LIMIT 5;

SELECT * FROM UsageView LIMIT 5;