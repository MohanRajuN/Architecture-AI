PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE IF NOT EXISTS design_styles (
  id TEXT PRIMARY KEY,
  parent_id TEXT REFERENCES design_styles(id),
  slug TEXT NOT NULL UNIQUE,
  display_name TEXT NOT NULL,
  description TEXT
);

CREATE TABLE IF NOT EXISTS design_tags (
  id TEXT PRIMARY KEY,
  slug TEXT NOT NULL UNIQUE,
  display_name TEXT NOT NULL,
  tag_group TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS inspiration_items (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  item_type TEXT NOT NULL CHECK(item_type IN
    ('room','interior_project','exterior_project','furniture','fixture','material','palette','floorplan','reference_image','3d_asset')),
  style_id TEXT REFERENCES design_styles(id),
  room_type TEXT,
  region_code TEXT,
  climate_zone TEXT,
  source_id TEXT,
  source_external_id TEXT,
  source_url TEXT,
  licence_class TEXT NOT NULL DEFAULT 'unknown',
  redistribution_allowed INTEGER NOT NULL DEFAULT 0 CHECK(redistribution_allowed IN (0,1)),
  attribution_text TEXT,
  retrieved_utc TEXT,
  content_sha256 TEXT,
  review_status TEXT NOT NULL DEFAULT 'pending'
    CHECK(review_status IN ('pending','approved','rejected','quarantined')),
  illustrative_only INTEGER NOT NULL DEFAULT 0 CHECK(illustrative_only IN (0,1)),
  created_utc TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS inspiration_item_tags (
  item_id TEXT NOT NULL REFERENCES inspiration_items(id) ON DELETE CASCADE,
  tag_id TEXT NOT NULL REFERENCES design_tags(id) ON DELETE CASCADE,
  PRIMARY KEY(item_id, tag_id)
);

CREATE TABLE IF NOT EXISTS inspiration_media (
  id TEXT PRIMARY KEY,
  item_id TEXT NOT NULL REFERENCES inspiration_items(id) ON DELETE CASCADE,
  media_kind TEXT NOT NULL CHECK(media_kind IN ('image','thumbnail','model','texture','hdr','document')),
  app_relative_path TEXT NOT NULL,
  mime_type TEXT,
  width_px INTEGER,
  height_px INTEGER,
  file_size_bytes INTEGER,
  sha256 TEXT NOT NULL,
  licence_class TEXT NOT NULL,
  redistribution_allowed INTEGER NOT NULL DEFAULT 0,
  attribution_text TEXT,
  imported_utc TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_inspiration_type_style ON inspiration_items(item_type, style_id);
CREATE INDEX IF NOT EXISTS idx_inspiration_room_region ON inspiration_items(room_type, region_code);
CREATE INDEX IF NOT EXISTS idx_inspiration_hash ON inspiration_items(content_sha256);
CREATE INDEX IF NOT EXISTS idx_media_item ON inspiration_media(item_id);

CREATE VIRTUAL TABLE IF NOT EXISTS inspiration_fts USING fts5(
  title, description, content='inspiration_items', content_rowid='rowid'
);

CREATE TRIGGER IF NOT EXISTS inspiration_ai AFTER INSERT ON inspiration_items BEGIN
  INSERT INTO inspiration_fts(rowid, title, description)
  VALUES (new.rowid, new.title, coalesce(new.description,''));
END;
CREATE TRIGGER IF NOT EXISTS inspiration_ad AFTER DELETE ON inspiration_items BEGIN
  INSERT INTO inspiration_fts(inspiration_fts, rowid, title, description)
  VALUES ('delete', old.rowid, old.title, coalesce(old.description,''));
END;
CREATE TRIGGER IF NOT EXISTS inspiration_au AFTER UPDATE ON inspiration_items BEGIN
  INSERT INTO inspiration_fts(inspiration_fts, rowid, title, description)
  VALUES ('delete', old.rowid, old.title, coalesce(old.description,''));
  INSERT INTO inspiration_fts(rowid, title, description)
  VALUES (new.rowid, new.title, coalesce(new.description,''));
END;

COMMIT;
