#!/usr/bin/env python3
"""Hash the explicit integrated package set; generated build products are excluded."""
from pathlib import Path
import argparse
import hashlib

ROOT = Path(__file__).resolve().parents[1]
EXCLUDED_PARTS = {".lake", ".scratch", "__pycache__", "build-focused"}
EXCLUDED_SUFFIXES = {".olean", ".ilean", ".trace", ".pyc"}


def included(path: Path) -> bool:
    rel = path.relative_to(ROOT)
    if not path.is_file() or any(part in EXCLUDED_PARTS for part in rel.parts):
        return False
    # P1's active run receipts are hashed separately after execution. Including
    # them here would make a manifest change while its own tee/log is still open.
    if rel.parts and rel.parts[0] == "logs":
        return False
    # Lane-local build products are excluded, but immutable prior-synthesis evidence is not.
    if "provenance" not in rel.parts:
        if any(part == "build" for part in rel.parts):
            return False
        if rel.suffix in EXCLUDED_SUFFIXES or rel.name.endswith(".setup.json"):
            return False
    if rel.as_posix() in {"DELIVERABLES.sha256", "PACKAGE_FILES.txt", "RECEIPTS.sha256"}:
        return False
    return True


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    paths = sorted(p for p in ROOT.rglob("*") if included(p))
    lines = [f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.relative_to(ROOT).as_posix()}"
             for p in paths]
    text = "\n".join(lines) + "\n"
    listing = "\n".join(p.relative_to(ROOT).as_posix() for p in paths) + "\n"
    outputs = {ROOT / "DELIVERABLES.sha256": text, ROOT / "PACKAGE_FILES.txt": listing}
    stale = []
    for path, content in outputs.items():
        if args.check:
            if not path.is_file() or path.read_text() != content:
                stale.append(path.name)
        else:
            tmp = path.with_suffix(path.suffix + ".tmp")
            tmp.write_text(content)
            tmp.replace(path)
    if stale:
        raise SystemExit(f"stale package manifest(s): {', '.join(stale)}")
    print(f"{'PASS: verified' if args.check else 'Wrote'} {len(paths)} explicit package files")
    print(f"Payload bytes: {sum(p.stat().st_size for p in paths)}")

if __name__ == "__main__":
    main()
