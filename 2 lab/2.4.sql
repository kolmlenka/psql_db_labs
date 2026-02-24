CREATE TABLE Rates (
    rate_id serial PRIMARY KEY,
    rate_name text NOT NULL,
	rate_description text,
	rate_fee real CHECK (rate_fee >= 0) NOT NULL,
	type_of_fee text NOT NULL, 
	minute_limits integer CHECK (minute_limits >= 0),
	internet_limits integer CHECK (internet_limits >= 0),
	message_limits integer CHECK (message_limits >= 0),
	is_active text
);

CREATE TABLE Services (
    service_id serial PRIMARY KEY,
	service_type_name text NOT NULL,
	service_description text,
	user_agreements text
);

CREATE TABLE Prices_for_rates (
    price_id serial PRIMARY KEY,
    rate_id serial,
	service_id serial,
	price real CHECK (price >= 0),
	FOREIGN KEY (rate_id) REFERENCES Rates (rate_id),
    FOREIGN KEY (service_id) REFERENCES Services (service_id)
);

---------------------------------------------------------------------------------------------

INSERT INTO Rates (rate_id, rate_name, rate_description, rate_fee, type_of_fee, minute_limits, internet_limits, message_limits, is_active) VALUES
    (0, 'MAXI One', 'Федеральный номер / Городской номер', 15.24, 'Ежедневно', 0, 0, 0, 'not active'),
    (1, 'MAXI Smart', 'Федеральный номер / Городской номер, 300 минут, безлимтные SMS, 70 Мбайт Интернета', 304.80, 'Ежемесячно', 300, 70, NULL, 'not active'),
    (2, 'МТС.Open', 'Федеральный номер / Городской номер', 812.45, 'Ежемесячно', 0, 0, 0, 'not active'),
	(3, 'RED', 'Федеральный номер / Городской номер', 4.50, 'Ежедневно', 0, 0, 0, 'not active'),
	(4, 'Smart 022015', 'Федеральный номер / Городской номер', 695, 'Ежемесячно', NULL, 5000, 500, 'not active'),
	(5, 'Smart Забугорище', 'Федеральный номер / Городской номер, Безлимитные Звонки, 7ГБ Интернета', 300, 'Еженедельно', NULL, 7000, 350, 'not active'),
	(6, 'ULTRA 032015', 'Федеральный номер / Городской номер', 2700, 'Ежемесячно', NULL, NULL, 5000, 'not active'),
	(7, 'VIP', 'Федеральный номер / Городской номер', 3990, 'Ежемесячно', NULL, 100000, 7000, 'not active'),
	(8, 'X', 'Федеральный номер / Городской номер', 690, 'Ежемесячно', NULL, 7000, 200, 'not active'),
	(9, 'Все свои', 'Федеральный номер / Городской номер', 3, 'Ежедневно', 0, 0, 0, 'not active');

INSERT INTO Services (service_id, service_type_name) VALUES
	(0, 'Звонки абонентам МТС Москвы и области'), 
	(1, 'Звонки абонентам др. операторов Москвы и области'), 
	(2, 'Звонки в др. регионы России на моб. телефоны МТС Россия'), 
	(3, 'Звонки в др. регионы России на остальные операторы России'), 
	(4, 'Исходящие СМС абонентам Москвы и области'), 
	(5, 'Исходящие СМС абонентам др. операторов Москвы и области'),
	(6, 'Исходящие СМС абонентам др. регионов России'), 
	(7, 'Исходящие СМС абонентам медунароных операторов'), 
	(8, '1 Мб интернет-трафика без интернет опций'), 
	(9, 'Звонки на городские телефоны Москвы и области'),
	(10, 'Звонки в др. регионы России. Европа'),
	(11, 'Звонки в др. регионы России. Сибирь, Дальний Восток'),
	(12, 'Звонки в др. регионы России. Европейская часть России'),
	(13, 'Звонки в др. регионы России. Азиатская часть России'),
	(14, 'Звонки абонентам МТС Москвы и области. Первая минута разговора'),
	(15, 'Звонки абонентам МТС Москвы и области. Со 2 минуты разговора'),
	(16, 'Звонки абонентам МТС Москвы и области с тарифами "RED", "RED_text", "RED New"'),
	(17, 'Дополнительный пакет 500МБ'),
	(18, 'Дополнительный пакет 1ГБ'),
	(19, 'Исходящие вызовы. Группа стран 1'),
	(20, 'Исходящие вызовы. Группа стран 2'),
	(21, 'Исходящие вызовы. Остальные страны'),
	(22, 'Исходящие вызовы. Выделенные вызовы'),
	(23, 'Исходящие вызовы. Спутниковые системы связи'),
	(24, 'Ноль без границ, в сутки'),
	(25, 'Звонки абонентам др. операторов и городские Москвы и области при нахожд. вне домашнего региона'),
	(26, 'Исходящие СМС на все номера России');

