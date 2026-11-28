# WORTHY CONTROL — Local Reconciliation Master

**State:** Local source inventory and initial hierarchy extraction completed; external-source reconciliation and lowest-level status adjudication remain open.  
**Authority:** Local working control master. The owner-designated external/live master has not been located or confirmed in the inspected workspace.  
**Rule:** Unknown remains unknown until an authoritative record proves otherwise.

## Record schema

Each lowest-level planning record will be reconciled with:

`record_id`, `parent_id`, `title`, `source_path`, `authority_class`, `development_state`, `approval_state`, `verification_state`, `dependency_state`, `evidence_refs`, `conflict_refs`, `last_verified_at`, and `owner_authority`.

## Evidence policy

- A filename is not evidence of its own status.
- `Final`, `Approved`, `Complete`, `Verified`, and `Reconciled` are filename claims until linked to supporting evidence.
- Complete requires documented child evidence and a satisfied acceptance condition.
- Approved requires an explicit approval record or authoritative approval field.
- Verified requires a verification record, test result, audit, or equivalent evidence tied to the record.
- Conflicts remain visible until resolved by an authoritative decision.

## Linked evidence

- [Source inventory JSON](./AIWO_Source_Inventory.json)
- [Source inventory report](./AIWO_Source_Inventory_Report.md)
- [Volume and Part reconciliation](./AIWO_VOLUME_AND_PART_RECONCILIATION.md)
- [AIWO reconciliation status](./AIWO_CONTROL_Reconciliation_Status.md)
- [AIWO-Master-Scope-PRO-v1.1](../../../../Legacy/00%20%E2%80%94%20Master%20Planning%20Index%20%26%20Governance/AIWO-Master-Scope-PRO-v1.1.txt)
- [Hierarchy inventory](./AIWO_Hierarchy_Inventory.md)
- [Hierarchy coverage gaps](./AIWO_Hierarchy_Coverage_Gaps.md)
- [Application specification and Codex handover](./AIWO_APPLICATION_HANDOVER_SPEC.md)
- [Initial 130-workstream ledger](./AIWO_Baseline_130_Initial_Ledger_Report.md)
- [Part 02 / Part 13 registry extraction](./AIWO_Registry_Extract_Report.md)
- [Part 02 function-level status ledger](./AIWO_Functionality_Status_Ledger_Report.md)
- [C12 source reconciliation](./AIWO_C12_Reconciliation.md)

## Reconciliation snapshot

- The local hash audit found 1,137 files under `Legacy` and 923 files under the curated framework at the time of the scan. Every unique Legacy SHA-256 had at least one matching framework file; no byte-identical duplicate group was found within the framework at that scan. This establishes local byte-content presence only, not complete Drive recovery, correct semantic mapping, authority, or status.
- The scope document says 12 domains, 130 baseline deliverables, and 8 volumes. The local Parts 01–12 contain 130 numbered workstream folders (`01.01`–`12.130`) when the separate `01.00` supporting collection is excluded; Part 13 contains seven additional research workstreams. This reconciles the observed 138-directory arithmetic, but the original approved title crosswalk and eight-volume placement (especially Part 08) remain to be verified.
- Part 02 and Part 13 local workbook/CSV data have been extracted read-only with source hashes. Part 02 includes a C01–C11 registry of 937 function candidates, a separate 126-row C12 draft candidate set, and a newer MFR-001 workbook stating “baseline review pending,” “authoritative master functionality registry supplied and mapped” blocked, and no live implementation verification. These are subordinate functionality records and must not be mistaken for the 130 planning workstreams or original owner-approved scope.
- The 937-row C01–C11 register contains 937 unique function IDs. Its recorded individual fields are Proposed (937), Unvalidated feasibility (937), Unclassified priority (937), Uncommitted release (937), Not started implementation (937), Pending verification (937), Open individual review (937), and Not approved release (937). Family strategic status is separately Approved (827) and Review open (110). These are workbook assertions with explicit non-approved individual status, not independent owner verification.
- C12 source counts remain unreconciled: the draft supplement has 86 data rows; the v1.1 consolidation separates 86 alternatives and 6 historical records, labels the consolidated result Part 03 HOLD, and records an estimate discrepancy of 110 versus 108; a separate acceptance workbook reports 126 draft candidates but says 120 are not enumerated. The detailed conflict is recorded in [C12 reconciliation](./AIWO_C12_Reconciliation.md).
- A source handover record states cloud-only source files were not present in its local bundle and the original C12 descriptions were not fully recovered. The complete Drive audit is therefore not yet evidenced.
- Filename status words are treated as unverified claims. Development, approval, verification, and dependency remain separate dimensions.

## Completion calculation protocol

No project/Part completion percentage is published until the source denominator and child mapping are reconciled. Once frozen, compute each dimension separately as `evidence-qualified children meeting that dimension / eligible reconciled children`. Publish the denominator, exclusions, unknown/conflicted counts, source snapshot ID, rule version, and evidence references alongside every roll-up. A record with no admissible evidence is `unknown`, not incomplete-by-assumption or complete-by-filename.

## Unresolved control items

1. Reconcile the scope’s 12-domain statement against the preserved Part 13 research hierarchy.
2. Reconcile the 130 baseline deliverables against the observed numbered workstream and control entries.
3. Resolve authority among versioned, approved, provisional, recovery, and `.copy` records.
4. Inspect lowest-level status and dependency evidence before calculating completion.
5. Locate or formally replace the external/live WORTHY CONTROL master if one exists outside this workspace.
