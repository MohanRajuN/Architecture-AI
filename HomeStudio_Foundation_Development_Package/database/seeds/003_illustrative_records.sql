BEGIN;
INSERT OR IGNORE INTO inspiration_items
(id,title,description,item_type,style_id,room_type,region_code,source_id,licence_class,redistribution_allowed,review_status,illustrative_only,created_utc)
VALUES
('demo-01','Compact daylight living room','Illustrative taxonomy record; no third-party image or model included.','room','style-scandinavian','living_room','IN','', 'unknown',0,'approved',1,'2026-12-23T00:00:00Z'),
('demo-02','Shaded tropical courtyard','Illustrative concept record for climate-aware outdoor planning.','exterior_project','style-tropical','courtyard','IN','', 'unknown',0,'approved',1,'2026-12-23T00:00:00Z'),
('demo-03','Warm neutral wall palette','Placeholder palette record; actual brand colours must be imported from an authorized source.','palette','style-contemporary','living_room','GLOBAL','', 'unknown',0,'approved',1,'2026-12-23T00:00:00Z');
COMMIT;