INSERT INTO Prices_for_rates (price_id, rate_id, service_id, price) VALUES
	(0, 0, 0, 0.68), 
	(1, 0, 1, 1.70), 
	(2, 0, 9, 1.70), 
	(3, 0, 2, 5), 
	(4, 0, 3, 14), 
	(5, 0, 5, 1.95), 
	(6, 0, 6, 3.80), 
	(7, 0, 7, 5.25), 
	(8, 0, 8, 9.90), 
	
	(9, 1, 0, 2.38), 
	(10, 1, 1, 2.38), 
	(11, 1, 9, 2.38), 
	(12, 1, 2, 5.40), 
	(13, 1, 3, 15), 
	(14, 1, 4, 0), 
	(15, 1, 5, 2.10), 
	(16, 1, 6, 4.12), 
	(17, 1, 7, 5.25), 
	(18, 1, 8, 9.90), 
	
	(19, 2, 0, 5.08), 
	(20, 2, 1, 5.08), 
	(21, 2, 9, 5.08), 
	(22, 2, 2, 5),
	(23, 2, 10, 11.86),
	(24, 2, 11, 15.24),
	(25, 2, 12, 20.32), 
	(26, 2, 13, 23.71),
	(27, 2, 5, 2.05), 
	(28, 2, 6, 3.80), 
	(29, 2, 7, 5.25), 
	(30, 2, 8, 9.90),
	
	(31, 3, 16, 3.20),
	(32, 3, 14, 6.80),
	(33, 3, 15, 4.20),
	(34, 3, 1, 8.20),
	(35, 3, 9, 8.20),
	(36, 3, 2, 6.90),
	(37, 3, 3, 28.50),
	(38, 3, 4, 2.90),
	(39, 3, 5, 2.90),
	(40, 3, 6, 5.38),
	(41, 3, 7, 5.50),
	(42, 3, 8, 12.50),
	
	(43, 4, 0, 0),
	(44, 4, 1, 2.60),
	(45, 4, 2, 0),
	(46, 4, 3, 7.20),
	(47, 4, 4, 1.43),
	(48, 4, 5, 1.43),
	(49, 4, 6, 4.98),
	(50, 4, 17, 85),
	(51, 4, 7, 5.50),
	
	(52, 5, 0, 0),
	(53, 5, 1, 2.40),
	(54, 5, 9, 2.40),
	(55, 5, 2, 0),
	(56, 5, 3, 6),
	(57, 5, 4, 1.85),
	(58, 5, 5, 1.85),
	(59, 5, 6, 4.60),
	(60, 5, 8, 0), 
	(61, 5, 18, 160),
	(62, 5, 7, 5.50),
	
	(63, 6, 0, 0),
	(64, 6, 1, 1.50),
	(65, 6, 9, 1.50),
	(66, 6, 2, 0),
	(67, 6, 3, 3),
	(68, 6, 4, 1.50),
	(69, 6, 5, 1.50),
	(70, 6, 6, 3.80),
	(71, 6, 8, 0),
	(72, 6, 7, 5.25),

	(73, 7, 0, 0),
	(74, 7, 1, 1),
	(75, 7, 25, 3),
	(76, 7, 3, 3),
	(77, 7, 19, 6),
	(78, 7, 20, 12),
	(79, 7, 21, 18),
	(80, 7, 22, 79),
	(81, 7, 23, 290),
	(82, 7, 26, 1),
	(83, 7, 7, 8.50),
	(84, 7, 8, 0),
	(85, 7, 18, 160),
	(86, 7, 24, 170),
	
	(87, 8, 0, 0),
	(88, 8, 1, 2.78),
	(89, 8, 9, 2.78),
	(90, 8, 2, 0),
	(91, 8, 3, 7.70),
	(92, 8, 4, 2.78),
	(93, 8, 5, 2.78),
	(94, 8, 6, 5.38),
	(95, 8, 8, 0),
	(96, 8, 17, 110),
	(97, 8, 7, 8.40),
	
	(98, 9, 0, 3.05),
	(99, 9, 1, 7.79),
	(100, 9, 9, 7.79),
	(101, 9, 2, 5),
	(102, 9, 3, 22.79),
	(103, 9, 4, 2.05),
	(104, 9, 5, 2.05), 
	(105, 9, 6, 3.80),
	(106, 9, 7, 5.25),
	(107, 9, 8, 9.90);

