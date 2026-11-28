# WORTHY CONTROL — Application Specification and Codex Handover

**Status:** Draft for evidence-backed implementation planning  
**Authority:** Derived from `AIWO-Master-Scope-PRO-v1.1`, the existing Part hierarchy, and locally available planning/evidence records.  
**Non-claim:** This document does not assert owner approval, complete Drive recovery, or implementation readiness.

## 1. Product intent

Build WORTHY CONTROL as a professional, selection-first project intelligence and delivery application. It must let an authorized user move from project to Part, baseline deliverable, subpart, phase, task, source document, and verification evidence without losing identifiers, hierarchy, provenance, conflicts, or authority boundaries.

The interface combines:

- Executive Command Center: verified progress, decision queue, blockers, risk, evidence quality, and scope reconciliation.
- Visual Project Atlas: navigable project/Part/deliverable/dependency map with direct selection and drill-down.
- Professional Mission Control: actionable work queues, task ownership, dependencies, evidence capture, and review controls.

WDC-001 and the required 80:20 visual-to-text direction are design constraints, not permission to invent content. Visuals summarize linked records; they never replace source evidence or the full textual record.

### WDC-001 application

- Preserve Obsidian & Porcelain as a working design name, not a logo or identity change.
- Use black and white as dominant theme surfaces; grey supports structure and secondary information. Retain semantic status colors independently of artwork palettes.
- Preserve the documented Hanken Grotesk typography and Telugu fallback, Lucide iconography, centralized design tokens, generous negative space, controlled gloss, calm motion, and reduced-effects/reduced-motion alternatives. Validate readability and localization; do not assume legacy values pass.
- Keep navigation, essential tools, contextual tools, intelligence, and delivery available through consolidated stable capsules. Support Focus, Intelligent, and Professional visibility levels without changing selection, revision, or workspace state.
- The control application's primary workspaces are Executive Command Center, Visual Project Atlas, and Professional Mission Control. They must not replace the Worthy product's Home, Strategy, Studio, and Library baseline or its four editor modes.
- Operationalize the 80:20 requirement at viewport level: for each primary workspace at a reference desktop viewport, allocate approximately 80% of usable first-view area to project state, hierarchy/map, or selected work context, and no more than 20% to explanatory prose and chrome. Measure screenshot pixel area with a documented segmentation rubric; exclude OS/browser chrome and count labels/tooltips as text. Count a visualization as visual only when values remain legible and source-linked. Test tablet/mobile reflow rather than forcing the ratio where it harms usability.

## 2. Readiness gate

Implementation that mutates authoritative plans or presents final completion is blocked until these are resolved:

1. Identify and obtain the owner-designated WORTHY CONTROL live master, or record explicit owner authority to establish this local control master as canonical.
2. Verify the 130 candidate workstream IDs/titles against the original baseline list. Their directory IDs form a 130-item sequence across Parts 01–12; the 138-folder count is 130 candidates + `01.00` + seven Part 13 research workstreams. This is arithmetic reconciliation, not yet title/authority reconciliation.
3. Locate the authoritative volume-to-Part crosswalk. Part 08 is currently unplaced among the eight volume titles, and Part 13's relationship to the 12-domain baseline is not owner-confirmed. Preserve both and all identifiers.
4. Obtain the cloud-only source handover and missing C12 baseline descriptions noted in the source handover evidence; reconcile Drive against local Legacy and framework.
5. Resolve the authoritative document model and IDEAFRAME relationship required by `AIWO-Master-Scope-PRO-v1.1` before final architecture selection.
6. Complete the required branch/repository and existing-code qualification, including recorded M1–M7 evidence; no repository audit or restore test is currently claimed by the cited handover.
7. Confirm identity, access, synchronization target, conflict policy, retention, and recovery authority.

Until then, build only against a clearly marked, read-only local evidence snapshot and do not imply the snapshot is complete.

## 3. Canonical data model

Use stable source identifiers as keys; do not derive identity solely from titles or paths. Suggested normalized entities:

### `PlanningNode`

