# HomeStudio — Foundation Development Package

Version: 0.1.0 (foundation baseline)  
Status: architecture and scaffold; not production-ready.

## What this package contains
- `docs/`: architecture decisions, UML (PlantUML), UI wireframes, data-ingestion policy, build/run notes.
- `database/`: SQLite schema/migrations, indexes, starter taxonomy/source seeds, sample design records.
- `include/homestudio/`: C++20 domain and service interface contracts.
- `src/`: minimal application entry point and interface placeholders.
- `cmake/`: dependency and platform helper modules.
- `tests/`: starter test target.
- `data/`: source registry and import manifest templates; no unlicensed third-party assets are bundled.

## Important scope boundary
The inspiration database is **pre-structured and seeded**, not populated with a purported copy of the entire internet. No finite project can collect "everything online"; many catalogues and images/models are copyrighted, access-controlled, rate-limited, or governed by distinct database terms. Every imported record must carry source, licence, attribution, retrieval date, hash, and redistribution status. Do not ship `restricted` or `permission_required` records/assets in a public build.

The package includes:
- a global source registry for known source families,
- design vocabulary and starter taxonomies,
- asset, material, palette, paint-brand, paint-colour, room, style, and provenance schemas,
- sample records clearly marked as illustrative,
- an import workflow designed to run on a developer workstation before release.

## Baseline technology choices
- C++20 core, CMake 3.24+
- Qt 6 Widgets/QML as the cross-platform UI baseline (desktop + mobile)
- SQLite with FTS5 for local project/catalogue search
- OpenGL/Vulkan backend abstraction; renderer implementation is a later milestone
- glTF 2.0/GLB runtime asset exchange; IFC 4.3 interoperability boundary
- Catch2 (or GoogleTest) for tests; dependency is optional in this scaffold

These are baseline choices, not irreversible constraints. Keep UI, persistence, geometry, rendering, and AI behind interfaces.

## Build
```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
cmake --build build --parallel
ctest --test-dir build --output-on-failure
```
The initial scaffold intentionally builds without Qt or third-party libraries. Enable the Qt application with:
```bash
cmake -S . -B build -DHOMESTUDIO_WITH_QT=ON
```
If Qt 6 is unavailable, CMake reports a clear configuration error.

## Database
Use SQLite 3.35+ (FTS5 enabled). Apply migrations in lexical order:
```bash
sqlite3 homestudio.db < database/migrations/001_core.sql
sqlite3 homestudio.db < database/migrations/002_inspiration.sql
sqlite3 homestudio.db < database/migrations/003_catalogues_and_provenance.sql
sqlite3 homestudio.db < database/seeds/001_taxonomy.sql
sqlite3 homestudio.db < database/seeds/002_sources.sql
```
Run migrations transactionally in the application migration runner in production. Back up the DB before schema upgrades.

## Privacy / offline guarantees
- No network library is linked into the runtime target by default.
- No filesystem crawler or device-wide media indexer is permitted.
- Import only through explicit user selection or app-owned project folders.
- AI training/retrieval scope is limited to project records explicitly opted in by the user.
- Keep all app data under the app's private data directory; do not request broad storage permissions.
- The source registry is provenance metadata; it is not a runtime network client.

## Data population workflow
1. Obtain dataset directly from the provider or a documented open-data release.
2. Review licence and attribution obligations; record a legal approval decision.
3. Validate file types, schema, size, hashes, malware scan, and asset dimensions.
4. Normalize into staging tables.
5. Deduplicate by provider ID and content hash.
6. Import approved rows into the local catalogue.
7. Preserve source snapshots and licence text in the app's own data directory.
8. Package only assets whose redistribution rights permit it.

See `docs/DATA_INGESTION_AND_LICENSING.md`.

## Not included
- Full production renderer, geometry kernel, AI models/weights, proprietary brand colour data, full commercial furniture catalogues, or full web scrape.
- Certified construction documentation or code-compliance engine.
- Guaranteed metrological accuracy from photographs alone. Measurements require calibrated input, known reference dimensions, or verified manual dimensions.

## Recommended next engineering gate
Before production coding: approve dependency licences, select the geometry kernel and renderer, decide Qt commercial/LGPL deployment strategy, confirm target OS/device matrix, and obtain written rights for commercial paint/furniture datasets.
