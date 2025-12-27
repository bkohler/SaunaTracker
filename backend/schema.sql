DROP TABLE IF EXISTS sessions;
DROP TABLE IF EXISTS saunas;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id TEXT PRIMARY KEY,
    username TEXT,
    api_token TEXT
);

CREATE TABLE saunas (
    id TEXT PRIMARY KEY,
    user_id TEXT,
    name TEXT,
    temperature INTEGER,
    location TEXT
);

CREATE TABLE sessions (
    id TEXT PRIMARY KEY,
    user_id TEXT,
    sauna_id TEXT,
    start_time INTEGER,
    duration_sec INTEGER,
    rounds INTEGER,
    avg_hr INTEGER,
    max_hr INTEGER
);
