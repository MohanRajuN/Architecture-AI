PRAGMA foreign_keys = ON;
BEGIN;
INSERT OR IGNORE INTO design_styles(id,slug,display_name,description) VALUES
('style-modern','modern','Modern','Clean lines, restrained detailing.'),
('style-contemporary','contemporary','Contemporary','Current design language; evolves over time.'),
('style-minimal','minimal','Minimalist','Reduced forms and visual clutter.'),
('style-scandinavian','scandinavian','Scandinavian','Light, functional, natural materials.'),
('style-industrial','industrial','Industrial','Expressed structure and utilitarian finishes.'),
('style-traditional','traditional','Traditional','Classical proportions and ornament.'),
('style-midcentury','mid-century-modern','Mid-century modern','Organic forms and period-inspired furniture.'),
('style-japandi','japandi','Japandi','Japanese and Scandinavian design synthesis.'),
('style-tropical','tropical','Tropical','Climate-responsive indoor-outdoor living.'),
('style-indian-modern','indian-modern','Indian modern','Contemporary design informed by Indian materials and craft.');
INSERT OR IGNORE INTO design_tags(id,slug,display_name,tag_group) VALUES
('tag-open-plan','open-plan','Open plan','layout'),
('tag-natural-light','natural-light','Natural light','lighting'),
('tag-low-maintenance','low-maintenance','Low maintenance','performance'),
('tag-accessible','accessible','Accessible design','function'),
('tag-bioclimatic','bioclimatic','Bioclimatic','sustainability'),
('tag-small-space','small-space','Small-space solution','layout'),
('tag-storage','integrated-storage','Integrated storage','function'),
('tag-outdoor-living','outdoor-living','Outdoor living','space'),
('tag-warm-neutral','warm-neutral','Warm neutral palette','colour'),
('tag-stone','stone','Stone finish','material');
INSERT OR IGNORE INTO material_categories(id,slug,label) VALUES
('mat-wall','wall-finish','Wall finishes'),
('mat-floor','flooring','Flooring'),
('mat-wood','wood','Wood'),
('mat-stone','stone','Stone'),
('mat-metal','metal','Metal'),
('mat-glass','glass','Glass'),
('mat-textile','textile','Textiles'),
('mat-outdoor','exterior','Exterior materials'),
('mat-ceiling','ceiling','Ceilings'),
('mat-fixture','fixture','Fixtures');
COMMIT;
