DROP FUNCTION IF EXISTS get_users_in_range;

CREATE OR REPLACE FUNCTION get_users_in_range(start_index INT, end_index INT DEFAULT NULL)
RETURNS TABLE(full_name TEXT, phone_number TEXT, address TEXT) AS $$
BEGIN
    IF end_index IS NULL THEN
        RETURN QUERY
        SELECT 
            user_info->>'full_name' AS full_name,
            user_info->>'phone_number' AS phone_number,
            user_info->>'address' AS address
        FROM 
            users
        LIMIT start_index;
    ELSE
        RETURN QUERY
        SELECT 
            user_info->>'full_name' AS full_name,
            user_info->>'phone_number' AS phone_number,
            user_info->>'address' AS address
        FROM 
            users
        OFFSET start_index
        LIMIT end_index - start_index + 1;
    END IF;
END;
$$ LANGUAGE plpgsql;

EXPLAIN ANALYZE
SELECT 
    user_info->>'full_name' AS full_name,
    user_info->>'phone_number' AS phone_number,
    user_info->>'address' AS address
FROM 
    Users
OFFSET 10
LIMIT 20-10+1;

EXPLAIN ANALYZE
SELECT * FROM get_users_in_range(10, 20);
SELECT * FROM get_users_in_range(15);

------------------------------------------------------------------------------------
DROP FUNCTION IF EXISTS get_internet_usage;

CREATE OR REPLACE FUNCTION get_internet_usage(IN identifyer integer)
RETURNS integer AS $$
DECLARE
    usage_cursor CURSOR FOR 
        SELECT internet_data FROM InternetUsage 
        WHERE InternetUsage.connection_id = identifyer;
    usage_record record;
	total_usage integer := 0;
    loop_count integer := 0;
BEGIN
    OPEN usage_cursor;

    LOOP
        FETCH usage_cursor INTO usage_record;
        EXIT WHEN NOT FOUND;
        total_usage := total_usage + usage_record.internet_data;
		loop_count := loop_count + 1;
    END LOOP;

    CLOSE usage_cursor;
	
	IF loop_count = 0 THEN
        RAISE EXCEPTION 'Похоже что пользователь с id % не использовал интернет', $1;
    END IF;
	RETURN total_usage;
END;
$$ LANGUAGE plpgsql;

EXPLAIN ANALYZE
SELECT 
    SUM(internet_data) AS total_usage
FROM 
    InternetUsage
WHERE 
    connection_id = 1;

EXPLAIN ANALYZE
SELECT get_internet_usage(1);

-------------------------------------------------------------------------------------------
