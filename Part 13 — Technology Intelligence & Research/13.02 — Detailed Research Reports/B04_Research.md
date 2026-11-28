# B04 — Image editing and generation

Backfill from the verified B04 workbook, not a verbatim transcript. Decision D / HOLD.

## Conclusion
ComfyUI retained; FLUX.2 4B and MFlux compare; masks and restoration specialists. Source audit and PoC pending.

## Evaluations
| Evaluation ID | Resource ID | Batch | Resource | Recommendation | Reason / limitation | Evidence level | Source URL | Next action | Decision status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EV-026 | WT-026 | B04 | SAM2 | Compare | SAM2.1 checkpoint evaluation | Prior chat synthesis; source link not freshly audited | https://github.com/facebookresearch/sam2 | Check source, license, dependencies and PoC | Provisional |
| EV-027 | WT-027 | B04 | rembg | Retain candidate | Routine removal | Prior chat synthesis; source link not freshly audited | https://github.com/danielgatis/rembg | Check source, license, dependencies and PoC | Provisional |
| EV-028 | WT-028 | B04 | ComfyUI | Retain candidate | Model workflow orchestration | Prior chat synthesis; source link not freshly audited | https://github.com/Comfy-Org/ComfyUI | Check source, license, dependencies and PoC | Provisional |
| EV-029 | WT-029 | B04 | OpenCV | Retain candidate | Computer vision operations | Prior chat synthesis; source link not freshly audited | https://github.com/opencv/opencv | Check source, license, dependencies and PoC | Provisional |
| EV-043 | WT-043 | B04 | GIMP | Investigate | Advanced raster editing | Prior chat synthesis; source link not freshly audited | https://www.gimp.org/ | Check source, license, dependencies and PoC | Provisional |
| EV-044 | WT-044 | B04 | Krita | Investigate | Painting and brushes | Prior chat synthesis; source link not freshly audited | https://krita.org/ | Check source, license, dependencies and PoC | Provisional |
| EV-068 | WT-068 | B04 | OpenColorIO | Investigate | Color management | Prior chat synthesis; source link not freshly audited | https://github.com/AcademySoftwareFoundation/OpenColorIO | Check source, license, dependencies and PoC | Provisional |
| EV-073 | WT-073 | B04 | libvips | Investigate | Image processing | Prior chat synthesis; source link not freshly audited | https://github.com/libvips/libvips | Check source, license, dependencies and PoC | Provisional |
| EV-074 | WT-074 | B04 | FLUX.2 | Compare 4B first | 4B Apache 2.0; larger weights restricted; Mac benchmark pending | Primary documentation | https://github.com/black-forest-labs/flux2 | Audit source and license; authorized PoC | Provisional |
| EV-075 | WT-075 | B04 | MFlux | Compare | MLX native runtime; model support varies | Primary documentation | https://github.com/mflux-community/mflux | Audit source and license; authorized PoC | Provisional |
| EV-076 | WT-076 | B04 | ComfyUI-RMBG | Investigate | Multiple mask models; custom-node execution and dependency risk | Primary documentation | https://github.com/1038lab/ComfyUI-RMBG | Audit source and license; authorized PoC | Provisional |
| EV-077 | WT-077 | B04 | Diffusers | Compare | Programmatic inference alternative; Mac compatibility pending | Discovery lead | https://github.com/huggingface/diffusers | Audit source and license; authorized PoC | Provisional |
| EV-078 | WT-078 | B04 | SAM3 | Compare | Semantic segmentation candidate; license and Mac tests pending | Discovery lead | https://github.com/facebookresearch/sam3 | Audit source and license; authorized PoC | Provisional |
| EV-079 | WT-079 | B04 | BiRefNet | Compare | Fine edge extraction; compare to rembg | Discovery lead | https://github.com/ZhengPeng7/BiRefNet | Audit source and license; authorized PoC | Provisional |
| EV-080 | WT-080 | B04 | GEGL | Investigate | Reusable image operations; embedding audit pending | Discovery lead | https://gegl.org/ | Audit source and license; authorized PoC | Provisional |
| EV-081 | WT-081 | B04 | Krita AI Diffusion | Investigate | AI painting workflow reference; plugin security pending | Discovery lead | https://github.com/Acly/krita-ai-diffusion | Audit source and license; authorized PoC | Provisional |
| EV-082 | WT-082 | B04 | Real-ESRGAN | Investigate | Upscaling may invent details; preserve original | Discovery lead | https://github.com/xinntao/Real-ESRGAN | Audit source and license; authorized PoC | Provisional |
| EV-083 | WT-083 | B04 | LaMa | Investigate | Masked removal; check artifact quality | Discovery lead | https://github.com/advimman/lama | Audit source and license; authorized PoC | Provisional |
| EV-084 | WT-084 | B04 | Grounding DINO | Investigate | Text-directed object selection; benchmark accuracy | Discovery lead | https://github.com/IDEA-Research/GroundingDINO | Audit source and license; authorized PoC | Provisional |
| EV-085 | WT-028 | B04 | ComfyUI | Retain | Workflow orchestration, not the image model | Prior research + provisional comparison | https://github.com/Comfy-Org/ComfyUI | Audit and compare on same fixtures | Provisional |
| EV-086 | WT-026 | B04 | SAM2 | Retain baseline | Compare segmentation and license against SAM3 | Prior research + provisional comparison | https://github.com/facebookresearch/sam2 | Audit and compare on same fixtures | Provisional |
| EV-087 | WT-027 | B04 | rembg | Retain baseline | Compare alpha edge quality against BiRefNet | Prior research + provisional comparison | https://github.com/danielgatis/rembg | Audit and compare on same fixtures | Provisional |
| EV-088 | WT-029 | B04 | OpenCV | Retain | Geometric and deterministic operations | Prior research + provisional comparison | https://github.com/opencv/opencv | Audit and compare on same fixtures | Provisional |
| EV-089 | WT-073 | B04 | libvips | Compare | Batch raster operations; memory benchmark | Prior research + provisional comparison | https://github.com/libvips/libvips | Audit and compare on same fixtures | Provisional |
| EV-090 | WT-043 | B04 | GIMP | Investigate | Reference editing workflow; GEGL integration | Prior research + provisional comparison | https://www.gimp.org/ | Audit and compare on same fixtures | Provisional |
| EV-091 | WT-044 | B04 | Krita | Investigate | Painting and AI plugin workflow | Prior research + provisional comparison | https://krita.org/ | Audit and compare on same fixtures | Provisional |
| EV-092 | WT-071 | B04 | PaddleOCR | Retain candidate | Telugu text recognition untested | Prior research + provisional comparison | https://github.com/PaddlePaddle/PaddleOCR | Audit and compare on same fixtures | Provisional |