-----------------------------------------------------------------------------------

SELECT rate_id, rate_name, minute_limits, internet_limits, message_limits
FROM Rates;

SELECT r.rate_id, r.rate_name, s.service_id, s.service_type_name, p.price
FROM Rates AS r
JOIN Prices_for_rates AS p ON r.rate_id = p.rate_id
JOIN Services AS s ON p.service_id = s.service_id;

SELECT COUNT(DISTINCT r.rate_id) AS total_rates
FROM Rates AS r
JOIN Prices_for_rates AS p ON r.rate_id = p.rate_id
JOIN Services AS s ON p.service_id = s.service_id
WHERE s.service_type_name = 'Дополнительный пакет 1ГБ';

SELECT r.rate_id, r.rate_name, r.rate_description,s.service_type_name, p.price
FROM Rates AS r
JOIN Prices_for_rates AS p ON r.rate_id = p.rate_id
JOIN Services AS s ON p.service_id = s.service_id
WHERE s.service_type_name = 'Звонки абонентам МТС Москвы и области'
ORDER BY p.price DESC
LIMIT 1;

SELECT r.rate_name, COUNT(p.service_id) AS service_count
FROM Rates AS r
JOIN Prices_for_rates AS p ON r.rate_id = p.rate_id
GROUP BY r.rate_id, r.rate_name
ORDER BY service_count DESC
LIMIT 3 OFFSET 3;

SELECT r.rate_name, COUNT(s.service_id) AS total_services, ROUND(AVG(p.price)) AS average_price
FROM Rates AS r
JOIN Prices_for_rates AS p ON r.rate_id = p.rate_id
JOIN Services AS s ON p.service_id = s.service_id
GROUP BY r.rate_id, r.rate_name
HAVING COUNT(s.service_id) >= 11
ORDER BY average_price DESC;

------------------------------------------------------------------------------------------
DELETE FROM Rates
WHERE rate_id = 1;

UPDATE Prices_for_rates
SET price = 99.99
WHERE rate_id = 9 AND service_id = 8;

INSERT INTO Prices_for_rates (rate_id, service_id, price)
VALUES (1, 999, 49.99);

INSERT INTO Rates (rate_id, rate_name, rate_description, rate_fee, type_of_fee, minute_limits, internet_limits, message_limits, is_active) VALUES
    (10, 'Тариф', 'Федеральный номер / Городской номер', -100000, 'Ежедневно', NULL, NULL, NULL, 'active');

-------------------------------------------------------------------------------------------------------------







