# Development gates

## Gate 0 — foundation decisions
- Confirm supported OS versions and minimum device tiers.
- Approve Qt licensing/deployment model.
- Select geometry kernel after evaluating robust 2D constraints and 3D solids.
- Select renderer after mobile GPU/device benchmarks.
- Define project file format and backup/recovery policy.
- Complete legal review for all bundled data sources.

## Gate 1 — vertical slice
- Create project, levels, rooms, walls, doors, windows.
- Accurate metric/imperial entry and unit tests.
- 2D plan editing with snapping, constraints, undo/redo.
- Persist and reopen project offline.

## Gate 2 — 3D and navigation
- Generate 3D scene from semantic geometry.
- PBR material application and camera controls.
- Desktop orbit/walk and mobile touch navigation.
- LOD and quality tiers.

## Gate 3 — catalogue and inspiration
- SQLite FTS search, filters, source/licence display.
- Importer quarantine and rights review.
- First approved CC0 content pack.
- Paint catalogues via authorized imports only.

## Gate 4 — local AI
- Similar-project retrieval over explicitly opted-in projects.
- Local inference model evaluation against device tiers.
- Training opt-in separate from retrieval; deletion/revocation tests.
- No network access in production runtime.

## Gate 5 — release readiness
- Geometry regression tests, export validation, crash recovery.
- Security review of import pipeline and private storage.
- Performance and battery testing across target hardware.
- Accessibility and localization review.