## Proposed requirement mappings
| Requirement ID | Capability | Functions represented | Candidate names | Candidate IDs | Qualification | Source |
| --- | --- | --- | --- | --- | --- | --- |
| F-C06.01.009 | Analyze reference composition | 1 | OpenCV; MLX-VLM | WT-029; WT-038 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.01.010 | Analyze visual style | 1 | MLX-VLM | WT-038 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.02.006 | Identify visual objects | 1 | Grounding DINO | WT-084 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.03.003 | Segment objects | 1 | SAM2; SAM3 | WT-026; WT-078 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.03.006 | Editable masks | 1 | SAM2; OpenPencil | WT-026; WT-004 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.03.007 | Refine masks | 1 | BiRefNet; OpenCV | WT-079; WT-029 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.04.006 | Reconstruct visible regions | 1 | LaMa; FLUX.2 | WT-083; WT-074 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.05.002 | Improve clarity | 1 | Real-ESRGAN | WT-082 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.05.007 | Restore damaged regions | 1 | LaMa; Real-ESRGAN | WT-083; WT-082 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C06.06.005 | Original reference-informed concepts | 1 | FLUX.2; ComfyUI | WT-074; WT-028 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C09.02.010 | Regenerate selected region | 1 | ComfyUI; FLUX.2 | WT-028; WT-074 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C09.04.001 | Preserve originals | 1 | OpenPencil; SQLite | WT-004; WT-031 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |
| F-C09.04.005 | Editable crop and mask | 1 | OpenPencil; SAM2 | WT-004; WT-026 | Proposed; not tested | https://docs.google.com/spreadsheets/d/1FKRcrx5LD2b2i6w-slnB0OXjgYK8v1YA/edit |

## Planned tests
| Test ID | Batch | Scenario | Acceptance target | Status | Permission | Evidence / result |
| --- | --- | --- | --- | --- | --- | --- |
| POC-020 | B04 | Portrait cutout | Compare hair detail and alpha edges against manual reference | Not run | Authorization pending |  |
| POC-021 | B04 | Prompt-based selection | Correct target; inspect false selections | Not run | Authorization pending |  |
| POC-022 | B04 | Masked object removal | Outside mask pixel equality after lossless composite | Not run | Authorization pending |  |
| POC-023 | B04 | Photo restoration | Preserve original; disclose synthesized details | Not run | Authorization pending |  |
| POC-024 | B04 | Reference reconstruction | Editable text and objects; label inferred regions | Not run | Authorization pending |  |
| POC-025 | B04 | Local generation | Record Mac memory, latency and model license | Not run | Authorization pending |  |
| POC-026 | B04 | iPhone review | Preview, reject, approve and undo without loss | Not run | Authorization pending |  |
| POC-027 | B04 | Offline privacy | No unauthorized network transfer | Not run | Authorization pending |  |

No tests executed. Source, license, security and compatibility qualification pending.
