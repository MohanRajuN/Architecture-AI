PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE IF NOT EXISTS data_sources (
  id TEXT PRIMARY KEY,
  source_name TEXT NOT NULL,
  provider TEXT NOT NULL,
  source_url TEXT NOT NULL,
  source_type TEXT NOT NULL,
  default_licence TEXT NOT NULL DEFAULT 'unknown',
  terms_url TEXT,
  attribution_required INTEGER NOT NULL DEFAULT 0,
  redistribution_policy TEXT NOT NULL DEFAULT 'review_required',
  access_method TEXT NOT NULL DEFAULT 'manual_download',
  last_reviewed_utc TEXT,
  notes TEXT
);

CREATE TABLE IF NOT EXISTS licence_records (
  id TEXT PRIMARY KEY,
  licence_name TEXT NOT NULL,
  licence_version TEXT,
  licence_url TEXT,
  commercial_use_allowed INTEGER,
  modification_allowed INTEGER,
  redistribution_allowed INTEGER,
  attribution_required INTEGER,
  share_alike_required INTEGER,
  legal_review_status TEXT NOT NULL DEFAULT 'not_reviewed'
    CHECK(legal_review_status IN ('not_reviewed','approved','rejected','conditional')),
  review_notes TEXT
);

CREATE TABLE IF NOT EXISTS paint_brands (
  id TEXT PRIMARY KEY,
  brand_name TEXT NOT NULL,
  market_region TEXT,
  official_catalogue_url TEXT,
  source_id TEXT REFERENCES data_sources(id),
  import_permission_status TEXT NOT NULL DEFAULT 'permission_required'
    CHECK(import_permission_status IN ('approved','permission_required','user_supplied','not_allowed')),
  notes TEXT
);

CREATE TABLE IF NOT EXISTS paint_catalogues (
  id TEXT PRIMARY KEY,
  brand_id TEXT NOT NULL REFERENCES paint_brands(id) ON DELETE CASCADE,
  edition_name TEXT NOT NULL,
  market_region TEXT,
  published_date TEXT,
  imported_utc TEXT,
  source_file_sha256 TEXT,
  permission_reference TEXT,
  UNIQUE(brand_id, edition_name, market_region)
);

CREATE TABLE IF NOT EXISTS paint_colours (
  id TEXT PRIMARY KEY,
  catalogue_id TEXT NOT NULL REFERENCES paint_catalogues(id) ON DELETE CASCADE,
  colour_code TEXT NOT NULL,
  colour_name TEXT NOT NULL,
  hex_srgb TEXT,
  lab_l REAL,
  lab_a REAL,
  lab_b REAL,
  gloss_level TEXT,
  finish TEXT,
  product_line TEXT,
  source_page TEXT,
  UNIQUE(catalogue_id, colour_code)
);

CREATE TABLE IF NOT EXISTS material_categories (
  id TEXT PRIMARY KEY,
  parent_id TEXT REFERENCES material_categories(id),
  slug TEXT NOT NULL UNIQUE,
  label TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS materials (
  id TEXT PRIMARY KEY,
  category_id TEXT REFERENCES material_categories(id),
  name TEXT NOT NULL,
  manufacturer TEXT,
  product_code TEXT,
  base_color_hex TEXT,
  roughness REAL CHECK(roughness IS NULL OR roughness BETWEEN 0 AND 1),
  metallic REAL CHECK(metallic IS NULL OR metallic BETWEEN 0 AND 1),
  normal_map_media_id TEXT REFERENCES inspiration_media(id),
  albedo_media_id TEXT REFERENCES inspiration_media(id),
  source_id TEXT REFERENCES data_sources(id),
  licence_record_id TEXT REFERENCES licence_records(id),
  redistribution_allowed INTEGER NOT NULL DEFAULT 0,
  notes TEXT
);

CREATE TABLE IF NOT EXISTS import_jobs (
  id TEXT PRIMARY KEY,
  source_id TEXT REFERENCES data_sources(id),
  input_filename TEXT NOT NULL,
  input_sha256 TEXT,
  started_utc TEXT NOT NULL,
  completed_utc TEXT,
  status TEXT NOT NULL CHECK(status IN ('queued','running','completed','failed','cancelled')),
  imported_count INTEGER NOT NULL DEFAULT 0,
  rejected_count INTEGER NOT NULL DEFAULT 0,
  log_relative_path TEXT
);

CREATE TABLE IF NOT EXISTS user_learning_consent (
  project_id TEXT PRIMARY KEY REFERENCES projects(id) ON DELETE CASCADE,
  allow_local_retrieval INTEGER NOT NULL DEFAULT 0 CHECK(allow_local_retrieval IN (0,1)),
  allow_model_training INTEGER NOT NULL DEFAULT 0 CHECK(allow_model_training IN (0,1)),
  consent_updated_utc TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_paint_colour_code ON paint_colours(colour_code);
CREATE INDEX IF NOT EXISTS idx_paint_colour_name ON paint_colours(colour_name);
CREATE INDEX IF NOT EXISTS idx_material_category ON materials(category_id);
CREATE INDEX IF NOT EXISTS idx_sources_provider ON data_sources(provider);

COMMIT;
