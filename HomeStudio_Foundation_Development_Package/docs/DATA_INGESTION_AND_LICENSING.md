# Inspiration database: acquisition, licensing and offline packaging

## What the database is intended to cover
- Interior/exterior design references and styles
- Room types, spatial layouts, furniture and fixtures
- PBR materials: albedo/base colour, roughness, normal, displacement, metallic maps
- HDR environment lighting and 3D props
- Paint brands, catalogue editions, colour codes, finishes and product lines
- Regional construction/material vocabulary and climate-oriented design tags
- Floor-plan/BIM examples where reuse is explicitly permitted
- User-created designs and user-selected reference files

## Source register (reviewed 2026-12-23)
| Source | Potential content | Published rights signal | Integration rule |
|---|---|---|---|
| Poly Haven — https://polyhaven.com/ | Models, PBR textures, HDRIs | Site states assets are CC0 | May package eligible assets; retain source IDs/hashes and re-check asset page |
| ambientCG — https://ambientcg.com/ | PBR materials, models | Docs state assets CC0 1.0 | May package eligible assets; retain attribution if voluntarily supplied |
| Asian Paints — https://www.asianpaints.com/colour-catalogue.html | India paint colour catalogue | Official catalogue is available; bulk reuse rights not established here | Store source pointer; import only with permission or user-provided licensed file |
| buildingSMART IFC — https://technical.buildingsmart.org/standards/ifc/ | BIM schema and reference definitions | IFC 4.3 / ISO 16739-1:2024; schema publication terms are specific | Integrate a vetted IFC implementation; review exact schema artefact terms |
| Khronos glTF — https://www.khronos.org/gltf/ | 3D scene interchange specification | Published specification terms; implementation libraries have their own licences | Use format; audit libraries individually |
| Wikidata — https://www.wikidata.org/wiki/Wikidata:Licensing | Structured metadata | Structured data CC0 | Use only relevant structured data; preserve item IDs and retrieval snapshot |
| OpenStreetMap — https://www.openstreetmap.org/copyright | Geospatial context | ODbL 1.0 | Include only if needed; assess attribution/share-alike obligations |

## Other catalogue families to evaluate
Paint brands vary by country and brand ownership. Candidate official catalogue entry points include:
- Asian Paints (India): https://www.asianpaints.com/colour-catalogue.html
- Dulux (market-specific): https://www.dulux.com/
- Sherwin-Williams: https://www.sherwin-williams.com/
- Benjamin Moore: https://www.benjaminmoore.com/
- Nippon Paint (market-specific): https://www.nipponpaint.com/
- Jotun: https://www.jotun.com/

These are discovery leads, not confirmation that their catalogues may be scraped, copied, bundled, or redistributed. A colour displayed on a website is not automatically a public-domain colour dataset. Require provider permission, a licensed feed, or a user-supplied file whose licence permits the intended use. Preserve exact catalogue edition, market, product line, colour code, finish, and source reference. Avoid representing screen RGB as a guaranteed physical paint match.

## Import manifest format
Each import batch should have:
- provider and canonical source URL
- retrieval timestamp and source snapshot hash
- licence name/version/URL
- commercial use, modification, redistribution, attribution and share-alike flags
- permission document/reference, if applicable
- importer version and validation report
- per-file SHA-256 and provider asset ID
- review status and approver

Example `data/import_manifest.template.json` documents the required fields.

## Import safety
- Only user-selected files or approved, pre-acquired offline bundles enter the importer.
- Reject archives with path traversal, symlinks escaping staging, oversized decompression, unsupported formats, malformed metadata, or hash mismatch.
- Quarantine before parsing. Parse metadata in a sandboxed worker process.
- Never execute scripts embedded in imported assets.
- Enforce maximum dimensions, polygon counts, texture sizes, and file sizes.
- Do not use web scraping in the shipped application.
- Build the offline library during a controlled release-data preparation process.

## Offline data package recommendation
Ship a separately versioned `HomeStudio_ContentPack_<region>_<version>.zip` containing only approved assets and catalogue rows. Include `manifest.json`, licences, attribution notices, checksums, and a schema version. Users may install the pack from local storage or removable media. Runtime app has no network requirement.

## Important distinction: inspiration versus user projects
User projects remain private by default. They are not automatically published, uploaded, or used for model training. User must explicitly opt in to local retrieval and separately to local model training. Revocation removes project vectors/training eligibility and rebuilds local indexes as appropriate.