`id`, `parent_id`, `node_type` (`project|volume|part|deliverable|subpart|phase|task`), `source_id`, `title`, `description`, `source_order`, `canonical_path`, `lifecycle_state`, `created_at`, `updated_at`.

### `EvidenceRecord`

`id`, `planning_node_id`, `evidence_type`, `source_uri_or_path`, `source_hash`, `locator`, `observed_at`, `captured_by`, `authority_class`, `supports_claims[]`, `limitations`, `supersedes_evidence_id`.

### `StatusAssertion`

`id`, `planning_node_id`, `dimension` (`development|approval|verification|dependency`), `value`, `asserted_by`, `asserted_at`, `evidence_ids[]`, `authority_class`, `confidence`, `supersedes_assertion_id`.

Allowed values are dimension-specific and must include `unknown` and `conflicted`. A filename, folder placement, inferred percentage, or unlinked note cannot create an approved/verified assertion.

### `Dependency`

`id`, `from_node_id`, `to_node_id`, `dependency_type`, `state`, `evidence_ids[]`, `notes`.

### `Decision` / `Conflict`

Record question, affected IDs, competing evidence, impact, owner decision, decision date, authority reference, and resolution state. Never silently discard superseded or competing claims.

### `SyncEvent` / `AuditEvent`

Record source cursor/version, import batch, before/after hashes, actor, timestamp, changed IDs, validation results, and rollback reference. Maintain append-only audit history for consequential changes.

## 4. Status and roll-up rules

- Keep development, approval, verification, and dependency as independent dimensions.
- Every assertion links to evidence and authority. If absent, the dimension is `unknown`.
- If authoritative evidence conflicts, state is `conflicted`; do not pick the newest file by timestamp alone.
- A child is complete only when its explicit acceptance criteria are met and evidence is linked.
- Parent completion is computed only from the frozen, reconciled child denominator. Report numerator, denominator, excluded items, and unknown/conflicted counts. Never use file count or filename words as a proxy.
- Preserve distinct measures: document presence, requirements coverage, implementation state, approval state, verification state, and recovery confidence.
- Baseline directory arithmetic is 130 candidate workstreams plus eight retained support/research folders. Title authority, volume mapping, and Part 13 scope relationship remain visible unresolved questions; no normalization by deletion or renumbering.

## 5. Synchronization contract

1. Import to a staging snapshot; never write directly over source files.
2. Hash every file and retain original path, size, timestamps available, and source system identifier.
3. Match records first by stable identifier, then by exact hash, then by reviewed semantic mapping. Fuzzy matches are suggestions only.
4. Preserve every source version and record provenance. De-duplicate storage only for byte-identical payloads while retaining all source locations as provenance links.
5. Validate schema, identifier uniqueness, parent existence, acyclic hierarchy, required evidence links, and unresolved ID collisions before publish.
6. Produce a deterministic diff and conflict report. Require an authorized reviewer for authority/status/scope changes.
7. Publish a versioned snapshot atomically; retain prior snapshot and rollback manifest.
8. Log rejected, skipped, changed, and unchanged records. A sync run with any unreviewed conflicts is not “complete.”

## 6. Interface requirements

- Persistent project context and breadcrumb: Project → Volume → Part → Deliverable → Subpart → Phase → Task.
- Selection-first navigation; selecting any node opens its summary, children, dependencies, source documents, evidence, and status dimensions.
- Executive view: verified rollups only, explicit denominator, unknown/conflict indicators, next decisions, and source freshness.
- Atlas: hierarchy and dependency visualization with filters for authority, state, owner, evidence age, and risk; accessible table/list equivalent.
- Mission Control: assigned work, blocked items, review queue, evidence capture, and decision tasks.
- Record detail: immutable identifier, original title, canonical title if approved, provenance, history, assertions by dimension, and linked evidence.
- Search across identifiers, title, text, source filename, and content; results show match location and source authority.
- Compare view for conflicting versions and proposed changes; no silent overwrite.
- Responsive, keyboard navigable, screen-reader labeled, sufficient contrast, and reduced-motion support.
- WDC-001 and 80:20 visual-to-text are measured per primary workspace at reference viewports using screenshot segmentation; record numerator/denominator and annotated review image. Provide textual alternatives and avoid charts that imply unsupported precision.
- UI distinguishes locally observed facts, imported authoritative facts, derived calculations, and unresolved questions.

