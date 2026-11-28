# B02 — Design and graphics

Backfill from the verified B04 workbook, not a verbatim transcript. Decision D / HOLD.

## Conclusion
OpenPencil primary candidate; Penpot competitor; Graphite specialist. Source audit and PoC pending.

## Evaluations
| Evaluation ID | Resource ID | Batch | Resource | Recommendation | Reason / limitation | Evidence level | Source URL | Next action | Decision status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EV-004 | WT-004 | B02 | OpenPencil | Primary candidate | Programmable editable design; touch and Telugu untested | Prior chat synthesis; source link not freshly audited | https://github.com/open-pencil/open-pencil | Check source, license, dependencies and PoC | Provisional |
| EV-015 | WT-015 | B02 | Penpot | Compare | Design systems; embedding complexity | Prior chat synthesis; source link not freshly audited | https://github.com/penpot/penpot | Check source, license, dependencies and PoC | Provisional |
| EV-016 | WT-016 | B02 | Fabric.js | Defer | Fallback; avoid renderer duplication | Prior chat synthesis; source link not freshly audited | https://github.com/fabricjs/fabric.js | Check source, license, dependencies and PoC | Provisional |
| EV-017 | WT-017 | B02 | Konva | Defer | Touch canvas fallback | Prior chat synthesis; source link not freshly audited | https://github.com/konvajs/konva | Check source, license, dependencies and PoC | Provisional |
| EV-018 | WT-018 | B02 | Skia | Retain dependency | Reuse existing engine; paragraph support check | Prior chat synthesis; source link not freshly audited | https://github.com/google/skia | Check source, license, dependencies and PoC | Provisional |
| EV-019 | WT-019 | B02 | PixiJS | Defer | Specialized accelerated graphics | Prior chat synthesis; source link not freshly audited | https://github.com/pixijs/pixijs | Check source, license, dependencies and PoC | Provisional |
| EV-040 | WT-040 | B02 | Graphite | Investigate | Non-destructive node graphics; alpha | Prior chat synthesis; source link not freshly audited | https://github.com/GraphiteEditor/Graphite | Check source, license, dependencies and PoC | Provisional |
| EV-041 | WT-041 | B02 | Inkscape | Investigate | Advanced SVG processing | Prior chat synthesis; source link not freshly audited | https://inkscape.org/ | Check source, license, dependencies and PoC | Provisional |
| EV-042 | WT-042 | B02 | Scribus | Investigate | Professional page layout | Prior chat synthesis; source link not freshly audited | https://www.scribus.net/ | Check source, license, dependencies and PoC | Provisional |
| EV-045 | WT-045 | B02 | SVGEdit | Compare | Lightweight embedded editor | Prior chat synthesis; source link not freshly audited | https://github.com/SVG-Edit/svgedit | Check source, license, dependencies and PoC | Provisional |
| EV-046 | WT-046 | B02 | Suika | Compare | TypeScript editor | Prior chat synthesis; source link not freshly audited | https://github.com/F-star/suika | Check source, license, dependencies and PoC | Provisional |
| EV-047 | WT-047 | B02 | Excalidraw | Optional | Visual brainstorming | Prior chat synthesis; source link not freshly audited | https://github.com/excalidraw/excalidraw | Check source, license, dependencies and PoC | Provisional |
| EV-069 | WT-069 | B02 | resvg | Investigate | SVG rendering | Prior chat synthesis; source link not freshly audited | https://github.com/linebender/resvg | Check source, license, dependencies and PoC | Provisional |

## Proposed requirement mappings
| Requirement ID | Capability | Functions represented | Candidate names | Candidate IDs | Qualification | Source |
| --- | --- | --- | --- | --- | --- | --- |
| C02.01 | Asset generation | 8 | ComfyUI; Graphite | WT-028; WT-040 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C02.02 | Editable composition | 9 | OpenPencil | WT-004 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C02.04 | Layout | 10 | OpenPencil | WT-004 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C02.05 | Design formats | 8 | OpenPencil | WT-004 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C02.06 | Effects | 9 | Skia; Graphite | WT-018; WT-040 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C03 | Multi-page content | 55 | OpenPencil; Penpot | WT-004; WT-015 | Proposed; not tested | Worthy Integrated Master Acceptance |
| C09 | Professional editing | 110 | OpenPencil; Graphite | WT-004; WT-040 | Proposed; not tested | Worthy Integrated Master Acceptance |

## Planned tests
| Test ID | Batch | Scenario | Acceptance target | Status | Permission | Evidence / result |
| --- | --- | --- | --- | --- | --- | --- |
| POC-006 | B02 | Editable Telugu poster | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-007 | B02 | Five-page carousel | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-008 | B02 | Scoped AI edits and undo | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-009 | B02 | Masks gradients and precision | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-010 | B02 | iPhone touch and Mac performance | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-011 | B02 | SVG PNG PDF fidelity | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-012 | B02 | Procedural pattern edit | Define measurable threshold before run | Not run | Authorization pending |  |

No tests executed. Source, license, security and compatibility qualification pending.
