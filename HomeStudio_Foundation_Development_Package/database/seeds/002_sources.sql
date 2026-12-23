BEGIN;
INSERT OR IGNORE INTO data_sources
(id,source_name,provider,source_url,source_type,default_licence,terms_url,attribution_required,redistribution_policy,access_method,notes)
VALUES
('src-polyhaven','Poly Haven assets','Poly Haven','https://polyhaven.com/','3d_models_textures_hdris','CC0','https://polyhaven.com/en/license',0,'redistribution_allowed_after_asset_level_check','manual_or_official_download','Poly Haven states its assets are CC0; preserve asset-level metadata and verify current terms.'),
('src-ambientcg','ambientCG assets','ambientCG','https://ambientcg.com/','pbr_materials_models','CC0','https://docs.ambientcg.com/license/',0,'redistribution_allowed_after_asset_level_check','manual_or_official_download','ambientCG states downloadable assets are CC0 1.0.'),
('src-asianpaints','Asian Paints colour catalogue','Asian Paints','https://www.asianpaints.com/colour-catalogue.html','paint_colour_catalogue','proprietary','https://www.asianpaints.com/','0','permission_required','manual_or_authorized_feed','Official catalogue discovery only; do not bulk redistribute without permission.'),
('src-ifc','IFC standard','buildingSMART','https://technical.buildingsmart.org/standards/ifc/','building_schema','CC_BY_ND_4_0','https://technical.buildingsmart.org/standards/ifc/ifc-schema-specifications/',1,'review_required','official_specification','Use standard/schema under published terms; review exact version and licence.'),
('src-gltf','glTF specification','Khronos Group','https://www.khronos.org/gltf/','3d_interchange_standard','specification_terms','https://registry.khronos.org/glTF/','0','specification_reference_only','official_specification','Use format and compatible libraries; review each library licence separately.'),
('src-wikidata','Wikidata structured data','Wikimedia Foundation','https://www.wikidata.org/wiki/Wikidata:Licensing','structured_metadata','CC0','https://www.wikidata.org/wiki/Wikidata:Licensing',0,'redistribution_allowed_for_structured_data','official_dump_or_api','Structured data is CC0; other page content may have different terms.'),
('src-osm','OpenStreetMap','OpenStreetMap Foundation','https://www.openstreetmap.org/copyright','geospatial_context','ODbL_1_0','https://osmfoundation.org/wiki/Licence',1,'share_alike_and_attribution_review','official_extract','ODbL obligations apply; not a generic free-for-all dataset.');
COMMIT;
