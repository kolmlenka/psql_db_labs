CREATE TABLE UserActivity (
    activity_id serial PRIMARY KEY,
    activity_type text NOT NULL,     -- Полнотекстовый поиск, значения например "активация", "деактивация", "использование", "переход"
    activity_time timestamp NOT NULL,
	info_id integer DEFAULT NULL,    -- Если в activity_type "использование", то у нас будет более подробная информация о услуге которой он воспользовался
	FOREIGN KEY (info_id) REFERENCES ServiceInfo (info_id)
);

CREATE TABLE ServiceInfo (
	info_id serial PRIMARY KEY, 
	rate_number integer NOT NULL,
	service_name text NOT NULL,
    connection_usage jsonb,          --например {"call_minutes": 3, "internet_usage": 300, "messages_sent": NULL}
    user_feedback text[]             --массив из такстовых отзывов от клиента
);

CREATE OR REPLACE FUNCTION random_service_info() RETURNS void AS $$
DECLARE
    i INTEGER;
	service_names text[] := ARRAY['Звонки абонентам МТС Москвы и области', 
								  'Звонки абонентам др. операторов Москвы и области', 
								  'Звонки в др. регионы России на моб. телефоны МТС Россия', 
								  'Звонки в др. регионы России на остальные операторы России', 
								  'Исходящие СМС абонентам Москвы и области', 
								  'Исходящие СМС абонентам др. операторов Москвы и области',
								  'Исходящие СМС абонентам др. регионов России', 
								  'Исходящие СМС абонентам медунароных операторов', 
								  '1 Мб интернет-трафика без интернет опций', 
								  'Звонки на городские телефоны Москвы и области',
								  'Звонки в др. регионы России. Европа',
								  'Звонки в др. регионы России. Сибирь, Дальний Восток',
								  'Звонки в др. регионы России. Европейская часть России',
								  'Звонки в др. регионы России. Азиатская часть России',
								  'Звонки абонентам МТС Москвы и области. Первая минута разговора',
								  'Звонки абонентам МТС Москвы и области. Со 2 минуты разговора',
								  'Звонки абонентам МТС Москвы и области с тарифами "RED", "RED_text", "RED New"',
								  'Дополнительный пакет 500МБ',
								  'Дополнительный пакет 1ГБ',
								  'Исходящие вызовы. Группа стран 1',
								  'Исходящие вызовы. Группа стран 2',
								  'Исходящие вызовы. Остальные страны',
								  'Исходящие вызовы. Выделенные вызовы',
								  'Исходящие вызовы. Спутниковые системы связи',
								  'Ноль без границ, в сутки',
								  'Звонки абонентам др. операторов и городские Москвы и области при нахожд. вне домашнего региона',
								  'Исходящие СМС на все номера России'];
BEGIN
    FOR i IN 1..1000000 LOOP
        INSERT INTO ServiceInfo (rate_number, service_name, connection_usage, user_feedback)
        VALUES (
            (SELECT FLOOR(RANDOM() * 200) + 1),
            service_names[FLOOR(RANDOM() * 27) + 1], 
            jsonb_build_object('call_minutes', FLOOR(RANDOM() * 1000), 
                               'internet_usage', FLOOR(RANDOM() * 10000), 
                               'messages_sent', FLOOR(RANDOM() * 100)),
            ARRAY(SELECT 'Feedback ' || FLOOR(RANDOM() * 10) FROM generate_series(1, 3))
        );
    END LOOP;
END;
$$ LANGUAGE plpgsql;


SELECT random_service_info();


CREATE OR REPLACE FUNCTION random_user_activity() RETURNS void AS $$
DECLARE
    i INTEGER;
    activity_types text[] := ARRAY['активация', 'деактивация', 'использование', 'переход'];
BEGIN
    FOR i IN 1..100000000 LOOP
        INSERT INTO UserActivity (activity_type, activity_time, info_id)
        VALUES (
            activity_types[FLOOR(RANDOM() * 4) + 1],
            NOW() - (INTERVAL '1 day' * FLOOR(RANDOM() * 365)),
            CASE WHEN activity_types[FLOOR(RANDOM() * 4) + 1] = 'использование' THEN 
                (SELECT info_id FROM ServiceInfo ORDER BY RANDOM() LIMIT 1) 
                ELSE NULL END
        );
    END LOOP;
END;
$$ LANGUAGE plpgsql;

SELECT random_user_activity();