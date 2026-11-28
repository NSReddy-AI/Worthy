from __future__ import annotations

import argparse
import hashlib
import mimetypes
from pathlib import Path


TEXT_EXTENSIONS = {
    ".txt",
    ".md",
    ".csv",
    ".json",
    ".xml",
    ".yaml",
    ".yml",
    ".py",
    ".js",
    ".ts",
}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def read_text_preview(path: Path, limit: int = 4000) -> str:
    if path.suffix.lower() not in TEXT_EXTENSIONS:
        return "[binary or structured document; filename and metadata recorded]"
    try:
        return path.read_text(encoding="utf-8", errors="replace")[:limit]
    except OSError as exc:
        return f"[read error: {exc}]"


def main() -> None:
    parser = argparse.ArgumentParser(description="Create a read-only project inventory.")
    parser.add_argument("workspace", type=Path)
    parser.add_argument("--prompt", type=Path, help="Path to the pasted prompt text file")
    parser.add_argument("--output", type=Path, default=Path("project_inventory.txt"))
    args = parser.parse_args()

    workspace = args.workspace.resolve()
    files = sorted(
        path for path in workspace.rglob("*")
        if path.is_file() and ".git" not in path.parts and path.name != args.output.name
    )

    lines = [
        "PROJECT INVENTORY",
        f"Workspace: {workspace}",
        f"File count: {len(files)}",
        "",
    ]

    if args.prompt:
        prompt = args.prompt.resolve()
        lines.extend(["PROMPT FILE", f"Path: {prompt}"])
        try:
            lines.append(prompt.read_text(encoding="utf-8", errors="replace"))
        except OSError as exc:
            lines.append(f"[prompt read error: {exc}]")
        lines.append("\nEND PROMPT FILE\n")

    for index, path in enumerate(files, start=1):
        relative = path.relative_to(workspace)
        stat = path.stat()
        lines.extend(
            [
                f"FILE {index}",
                f"relative_path: {relative}",
                f"filename: {path.name}",
                f"extension: {path.suffix.lower()}",
                f"size_bytes: {stat.st_size}",
                f"mime_type: {mimetypes.guess_type(path.name)[0] or 'unknown'}",
                f"sha256: {sha256(path)}",
                "content_preview:",
                read_text_preview(path),
                "END FILE",
                "",
            ]
        )

    args.output.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {len(files)} file records to {args.output.resolve()}")


if __name__ == "__main__":
    main()
