DROP TABLE IF EXISTS energy_prices_stage;
CREATE TEMP TABLE energy_prices_stage (
  id      int,
  mtu     timestamp,
  area    int,
  dprice  numeric
);

COPY energy_prices_stage (id, mtu, area, dprice)
FROM '/var/lib/postgresql/data/imports/CLEAN_GUI_ENERGY_PRICES_202412312300-202512312300_CZ-PL-SK.csv'
WITH (FORMAT csv, HEADER true);

SELECT s.id
FROM energy_prices_stage s
JOIN api.energy_prices t USING (id)
ORDER BY s.id
LIMIT 20;

INSERT INTO api.energy_prices (id, mtu, area, day_ahead_eur_mwh)
SELECT id, mtu, area, dprice
FROM energy_prices_stage
ON CONFLICT (id) DO NOTHING;

-- JSON

CREATE TEMP TABLE raw_json (doc jsonb);

COPY raw_json FROM '/var/lib/postgresql/data/imports/area_mapping.json';

INSERT INTO api.area_map (key, code)
SELECT key::int, value
FROM raw_json, jsonb_each_text(doc);
