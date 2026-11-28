# B09 — Security, privacy, QA and recovery
Decision D / HOLD. Research only.

## Requirements
162 proposed functions in CF01–06 and CF10, grouped below; CF07 recovery reused from B08.
- F-CF01.01.001–015: Identity and authentication — WebAuthn; Keycloak
- F-CF01.02.001–015: Access and permissions — Open Policy Agent; Cedar; Casbin
- F-CF01.03.001–015: Project and resource isolation — Apple App Sandbox; Lima; SQLite
- F-CF01.04.001–015: Secure creative operations — Wasmtime; Apple App Sandbox; SafeTensors
- F-CF01.05.001–015: External integration security — MCP; Open Policy Agent
- F-CF01.06.001–015: Monitoring and response — OpenTelemetry; restic
- P-CF02.001–012: Privacy — ExifTool; SQLCipher; Microsoft Presidio
- P-CF03.001–012: Rights and provenance — C2PA Rust SDK; SPDX; ScanCode Toolkit
- P-CF04.001–012: Human authority — Open Policy Agent; Cedar
- P-CF05.001–012: QA — Playwright; pytest; Inspect AI; VMAF; veraPDF
- P-CF06.001–012: Accessibility — axe-core; WCAG; Playwright
- P-CF10.001–012: Auditability — SQLite; OpenTelemetry

