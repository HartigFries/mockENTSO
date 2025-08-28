CREATE TABLE IF NOT EXISTS api.energy_prices (
    id BIGINT PRIMARY KEY,
    mtu TIMESTAMP,
    area INT,
    day_ahead_eur_mwh NUMERIC
);


CREATE TABLE api.area_map (
  key INT PRIMARY KEY,    
  code TEXT NOT NULL
);