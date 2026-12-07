
-- Роли
CREATE TABLE IF NOT EXISTS roles (
    id SERIAL PRIMARY KEY,
    name TEXT UNIQUE NOT NULL
);
INSERT INTO roles (name) VALUES ('admin'), ('user') ON CONFLICT DO NOTHING;

-- Пользователи
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role_id INT NOT NULL REFERENCES roles(id),
    is_superadmin BOOLEAN NOT NULL DEFAULT FALSE
);

-- Сессии
CREATE TABLE IF NOT EXISTS user_sessions (
    token TEXT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE
);

-- Сайты
CREATE TABLE IF NOT EXISTS sites (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    base_url TEXT NOT NULL,
    sitemap_url TEXT NOT NULL DEFAULT '',
    timeout_sec INT NOT NULL DEFAULT 10,
    default_on_error TEXT NOT NULL DEFAULT 'stop'
);

-- Сценарии
CREATE TABLE IF NOT EXISTS scenarios (
    id SERIAL PRIMARY KEY,
    site_id INT REFERENCES sites(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    steps JSONB NOT NULL DEFAULT '[]',
    on_error TEXT NOT NULL DEFAULT 'stop',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Запуски
CREATE TABLE IF NOT EXISTS runs (
    id SERIAL PRIMARY KEY,
    site_id INT REFERENCES sites(id) ON DELETE SET NULL,
    scenario_id INT REFERENCES scenarios(id) ON DELETE SET NULL,
    scenario_name TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'running',
    defects_count INT NOT NULL DEFAULT 0,
    started_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    finished_at TIMESTAMPTZ
);

-- Шаги
CREATE TABLE IF NOT EXISTS run_steps (
    id SERIAL PRIMARY KEY,
    run_id INT NOT NULL REFERENCES runs(id) ON DELETE CASCADE,
    position INT NOT NULL,
    action TEXT NOT NULL,
    target TEXT NOT NULL DEFAULT '',
    value TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL,
    message TEXT NOT NULL DEFAULT '',
    duration_ms INT NOT NULL DEFAULT 0
);

GRANT USAGE ON SCHEMA public TO tester;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO tester;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO tester;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO tester;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON SEQUENCES TO tester;
ALTER DATABASE tester OWNER TO tester;