# B11 — C06 provisional branch handover

To the AIWO Master Product Architect and owner. All 79 functionality and 79 acceptance proposals are packaged; none is promoted to approved status. B09 remains authoritative.

## Integration
Use exact working IDs and previous_row_sha256 from the two delta CSVs. Fingerprints are SHA-256 of UTF-8 JSON with sorted keys, ensure_ascii=False and compact separators, on original CSV row dictionaries. Reject conflicts and apply only changed_fields_json. Do not overwrite B09 or B10. Reverify combined inventory and untouched rows. Preserve original wording and historical evidence. Dashboard is intentionally B09 counts because partial proposals are not counted as Reviewed — proposed.

## Verification and open gates
{
  "release_status": "Packaged provisional branch; integration review required; not approved or production validated",
  "baseline_recovery_sha256": "536e69b945889bd315821eb88e26244ec422764047c49ec74ca4e11527db2bd6",
  "prior_proposal_recovery_sha256": "7270c2971f097ab2b3fedd678fdb5cf27552982775e11f8996541246e7b9b54f",
  "branch_sha256": "c6f4dd3d8d14129abd7b7270cec18462150dcba28bee52e918c41dea92945d42",
  "record_verification": {
    "Functions": {
      "original_records": 1244,
      "delta_records": 79,
      "untouched_rows": 1165,
      "changed_cells": 632,
      "fingerprints_passed": 79
    },
    "Acceptance": {
      "original_records": 1453,
      "delta_records": 79,
      "untouched_rows": 1374,
      "changed_cells": 316,
      "fingerprints_passed": 79
    }
  },
  "original_total": 2697,
  "proposal_registers_byte_identical_to_prior": 6,
  "original_worksheets": [
    "Dashboard",
    "Functions",
    "Acceptance",
    "Sources",
    "Findings",
    "C02 Trace",
    "B07 QA",
    "C03 Trace",
    "B08 QA",
    "C04 Trace",
    "B09 QA"
  ],
  "other_worksheets_values_formulas_caches_unchanged": true,
  "dashboard_formulas": {
    "B4": "COUNTA(Functions!A2:A1245)",
    "C4": "COUNTIF(Functions!K2:K1245,\"Reviewed — proposed\")",
    "D4": "B4-C4",
    "B5": "COUNTA(Acceptance!A2:A1454)",
    "C5": "COUNTIF(Acceptance!J2:J1454,\"Reviewed — proposed\")",
    "D5": "B5-C5"
  },
  "dashboard_cached_values": {
    "B4": 1244,
    "C4": 261,
    "D4": 983,
    "B5": 1453,
    "C5": 265,
    "D5": 1188
  },
  "primary_distribution": {
    "D46": 47,
    "D60": 22,
    "D59": 10
  },
  "QA1": "Prior individual semantic self-review retained unchanged; historical closure still open; no new semantic adjudication in packaging turn.",
  "QA2": "Recomputed 158 fingerprints from original CSV records; applied exact allowed fields in memory and compared all populated workbook cells, all untouched worksheets, formula text and dashboard caches; ZIP CRC passed.",
  "limitations": [
    "Exact Part07 mapping, historical expert identities, workflow gate closure, CPI historical equivalence remain unresolved.",
    "Owner approval and independent verification pending; no application tests.",
    "Static workbook readback, not Excel runtime or visual formatting equivalence test.",
    "Dashboard counts only Reviewed — proposed, not partial proposals."
  ],
  "remote_verification": "See delivery response for post-upload byte comparisons."
}

The six CSVs and existing branch were not rewritten. Prior proposal archive remains separately preserved in Drive (1SsYTio_HYJUSuOsOUFwrrEae1jDXCy8E). Review unresolved trace gates before promoting or integrating as final. No production changes.
