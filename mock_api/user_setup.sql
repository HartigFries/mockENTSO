CREATE ROLE web_anon;

GRANT USAGE ON SCHEMA api TO web_anon;

CREATE ROLE authenticator NOINHERET LOGIN PASSWORD 'airflow';

GRANT web_anon TO authenticator;

-- Make TAbles

GRANT SELECT ON api.energy_prices TO web_anon;

GRANT SELECT ON api.area_map TO web_anon;


