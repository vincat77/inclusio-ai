CREATE SCHEMA IF NOT EXISTS app;
CREATE SCHEMA IF NOT EXISTS audit;
CREATE SCHEMA IF NOT EXISTS documents;
CREATE SCHEMA IF NOT EXISTS evaluation;

CREATE TABLE IF NOT EXISTS app.schema_version (
    id integer PRIMARY KEY,
    version text NOT NULL,
    applied_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO app.schema_version (id, version)
VALUES (1, 'architecture-placeholder')
ON CONFLICT (id) DO NOTHING;
