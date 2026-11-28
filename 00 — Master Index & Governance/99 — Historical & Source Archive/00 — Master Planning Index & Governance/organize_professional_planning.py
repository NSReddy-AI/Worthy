from __future__ import annotations

import re
from pathlib import Path


ROOT = Path(__file__).resolve().parent
PROFESSIONAL = ROOT / "WORTHY — Professional Project Planning Bible"
INVENTORY = ROOT / "project_inventory.txt"


def slug_name(value: str) -> str:
    value = re.sub(r"[^A-Za-z0-9]+", "-", value.strip()).strip("-")
    return value[:80]


def main() -> None:
    text = INVENTORY.read_text(encoding="utf-8", errors="replace")
    prompt = text.split("PROMPT FILE\n", 1)[1].split("\nEND PROMPT FILE", 1)[0]
    part_matches = list(re.finditer(r"^## \*\*Part (\d{2}) — (.+?)\*\*$", prompt, re.MULTILINE))
    created = 0
    report: list[str] = ["PROFESSIONAL PLANNING STRUCTURE", ""]

    for index, match in enumerate(part_matches):
        part_no = match.group(1)
        part_title = match.group(2).strip()
        part_dir = PROFESSIONAL / f"Part {part_no} — {part_title}"
        part_dir.mkdir(parents=True, exist_ok=True)
        report.append(f"Part {part_no}: {part_title}")
        end = part_matches[index + 1].start() if index + 1 < len(part_matches) else len(prompt)
        section = prompt[match.end():end]
        deliverables = re.findall(r"^(\d{2,3}) \| (.+?) \| (.+?)$", section, re.MULTILINE)
        if not deliverables:
            report.append("  No numbered deliverables in source prompt")
        for deliverable_no, title, visual in deliverables:
            folder = part_dir / f"{part_no}.{deliverable_no} — {title.strip()}"
            folder.mkdir(exist_ok=True)
            created += 1
            report.append(f"  {part_no}.{deliverable_no}: {title.strip()} [{visual.strip()}]")
        report.append("")

    # Part 13 is an approved extension beyond the 130-item original Planning Bible.
    part13 = PROFESSIONAL / "Part 13 — Technology Intelligence & Research"
    part13.mkdir(parents=True, exist_ok=True)
    for number, title in [
        ("13.01", "Technology Intelligence Master"),
        ("13.02", "Detailed Research Reports"),
        ("13.03", "Technical Evidence"),
        ("13.04", "Requirement Traceability"),
        ("13.05", "Proof of Concept & Testing"),
        ("13.06", "Architecture & Decisions"),
        ("13.07", "Version Archive"),
    ]:
        (part13 / f"{number} — {title}").mkdir(exist_ok=True)
    report.extend([
        "Part 13: Technology Intelligence & Research",
        "  13.01–13.07: preserved extension sections",
        "",
        f"Deliverable folders created: {created}",
        "Existing files were not renamed or deleted in this pass.",
    ])
    output = PROFESSIONAL / "00 — Master Index & Governance" / "Professional_Planning_Structure.txt"
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Created {created} Planning Bible deliverable folders plus Part 13 sections.")
    print(f"Wrote structure report: {output}")


if __name__ == "__main__":
    main()
