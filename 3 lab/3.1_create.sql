CREATE TABLE Users (
	user_id serial PRIMARY KEY,
	user_info jsonb
);

CREATE TABLE RateConnections (
	connection_id serial PRIMARY KEY,
	user_id integer UNIQUE NOT NULL,
	rate_name text NOT NULL, 
	individual_rate_fee real[],
	FOREIGN KEY (user_id) REFERENCES Users (user_id)
);

CREATE TABLE InternetUsage (
	usage_id bigserial PRIMARY KEY,
	connection_id integer NOT NULL,
	usage_week integer,
	usage_month integer,
	usage_year integer NOT NULL,
	internet_data integer NOT NULL,
	speed real 
);