# AIWO — Volume and Part Reconciliation Register

This register compares the eight volumes named by AIWO-Master-Scope-PRO-v1.1 with the local Part hierarchy. It is a reconciliation aid, not an owner decision.

| Scope volume | Current Part coverage | Reconciliation state |
|---|---|---|
| Product Vision & Functionality | Parts 01–02 | Plausible mapping from titles and scope; original volume-to-Part crosswalk not yet located |
| Website & UX | Part 03 | Plausible mapping; validate source packages and approvals |
| Use-Case & Workflow Atlas | Part 04 | Plausible mapping; validate workflow IDs and dependencies |
| AI & Creative Intelligence | Part 05 | Plausible mapping; validate expert-lens and context records |
| Technical & Production Architecture | Parts 06–07 | Plausible mapping; reconcile document-model authority with IDEAFRAME |
| Security, Reliability & Quality | Parts 09–10 | Plausible mapping; validate rights, QA, and release evidence |
| Development & Implementation | Part 11 | Plausible mapping; validate priorities, feasibility, and delivery records |
| Master Registry, Decisions & Governance | Part 12 | Plausible mapping; validate decision and synchronization authorities |

## Baseline identifier reconciliation

The controlling scope says 12 domains and 130 baseline deliverables. The local hierarchy has 12 Parts whose numbered workstream folders form the sequence `01.01` through `12.130` (130 entries) when the separate `01.00` source/consolidation folder is excluded. Part 13 has seven research workstreams and remains separately preserved. Thus the observed 138 workstream directories are accounted for structurally as 130 candidate baseline entries + one `01.00` supporting collection + seven Part 13 research entries.

This resolves the arithmetic, not yet the semantic/authority reconciliation. Each candidate baseline entry still needs comparison to an authoritative original deliverable title/identifier record and its lowest-level source documents. No status may be inferred from the folder. See [initial 130-item ledger](./AIWO_Baseline_130_Initial_Ledger_Report.md).

## Volume placement gap

The local Parts 01–12 yield 130 numbered entries, but the eight named volumes do not yet have an authoritative crosswalk to all twelve Parts. In particular, Part 08 — Brand, Library & Creative Knowledge is not assigned in the working volume table above. Part 13 — Technology Intelligence & Research is present in Legacy and the curated framework but is not one of the 12 Parts described by the scope count. Do not assign Part 08 or Part 13 to a volume as an approved fact until the original volume contents or an owner-approved mapping is located.

## Additional working Part

Part 13 — Technology Intelligence & Research is present in both the Legacy and curated hierarchies. The controlling scope describes research as a capability within the eight volumes but does not list it as a separate volume. It must remain preserved while its ownership and baseline relationship are verified against original records.

## Required reconciliation decisions

- Verify the 130 candidate IDs/titles against the original baseline list. Current folder numbering reconciles 130 candidate baseline workstreams plus the distinct 01.00 and Part 13 folders.
- Locate the original volume contents/crosswalk and reconcile the currently unplaced Part 08 and supplementary Part 13.
- Identify the authoritative source for each deliverable where multiple `Final`, `Approved`, `Reconciled`, checkpoint, recovery, and `.copy` records exist.
- Attach approval and verification evidence to each lowest-level record before calculating parent completion.