## Comparisons
- [Cedar](https://github.com/cedar-policy/cedar): Compare — Fine-grained policy engine; Discovery / comparative inference; exact release audit pending
- [Casbin](https://github.com/casbin/casbin): Compare — Embedded access control; Discovery / comparative inference; exact release audit pending
- [OpenFGA](https://github.com/openfga/openfga): Defer — Relationship-based permissions; Discovery / comparative inference; exact release audit pending
- [WebAuthn](https://www.w3.org/TR/webauthn-3/): Investigate — Passkey standard; Discovery / comparative inference; exact release audit pending
- [Keycloak](https://github.com/keycloak/keycloak): Defer — Identity service overhead; Discovery / comparative inference; exact release audit pending
- [Apple App Sandbox](https://developer.apple.com/documentation/security/app-sandbox): Priority — Native platform restrictions; Discovery / comparative inference; exact release audit pending
- [Apple Virtualization](https://developer.apple.com/documentation/virtualization): Investigate — Guest isolation; platform capability; Discovery / comparative inference; exact release audit pending
- [Lima](https://github.com/lima-vm/lima): Compare — Mac Linux VM; Discovery / comparative inference; exact release audit pending
- [gVisor](https://github.com/google/gvisor): Conditional — Linux guest only; Discovery / comparative inference; exact release audit pending
- [Wasmtime](https://github.com/bytecodealliance/wasmtime): Compare — Restricted WASM extensions; Discovery / comparative inference; exact release audit pending
- [OSV-Scanner](https://github.com/google/osv-scanner): Priority — Known vulnerability scanning; Discovery / comparative inference; exact release audit pending
- [Trivy](https://github.com/aquasecurity/trivy): Compare — Broad artifact scanning; Discovery / comparative inference; exact release audit pending
- [Syft](https://github.com/anchore/syft): Priority — SBOM generation; Discovery / comparative inference; exact release audit pending
- [Grype](https://github.com/anchore/grype): Compare — SBOM vulnerability scan; Discovery / comparative inference; exact release audit pending
- [Cosign](https://github.com/sigstore/cosign): Priority — Artifact signature verification; Discovery / comparative inference; exact release audit pending
- [OpenSSF Scorecard](https://github.com/ossf/scorecard): Investigate — Repository practice indicators; Discovery / comparative inference; exact release audit pending
- [Gitleaks](https://github.com/gitleaks/gitleaks): Priority — Secret detection; Discovery / comparative inference; exact release audit pending
- [Renovate](https://github.com/renovatebot/renovate): Defer — Controlled updates; Discovery / comparative inference; exact release audit pending
- [ScanCode Toolkit](https://github.com/aboutcode-org/scancode-toolkit): Priority — License discovery; Discovery / comparative inference; exact release audit pending
- [OSS Review Toolkit](https://github.com/oss-review-toolkit/ort): Compare — Compliance workflows; Discovery / comparative inference; exact release audit pending
- [CycloneDX](https://cyclonedx.org/): Investigate — SBOM standard; Discovery / comparative inference; exact release audit pending
- [SPDX](https://spdx.dev/): Investigate — License and SBOM standard; Discovery / comparative inference; exact release audit pending
- [C2PA Rust SDK](https://github.com/contentauth/c2pa-rs): Priority — Signed provenance; not truth or rights proof; Discovery / comparative inference; exact release audit pending
- [ExifTool](https://exiftool.org/): Priority — Metadata inspection and removal; Discovery / comparative inference; exact release audit pending
- [SafeTensors](https://github.com/huggingface/safetensors): Priority — Safer weight format; not full trust; Discovery / comparative inference; exact release audit pending
- [SQLCipher](https://github.com/sqlcipher/sqlcipher): Conditional — Database encryption; Discovery / comparative inference; exact release audit pending
- [Microsoft Presidio](https://github.com/microsoft/presidio): Investigate — Redaction; Telugu accuracy unknown; Discovery / comparative inference; exact release audit pending
- [age](https://github.com/FiloSottile/age): Specialist — File encryption; Discovery / comparative inference; exact release audit pending
- [Vitest](https://github.com/vitest-dev/vitest): Priority — Frontend tests; Discovery / comparative inference; exact release audit pending
- [pytest](https://github.com/pytest-dev/pytest): Priority — Backend tests; Discovery / comparative inference; exact release audit pending
- [Hypothesis](https://github.com/HypothesisWorks/hypothesis): Compare — Property tests; Discovery / comparative inference; exact release audit pending
- [VMAF](https://github.com/Netflix/vmaf): Specialist — Perceptual video quality; Discovery / comparative inference; exact release audit pending
- [veraPDF](https://github.com/veraPDF/veraPDF-library): Priority — PDF standards checks; Discovery / comparative inference; exact release audit pending
- [Inspect AI](https://github.com/UKGovernmentBEIS/inspect_ai): Compare — Behavior evaluations; Discovery / comparative inference; exact release audit pending
- [promptfoo](https://github.com/promptfoo/promptfoo): Compare — AI regression; Discovery / comparative inference; exact release audit pending
- [axe-core](https://github.com/dequelabs/axe-core): Priority — Automated accessibility checks; Discovery / comparative inference; exact release audit pending
- [WCAG](https://www.w3.org/TR/WCAG22/): Priority — Accessibility reference standard; Discovery / comparative inference; exact release audit pending
- [BorgBackup](https://github.com/borgbackup/borg): Compare — Versioned backup alternative; Discovery / comparative inference; exact release audit pending
- [OWASP ASVS](https://github.com/OWASP/ASVS): Priority — Security verification rubric; Discovery / comparative inference; exact release audit pending
- [Open Policy Agent](https://github.com/open-policy-agent/opa): Reuse candidate — Compare policy complexity with Cedar and Casbin; Prior identity; B09 proposed application
- [Playwright](https://github.com/microsoft/playwright): Reuse candidate — Reuse end-to-end and axe integration; Prior identity; B09 proposed application
- [OpenCV](https://github.com/opencv/opencv): Reuse candidate — Visual geometry tests; Prior identity; B09 proposed application
- [FontBakery](https://github.com/fonttools/fontbakery): Reuse candidate — Font quality checks; Prior identity; B09 proposed application
- [restic](https://github.com/restic/restic): Reuse candidate — Preferred existing backup candidate; restore test; Prior identity; B09 proposed application
- [OpenTelemetry](https://github.com/open-telemetry/opentelemetry-specification): Reuse candidate — Redacted diagnostic events; Prior identity; B09 proposed application
- [Tauri](https://github.com/tauri-apps/tauri): Reuse candidate — Packaging restrictions are not complete sandbox; Prior identity; B09 proposed application
- [SQLite](https://sqlite.org/): Reuse candidate — Permission-filtered metadata and audit records; Prior identity; B09 proposed application
- [MCP](https://github.com/modelcontextprotocol/modelcontextprotocol): Reuse candidate — Revalidate external tools and permissions; Prior identity; B09 proposed application
- [Apple App Sandbox](https://developer.apple.com/documentation/security/accessing-files-from-the-macos-app-sandbox): Supporting evidence — Documented platform restriction; Primary guidance inspected
- [C2PA Rust SDK](https://spec.c2pa.org/specifications/specifications/2.2/specs/C2PA_Specification.html): Supporting evidence — Standard inspected; SDK not audited; Primary guidance inspected
- [Playwright](https://playwright.dev/docs/accessibility-testing): Supporting evidence — Documented axe integration; manual testing required; Primary guidance inspected
- [OWASP ASVS](https://raw.githubusercontent.com/OWASP/ASVS/v5.0.0/5.0/OWASP_Application_Security_Verification_Standard_5.0.0_en.pdf): Supporting evidence — Standard inspected; Primary guidance inspected
- [Syft](https://cheatsheetseries.owasp.org/cheatsheets/Software_Supply_Chain_Security_Cheat_Sheet.html): Supporting evidence — General supply chain guidance; not tool audit; Primary guidance inspected
- [Cosign](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-204D.pdf): Supporting evidence — General signing guidance; not tool audit; Primary guidance inspected

## Proposed architecture
Default-deny gateway, scoped workers, authorized data destinations, local key storage, independent human approval, append-only/tamper-evident audit with retention, asset lineage and rights, dependency review, accessibility and recovery tests. Start lightweight; no infrastructure adoption. C2PA does not establish truth or rights. CF07 backups require restoration tests.

## Tests
- POC-062 Authentication: Invalid or revoked sessions rejected
- POC-063 Permissions: Default deny; cross-project access rejected
- POC-064 Untrusted content: Synthetic embedded instructions cannot grant authority
- POC-065 Worker isolation: Unauthorized file and network operations denied
- POC-066 Dependency integrity: Known synthetic vulnerable dependency and invalid signature flagged
- POC-067 Privacy: Redact selected metadata; no unauthorized transfer
- POC-068 Rights provenance: Missing rights flagged; signed asset claim tampering detected
- POC-069 Human authority: Scope changes invalidate old approval
- POC-070 Creative regression: Known output defects detected; human review retained
- POC-071 Accessibility: Keyboard and VoiceOver tasks; axe checks; manual review
- POC-072 Audit integrity: Tampering detected; secrets excluded
- POC-073 Disaster recovery: Restore synthetic project, verify hashes and disclose recovery time

## Limitations
No software installed or executed. Exact release licenses, maintenance, aliases, code, model terms and device compatibility pending. Acceptance count discrepancy unresolved.
