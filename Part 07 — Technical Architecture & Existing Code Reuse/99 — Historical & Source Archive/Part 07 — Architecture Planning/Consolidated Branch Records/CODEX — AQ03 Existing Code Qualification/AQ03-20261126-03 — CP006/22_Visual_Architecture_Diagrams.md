# Editable Mermaid diagrams

```mermaid
flowchart LR
  W[Worthy editor model] --> J{Document and approvals boundary}
  R[Robot recipe preview] --> J
  J -. Adapter qualification .-> I[IDEAFRAME document and render job]
  I --> Q[Scoped technical QA]
```

```mermaid
flowchart TD
  T[63 pinned branch trees] --> H[Git blob deduplication]
  H --> B[Selective source-body inspection]
  B --> E[E3 scoped evidence]
  E --> G[Requirement trace]
  G -. Runtime unavailable .-> A[Acceptance qualification pending]
```

