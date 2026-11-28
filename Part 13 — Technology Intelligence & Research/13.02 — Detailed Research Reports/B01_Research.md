# B01 — Creative intelligence

Backfill from the verified B04 workbook, not a verbatim transcript. Decision D / HOLD.

## Conclusion
One controlled orchestrator; assistant optional. Source audit and PoC pending.

## Evaluations
| Evaluation ID | Resource ID | Batch | Resource | Recommendation | Reason / limitation | Evidence level | Source URL | Next action | Decision status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EV-001 | WT-001 | B01 | Hermes Agent | Retain candidate | Persistent skills and memory; constrain execution | Prior chat synthesis; source link not freshly audited | https://github.com/NousResearch/hermes-agent | Check source, license, dependencies and PoC | Provisional |
| EV-002 | WT-002 | B01 | OpenClaw | Compare | Overlaps Hermes; sandbox review | Prior chat synthesis; source link not freshly audited | https://github.com/openclaw/openclaw | Check source, license, dependencies and PoC | Provisional |
| EV-003 | WT-003 | B01 | Nod | Defer | Overlapping infrastructure | Prior chat synthesis; source link not freshly audited | https://github.com/n8n-io/nod | Check source, license, dependencies and PoC | Provisional |
| EV-036 | WT-036 | B01 | LangGraph | Compare | Explicit state and approval gates | Prior chat synthesis; source link not freshly audited | https://github.com/langchain-ai/langgraph | Check source, license, dependencies and PoC | Provisional |
| EV-037 | WT-037 | B01 | Pydantic AI | Compare | Typed tools and structured output | Prior chat synthesis; source link not freshly audited | https://github.com/pydantic/pydantic-ai | Check source, license, dependencies and PoC | Provisional |
| EV-038 | WT-038 | B01 | MLX-VLM | Investigate | Mac multimodal inference | Prior chat synthesis; source link not freshly audited | https://github.com/Neywa-Labs/mlx-vlm | Check source, license, dependencies and PoC | Provisional |
| EV-039 | WT-039 | B01 | MLX LM | Investigate | Mac language inference | Prior chat synthesis; source link not freshly audited | https://github.com/ml-explore/mlx-lm | Check source, license, dependencies and PoC | Provisional |
| EV-066 | WT-066 | B01 | llama.cpp | Investigate | Local inference | Prior chat synthesis; source link not freshly audited | https://github.com/ggml-org/llama.cpp | Check source, license, dependencies and PoC | Provisional |
| EV-067 | WT-067 | B01 | MLX | Investigate | Apple Silicon framework | Prior chat synthesis; source link not freshly audited | https://github.com/ml-explore/mlx | Check source, license, dependencies and PoC | Provisional |

## Proposed requirement mappings
| Requirement ID | Capability | Functions represented | Candidate names | Candidate IDs | Qualification | Source |
| --- | --- | --- | --- | --- | --- | --- |
| C01.01 | Intent understanding | 15 | Pydantic AI; MLX-VLM | WT-037; WT-038 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C01.02 | Creative direction | 14 | Pydantic AI | WT-037 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C01.03 | Expertise | 13 | Hermes Agent | WT-001 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C01.04 | Evaluation | 21 | Pydantic AI; MLX-VLM | WT-037; WT-038 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C01.05 | Continuity | 12 | LangGraph; SQLite | WT-036; WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C01.06 | Authorized learning | 10 | Hermes Agent; SQLite | WT-001; WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance |

## Planned tests
| Test ID | Batch | Scenario | Acceptance target | Status | Permission | Evidence / result |
| --- | --- | --- | --- | --- | --- | --- |
| POC-001 | B01 | Intent and creative direction | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-002 | B01 | Structured editable output | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-003 | B01 | Continuity across formats | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-004 | B01 | Approval and memory isolation | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-005 | B01 | Cost and repeatability | Define measurable threshold before run | Not run | Authorization pending |  |

No tests executed. Source, license, security and compatibility qualification pending.
