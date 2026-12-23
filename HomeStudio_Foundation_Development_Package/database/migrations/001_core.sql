PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE IF NOT EXISTS app_meta (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS projects (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL CHECK(length(name) BETWEEN 1 AND 160),
  unit_system TEXT NOT NULL DEFAULT 'metric' CHECK(unit_system IN ('metric','imperial')),
  schema_version INTEGER NOT NULL DEFAULT 1,
  created_utc TEXT NOT NULL,
  updated_utc TEXT NOT NULL,
  archived INTEGER NOT NULL DEFAULT 0 CHECK(archived IN (0,1))
);

CREATE TABLE IF NOT EXISTS levels (
  id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  elevation_m REAL NOT NULL DEFAULT 0,
  sort_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS rooms (
  id TEXT PRIMARY KEY,
  level_id TEXT NOT NULL REFERENCES levels(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  room_type TEXT NOT NULL DEFAULT 'unspecified',
  area_m2 REAL,
  perimeter_m REAL,
  created_utc TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS geometry_entities (
  id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  level_id TEXT REFERENCES levels(id) ON DELETE CASCADE,
  room_id TEXT REFERENCES rooms(id) ON DELETE CASCADE,
  entity_type TEXT NOT NULL CHECK(entity_type IN
    ('wall','door','window','slab','column','stair','furniture','opening','annotation','mesh')),
  local_transform_json TEXT NOT NULL DEFAULT '{}',
  geometry_json TEXT NOT NULL DEFAULT '{}',
  source_method TEXT NOT NULL DEFAULT 'manual',
  confidence REAL CHECK(confidence IS NULL OR (confidence >= 0 AND confidence <= 1)),
  created_utc TEXT NOT NULL,
  updated_utc TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS measurements (
  id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  entity_id TEXT REFERENCES geometry_entities(id) ON DELETE CASCADE,
  label TEXT NOT NULL,
  value_m REAL NOT NULL CHECK(value_m >= 0),
  uncertainty_m REAL NOT NULL DEFAULT 0 CHECK(uncertainty_m >= 0),
  method TEXT NOT NULL,
  reference_description TEXT,
  verified INTEGER NOT NULL DEFAULT 0 CHECK(verified IN (0,1)),
  created_utc TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_levels_project ON levels(project_id, sort_order);
CREATE INDEX IF NOT EXISTS idx_rooms_level ON rooms(level_id);
CREATE INDEX IF NOT EXISTS idx_entities_project_type ON geometry_entities(project_id, entity_type);
CREATE INDEX IF NOT EXISTS idx_measurements_project ON measurements(project_id);

COMMIT;
