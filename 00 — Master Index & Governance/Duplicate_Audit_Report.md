# Framework Duplicate Audit — Historical Cleanup Record

> Historical cleanup record. Its counts below are preserved as the earlier 1,396-file cleanup snapshot, not current framework counts. The current local SHA-256 inventory (2026-11-28 UTC) reports 932 framework files, 932 unique framework hashes, and zero exact duplicate hash groups. This verifies byte-identical uniqueness only; it does not establish semantic deduplication or Drive-wide coverage. See [current readiness audit](./FINAL_RELEASE_AUDIT.md).

## Scope

Exact-content duplicate audit across all files in the professional planning Bible, followed by an approved cleanup and structural reorganization.

## Results before cleanup

| Measure | Result |
|---|---:|
| Total professional files scanned before this report | 1,396 |
| Unique content hashes | 882 |
| Exact duplicate hash groups | 178 |
| Files participating in duplicate groups | 692 |
| Additional instances beyond one representative per group | 514 |

## Interpretation

The duplicate count is expected for this project because the professional Bible intentionally preserves:

- final, milestone, pre-change, and recovery package versions;
- extracted ZIP contents alongside the original ZIP;
- branch, checkpoint, handover, and qualification evidence;
- the same register in multiple Part-specific evidence contexts;
- renamed professional deliverables whose content is unchanged from a legacy source;
- backup copies explicitly marked `.copy`, `Recovery`, `Checkpoint`, or similar.

Repeated basenames are also expected in checkpoint trees because the same evidence-register filename is scoped to a different qualification run or dated package.

## Cleanup completed

- 514 exact duplicate instances were removed after the dry-run plan was reviewed.
- One canonical valid file was retained for each content hash.
- Final professional Bible count after reference promotion and navigation cleanup: 900 files.
- Final unique content hashes: 900.
- Final exact duplicate groups: 0.
- Legacy source files were not changed.
- Primary reference files were promoted to their owning Part roots; unique branch and historical records were retained.

## QA status

**PASS — canonical content is unique and the active tree is separated from historical source material.** Any future cleanup should be recorded in this report and validated by hash before deletion.
