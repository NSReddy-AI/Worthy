# B03 — Typography and multilingual text

Backfill from the verified B04 workbook, not a verbatim transcript. Decision D / HOLD.

## Conclusion
Retain HarfBuzz; add Unicode and paragraph support. Source audit and PoC pending.

## Evaluations
| Evaluation ID | Resource ID | Batch | Resource | Recommendation | Reason / limitation | Evidence level | Source URL | Next action | Decision status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| EV-005 | WT-005 | B03 | HarfBuzz | Retain | Complex scripts; not full paragraph layout | Prior chat synthesis; source link not freshly audited | https://github.com/harfbuzz/harfbuzz | Check source, license, dependencies and PoC | Provisional |
| EV-013 | WT-013 | B03 | ProseMirror | Reuse indirectly | Tiptap builds on it | Prior chat synthesis; source link not freshly audited | https://github.com/ProseMirror | Check source, license, dependencies and PoC | Provisional |
| EV-014 | WT-014 | B03 | Fontkit | Retain | Interactive font metadata and glyphs | Prior chat synthesis; source link not freshly audited | https://github.com/foliojs/fontkit | Check source, license, dependencies and PoC | Provisional |
| EV-048 | WT-048 | B03 | Tiptap | Compare | Open-source ProseMirror extensions | Prior chat synthesis; source link not freshly audited | https://github.com/ueberdosis/tiptap | Check source, license, dependencies and PoC | Provisional |
| EV-049 | WT-049 | B03 | FreeType | Retain dependency | Glyph rasterization | Prior chat synthesis; source link not freshly audited | https://freetype.org/ | Check source, license, dependencies and PoC | Provisional |
| EV-050 | WT-050 | B03 | ICU | Investigate | Segmentation and bidi | Prior chat synthesis; source link not freshly audited | https://github.com/unicode-org/icu | Check source, license, dependencies and PoC | Provisional |
| EV-051 | WT-051 | B03 | Pango | Compare | International paragraph layout | Prior chat synthesis; source link not freshly audited | https://gitlab.gnome.org/GNOME/pango | Check source, license, dependencies and PoC | Provisional |
| EV-052 | WT-052 | B03 | Raqm | Conditional | Complex text for graphics | Prior chat synthesis; source link not freshly audited | https://github.com/HOST-Oman/libraqm | Check source, license, dependencies and PoC | Provisional |
| EV-053 | WT-053 | B03 | FontTools | Investigate | Font engineering and subsetting | Prior chat synthesis; source link not freshly audited | https://github.com/fonttools/fonttools | Check source, license, dependencies and PoC | Provisional |
| EV-054 | WT-054 | B03 | FontBakery | Defer | Font quality checks | Prior chat synthesis; source link not freshly audited | https://github.com/fonttools/fontbakery | Check source, license, dependencies and PoC | Provisional |
| EV-055 | WT-055 | B03 | Noto Fonts | Investigate | Fallback coverage | Prior chat synthesis; source link not freshly audited | https://github.com/notofonts | Check source, license, dependencies and PoC | Provisional |
| EV-056 | WT-056 | B03 | Typst | Investigate | Structured publications | Prior chat synthesis; source link not freshly audited | https://github.com/typst/typst | Check source, license, dependencies and PoC | Provisional |
| EV-057 | WT-057 | B03 | libass | Investigate | Multilingual video text | Prior chat synthesis; source link not freshly audited | https://github.com/libass/libass | Check source, license, dependencies and PoC | Provisional |
| EV-058 | WT-058 | B03 | FontForge | Defer | Font editing | Prior chat synthesis; source link not freshly audited | https://github.com/fontforge/fontforge | Check source, license, dependencies and PoC | Provisional |
| EV-059 | WT-059 | B03 | FriBiDi | Retain dependency | Bidirectional processing | Prior chat synthesis; source link not freshly audited | https://github.com/fribidi/fribidi | Check source, license, dependencies and PoC | Provisional |
| EV-060 | WT-060 | B03 | SkParagraph | Investigate | Skia component; not separate project | Prior chat synthesis; source link not freshly audited | https://github.com/google/skia/tree/main/modules/skparagraph | Check source, license, dependencies and PoC | Provisional |

## Proposed requirement mappings
| Requirement ID | Capability | Functions represented | Candidate names | Candidate IDs | Qualification | Source |
| --- | --- | --- | --- | --- | --- | --- |
| F-C02.03.001 | Multilingual text | 1 | HarfBuzz | WT-005 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.002 | RTL layout | 1 | ICU; FriBiDi | WT-050; WT-059 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.003 | Mixed direction | 1 | ICU | WT-050 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.004 | Script shaping | 1 | HarfBuzz | WT-005 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.005 | Font fallback | 1 | Skia; Noto Fonts | WT-018; WT-055 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.006 | Hierarchy | 1 | Worthy-owned logic |  | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.007 | Text fitting | 1 | SkParagraph | WT-060 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.008 | Paragraph flow | 1 | SkParagraph; ICU | WT-060; WT-050 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.009 | Styles | 1 | OpenPencil; Tiptap | WT-004; WT-048 | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.010 | Editable text | 1 | Worthy-owned logic |  | Proposed; not tested | Worthy Integrated Master Acceptance |
| F-C02.03.011 | Missing glyphs and overflow | 1 | Fontkit; SkParagraph | WT-014; WT-060 | Proposed; not tested | Worthy Integrated Master Acceptance |

## Planned tests
| Test ID | Batch | Scenario | Acceptance target | Status | Permission | Evidence / result |
| --- | --- | --- | --- | --- | --- | --- |
| POC-013 | B03 | Telugu conjuncts and vowel signs | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-014 | B03 | Mixed direction and fallback | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-015 | B03 | iPhone IME and selection | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-016 | B03 | Overflow and line breaks | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-017 | B03 | Poster to video consistency | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-018 | B03 | PDF extraction and appearance | Define measurable threshold before run | Not run | Authorization pending |  |
| POC-019 | B03 | Offline reopen with local fonts | Define measurable threshold before run | Not run | Authorization pending |  |

No tests executed. Source, license, security and compatibility qualification pending.
