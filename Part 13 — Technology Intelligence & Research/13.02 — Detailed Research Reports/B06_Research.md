# B06 — Documents and knowledge intelligence
2026-11-26 | Decision D / HOLD

Read Worthy Integrated Master Acceptance, RepoMind manual and 4.0 guide, catalog and B05 workbook. Research only.

## Evaluations

- EV-123 / WT-097 **Docling.rs**: Compare primary. Rust/WASM documented; developer benchmark only. Evidence: Selected primary documentation reviewed; not tested. https://github.com/docling-project/docling.rs

- EV-124 / WT-098 **MinerU**: Compare. Complex layouts; AGPL and hardware review. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/opendatalab/MinerU

- EV-125 / WT-099 **Marker**: Compare. Hybrid parsing and repair; weights rights pending. Evidence: Selected primary documentation reviewed; not tested. https://github.com/datalab-to/marker

- EV-126 / WT-100 **Surya**: Related dependency. Marker dependency; separate license review. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/datalab-to/surya

- EV-127 / WT-101 **olmOCR**: Defer. Hardware and model rights review. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/allenai/olmocr

- EV-128 / WT-102 **Pandoc**: Retain candidate. Broad conversion; GPL-2.0-or-later documented. Evidence: Selected primary documentation reviewed; not tested. https://github.com/jgm/pandoc

- EV-129 / WT-103 **LibreOffice**: Fallback. Office fidelity and headless conversion tests. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/LibreOffice/core

- EV-130 / WT-104 **PDF.js**: Compare. Browser viewing; iPhone performance pending. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/mozilla/pdf.js

- EV-131 / WT-105 **Tesseract**: Baseline. Official Telugu model in tessdata; accuracy untested. Evidence: Selected primary documentation reviewed; not tested. https://github.com/tesseract-ocr/tessdata/blob/main/tel.traineddata

- EV-132 / WT-106 **OCRmyPDF**: Retain candidate. Searchable PDF/A; MPL-2.0; dependency review. Evidence: Selected primary documentation reviewed; not tested. https://github.com/ocrmypdf/OCRmyPDF

- EV-133 / WT-107 **Zotero**: Compare. Reference management; integration pending. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/zotero/zotero

- EV-134 / WT-108 **Paperless-ngx**: Compare. Existing document archive; deployment review. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/paperless-ngx/paperless-ngx

- EV-135 / WT-109 **Haystack**: Defer. Avoid orchestration duplication. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/deepset-ai/haystack

- EV-136 / WT-110 **LightRAG**: Defer. Graph complexity not yet justified. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/HKUDS/LightRAG

- EV-137 / WT-007 **MarkItDown**: Retain. RM-0001; lightweight ingestion. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/microsoft/markitdown

- EV-138 / WT-064 **Docling**: Primary candidate. Structured parser; compare Rust and MinerU. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/docling-project/docling

- EV-139 / WT-071 **PaddleOCR**: Elevate. Document VLM and DOCX export documented; Telugu test. Evidence: Selected primary documentation reviewed; not tested. https://github.com/PaddlePaddle/PaddleOCR

- EV-140 / WT-048 **Tiptap**: Retain. Editor core; paid extensions separate. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/ueberdosis/tiptap

- EV-141 / WT-013 **ProseMirror**: Reuse dependency. Avoid second editor. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/ProseMirror

- EV-142 / WT-056 **Typst**: Retain. Publication typesetting; Telugu proof. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/typst/typst

- EV-143 / WT-005 **HarfBuzz**: Reuse. Complex shaping. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/harfbuzz/harfbuzz

- EV-144 / WT-055 **Noto Fonts**: Reuse. Telugu font subproject. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/notofonts

- EV-145 / WT-050 **ICU**: Reuse. Unicode normalization; no new identity. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/unicode-org/icu

- EV-146 / WT-031 **SQLite**: Retain. FTS5 first; benchmark Telugu segmentation. Evidence: Discovery / prior research; fresh primary audit pending. https://sqlite.org/

- EV-147 / WT-032 **LanceDB**: Conditional. Semantic search only after need. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/lancedb/lancedb

- EV-148 / WT-066 **llama.cpp**: Reuse. Local inference. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/ggml-org/llama.cpp

- EV-149 / WT-067 **MLX**: Reuse. Mac inference. Evidence: Discovery / prior research; fresh primary audit pending. https://github.com/ml-explore/mlx

## Proposed mapping

- F-C06.02.001 | Recognize visible text | 1 | Tesseract; PaddleOCR; Docling | WT-105; WT-071; WT-064 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.05.001 | Register explicitly approved creative knowledge | 1 | SQLite | WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.05.002 | Maintain knowledge source and provenance references | 1 | Docling; SQLite | WT-064; WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.05.010 | Isolate knowledge across brands and projects | 1 | SQLite | WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.05.012 | Identify outdated or conflicting knowledge references | 1 | SQLite | WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.05.015 | Remove authorized knowledge and dependent retrieval references | 1 | SQLite; LanceDB | WT-031; WT-032 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.06.003 | Search resources by semantic creative intent | 1 | SQLite; LanceDB | WT-031; WT-032 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C10.06.016 | Disclose uncertain or incomplete search results | 1 | SQLite; llama.cpp | WT-031; WT-066 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C11.04.018 | Maintain source references for repurposed content | 1 | Docling; SQLite | WT-064; WT-031 | Proposed; not tested | Worthy Integrated Master Acceptance

- F-C03.04.001 | Add pages | 1 | Tiptap; Typst | WT-048; WT-056 | Proposed; not tested | Worthy Integrated Master Acceptance

## Planned tests

- POC-037: Digital ingestion — Preserve source page and table values across Word/PDF

- POC-038: Telugu OCR — Compare CER on manually transcribed scans; no silent corrections

- POC-039: Complex PDF — Compare reading order, table-cell accuracy and memory

- POC-040: Document output — Editable source and correct Telugu PDF; visual review

- POC-041: Search — Retrieve cited source passage; abstain when absent

- POC-042: Knowledge isolation — Zero cross-project retrieval in controlled fixture

- POC-043: Deletion — Remove authorized source and derivative index entries

- POC-044: Mobile performance — Measure iPhone preview and Mac processing; no unauthorized network

## Architecture and limits
Tiptap editor, Typst publishing, Pandoc conversion; MarkItDown fast path, Docling structured path, Tesseract Telugu baseline, PaddleOCR competitor. SQLite FTS5 first; conditional semantic retrieval. Preserve originals, provenance and approvals. No software installed or executed. Code, license/model terms, alias identity, Mac and iPhone performance remain unqualified.
