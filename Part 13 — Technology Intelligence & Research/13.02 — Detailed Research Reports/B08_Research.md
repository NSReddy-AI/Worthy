# B08 — Infrastructure
Decision D / HOLD. Research only, no execution.

## Sources
RepoMind guides and Worthy acceptance workbook reviewed. P-CF07–09: 36 proposed functions.

## Comparison
| Resource | Recommendation | Rationale | Source |
|---|---|---|---|
| Tauri | Retain conditionally | Native packaging after browser pilot | https://github.com/tauri-apps/tauri |
| SQLite | Retain | One authoritative host; WAL not network filesystem | https://sqlite.org/wal.html |
| Yjs | Retain | Editor CRDT; explicit approval outside CRDT | https://github.com/yjs/yjs |
| LanceDB | Defer | FTS5 first; benchmark semantic need | https://github.com/lancedb/lancedb |
| MLX | Retain | Apple optimized inference; benchmark | https://github.com/ml-explore/mlx |
| llama.cpp | Compare | Local inference baseline | https://github.com/ggml-org/llama.cpp |
| MLX LM | Compare | Mac model runtime | https://github.com/ml-explore/mlx-lm |
| Radix UI | Conditional | React only if selected | https://github.com/radix-ui/primitives |
| Reka UI | Conditional | Vue candidate | https://github.com/unovue/reka-ui |
| Lucide | Retain | Shared icons | https://github.com/lucide-icons/lucide |
| MLX-VLM | Reuse | Vision inference candidate | https://github.com/Neywa-Labs/mlx-vlm |
| Capacitor | Compare | Native packaging after web pilot | https://github.com/ionic-team/capacitor |
| Vue | Priority candidate | Align with existing editor ecosystem | https://github.com/vuejs/core |
| Svelte | Compare | Alternative reactive UI | https://github.com/sveltejs/svelte |
| Automerge | Compare | Alternative CRDT; avoid dual authority | https://github.com/automerge/automerge |
| PowerSync | Defer | Offline SQLite synchronization; backend complexity | https://powersync.com/ |
| ElectricSQL | Defer | Backend reactive sync alternative | https://github.com/electric-sql/electric |
| Dexie.js | Investigate | Offline drafts; browser eviction risk | https://github.com/dexie/Dexie.js |
| sqlite-vec | Compare | Embedded vector extension before LanceDB | https://github.com/asg017/sqlite-vec |
| PostgreSQL | Defer | Server database only if justified | https://www.postgresql.org/ |
| DuckDB | Specialist | Local analytics not project authority | https://github.com/duckdb/duckdb |
| MLX Swift | Investigate | Documented iOS and macOS examples | https://github.com/ml-explore/mlx-swift |
| Ollama | Compare | Convenient model serving; benchmark | https://github.com/ollama/ollama |
| ONNX Runtime | Specialist | Portable inference | https://github.com/microsoft/onnxruntime |
| FastAPI | Priority candidate | Authenticated Mac gateway | https://github.com/fastapi/fastapi |
| restic | Investigate | Versioned backup; restore tests | https://github.com/restic/restic |
| OpenTelemetry | Defer | Metrics and trace standard | https://github.com/open-telemetry/opentelemetry-specification |

## Architecture
Responsive web/PWA first; Mac authenticated gateway, SQLite authoritative, separate hashed assets, browser drafts only, Yjs scoped editing; backup and restore. WebKit storage eviction: https://webkit.org/blog/14403/updates-to-storage-policy/ . No live SQLite database file sync. Native packaging later.

## Traceability
- P-CF07.001–004: Autosave and recovery — SQLite; Yjs; FastAPI
- P-CF07.005–008: Integrity and concurrent edits — SQLite; Yjs; Automerge
- P-CF07.009–012: Backup and reconciliation — restic; SQLite
- P-CF08.001–004: Budget and cost tracking — SQLite; FastAPI
- P-CF08.005–008: Quotas and estimates — FastAPI; SQLite
- P-CF08.009–012: Cleanup and cost history — SQLite; FastAPI
- P-CF09.001–004: Interactive latency — Vue; Tauri; Yjs
- P-CF09.005–008: Rendering and memory — MLX; llama.cpp
- P-CF09.009–012: AI latency and consistency — MLX LM; OpenTelemetry; FastAPI

## Tests
- Offline draft: Disconnect iPhone; reconnect and reconcile edits; disclose unsynced state
- Crash recovery: Interrupt Mac job; recover without duplicate effects
- Backup restore: Restore snapshot and verify hashes and references
- Concurrent edits: Detect conflicting approved revisions before overwrite
- Device responsiveness: Measure touch latency, preview FPS and memory on actual devices
- Local inference: Compare model quality, latency and peak memory on same fixture
- Resource controls: Reject over-budget job and measure cleanup
- Access boundary: Reject unauthenticated requests; no public exposure
- Storage eviction: Simulate cache loss; authoritative project remains recoverable

## Limitations
No code/license audit for all candidates, no device testing, no approval. Alias audit pending. Acceptance count discrepancy unresolved.
