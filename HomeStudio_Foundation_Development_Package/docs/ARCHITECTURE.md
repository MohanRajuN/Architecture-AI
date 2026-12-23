# Architecture baseline

## Logical layers
1. Presentation: Qt/QML on touch devices; Qt Widgets/QML desktop shell. UI communicates through application use-cases, never directly to SQL or renderer.
2. Application services: project lifecycle, import, catalogue search, measurement workflows, undo/redo, export orchestration.
3. Domain: projects, levels, rooms, parametric geometry, measurements, materials, provenance, consent.
4. Infrastructure: SQLite repository, app-private file store, import validators, local search/index, renderer adapter, interchange adapters.
5. Optional local intelligence: retrieval and model inference over explicitly opted-in app projects only. No network endpoint, telemetry, filesystem crawling, or external data connector in runtime build.

## Key architectural decisions
- Canonical length unit is metre; display conversion occurs only at UI boundary.
- Store source dimensions and uncertainty, not only rounded display strings.
- Geometry uses stable IDs and explicit coordinate frames.
- Separate semantic building objects from render meshes.
- Keep 2D plan representation and 3D scene synchronized through shared domain geometry.
- Store catalogue asset files in content-addressed app-private storage; DB stores metadata and relative paths.
- Use SQLite WAL for normal operation; checkpoint and backup safely.
- Every imported inspiration item must retain provenance and rights state.
- AI learning consent is project-scoped and revocable. Retrieval consent and model-training consent are separate switches.

## Accuracy model
Do not promise survey-grade precision from an uncalibrated photograph. Accuracy depends on input quality and calibration:
- Manual dimensions: preserve entered value and user verification flag.
- Calibrated image: require a known reference length and camera/perspective assumptions.
- CAD/BIM import: preserve source units and transformation metadata.
- Laser/device sensor: record device, calibration date, and uncertainty if available.
Every measurement carries `value`, `uncertainty`, `method`, and verification status.

## Performance tiers
- Low: simplified meshes, baked lighting, reduced texture resolution, limited scene complexity.
- Balanced: PBR raster rendering, LOD, occlusion culling, texture streaming.
- High: higher texture resolution, shadows, reflections, optional path-traced still export.
- Device capability detection chooses defaults; users can override. Do not silently degrade measurement precision to improve rendering.