## 7. Security, privacy, and recovery

- Least-privilege access; separate read, propose, approve, publish, and administer permissions.
- Encrypt transport and stored sensitive content where supported by the chosen deployment; keep secrets out of source and logs.
- Do not ingest credentials or unrelated personal data from project files.
- Versioned backups must include database, source-object manifest, configuration, schema version, and audit log.
- Recovery acceptance requires a clean-environment restore, integrity/hash validation, hierarchy validation, and documented recovery point/time. A backup existing is not proof of recoverability.
- Preserve the read-only source copy; rollback must restore application state without altering source evidence.

## 8. Acceptance criteria

1. Every imported source item is accounted for as mapped, duplicate-payload provenance, excluded with reason, or unresolved; totals reconcile to the source inventory.
2. Every planning node preserves its source identifier, title, parent relationship, and source locator or is explicitly flagged unresolved.
3. No approval/completion/verification claim appears without a linked authoritative assertion and evidence.
4. Parent metrics reproduce from their recorded child set, rule version, and evidence snapshot.
5. Baseline directory arithmetic reconciles to 130 candidate IDs plus eight retained supporting/research folders; title authority, volume mapping (including Part 08), and Part 13's scope relationship remain unresolved until source evidence or owner decision resolves them.
6. Search, filters, hierarchy drill-down, dependency navigation, history, conflict comparison, and evidence attachment work end-to-end.
7. Sync is idempotent; repeated import creates no accidental duplicate nodes and preserves provenance.
8. Invalid hierarchy, duplicate IDs, missing parents, malformed evidence, and conflicting authoritative assertions are detected and reported.
9. A backup restore passes on a clean environment and restores matching hashes, hierarchy, and audit trail.
10. UI usability/accessibility review confirms selection-first navigation, keyboard access, textual alternatives, and WDC-001/80:20 design constraints.

## 9. Test plan and QA gates

- Unit: schema validation, status rules, roll-up calculation, authority precedence, hash and identity matching.
- Property: acyclic hierarchy, stable IDs, idempotent sync, deterministic roll-ups and diff output.
- Integration: staged import, conflict generation/resolution, publish/rollback, audit capture, evidence linking.
- End-to-end: project-to-task selection path; search-to-evidence; status assertion with approval; conflict review; backup/restore.
- Security: role matrix, unauthorized mutation, secret/log scan, input validation, access boundary tests.
- Data QA pass 1: automated integrity, exact-count reconciliation, hashes, missing nodes, orphan links.
- Independent QA pass 2: separate human/agent review of source mapping, authority/status claims, conflicts, and visual interpretation.
- Release gate: all acceptance criteria evidenced; unresolved issues explicitly accepted by owner or remain release-blocking.

## 10. Engineering sequence

1. Close readiness gates and freeze an authoritative source snapshot.
2. Reconcile IDs/hierarchy and review a signed mapping/conflict report.
3. Approve schema and status vocabulary; build import/validation and audit trail first.
4. Implement read-only navigation and evidence views against real reconciled records.
5. Complete visual design validation against WDC-001 and the 80:20 constraint.
6. Add controlled proposal/approval/publish flows and synchronization only after authority/access decisions.
7. Complete two-pass QA, security review, restore drill, and owner acceptance.
8. Release with versioned source snapshot, generated registry, audit report, recovery runbook, and rollback bundle.

## 11. Current evidence limitations

- The local hash comparison is a file-presence result, not proof of semantic completeness or authority.
- The source handover records cloud-only files and incomplete recovery of the original C12 baseline descriptions.
- Local framework structure has 13 Part folders and 138 workstream folders: 130 candidate baseline IDs across Parts 01–12 plus `01.00` and seven Part 13 research workstreams. Original title authority and volume placement remain unverified.
- External Drive reconciliation, repository qualification, approved status ledger, and restore testing remain unverified.

These limitations must be shown in product UI and release notes until resolved by evidence and owner authority.
