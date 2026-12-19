#!/usr/bin/env python3
"""Copy only hashed package files and restore declared external evidence in a cold tree."""
from pathlib import Path
import argparse
import hashlib
import shutil

ROOT = Path(__file__).resolve().parents[1]


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("destination", type=Path, help="new, absent cold repository directory")
    args = parser.parse_args()
    destination = args.destination.resolve()
    if destination.exists():
        raise SystemExit(f"destination already exists: {destination}")
    cold_root = destination / "research/palomar-einstein"
    cold_root.mkdir(parents=True)
    rows = []
    for line in (ROOT / "DELIVERABLES.sha256").read_text().splitlines():
        expected, relative = line.split("  ", 1)
        if Path(relative).is_absolute() or ".." in Path(relative).parts:
            raise SystemExit(f"unsafe package path {relative}")
        source, target = ROOT / relative, cold_root / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, target)
        actual = hashlib.sha256(target.read_bytes()).hexdigest()
        if actual != expected:
            raise SystemExit(f"copy hash mismatch: {relative}")
        rows.append((expected, relative))
    evidence = ROOT / "provenance/evidence"
    evidence_count = 0
    if evidence.exists():
        for source in sorted(p for p in evidence.rglob("*") if p.is_file()):
            relative = source.relative_to(evidence)
            target = destination / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, target)
            if hashlib.sha256(target.read_bytes()).hexdigest() != hashlib.sha256(source.read_bytes()).hexdigest():
                raise SystemExit(f"evidence copy hash mismatch: {relative}")
            evidence_count += 1
    # No newly built integrated artifact may contaminate the cold copy.
    contaminated = [p for p in cold_root.rglob("*")
                    if p.is_file() and "provenance" not in p.relative_to(cold_root).parts
                    and (p.suffix in {".olean", ".ilean"} or ".lake" in p.parts
                         or "build-focused" in p.parts or "build" in p.parts)]
    if contaminated:
        raise SystemExit(f"build artifacts contaminating cold copy: {contaminated[:5]}")
    print(f"PASS: copied and verified {len(rows)} package files to {cold_root}")
    print(f"PASS: restored and verified {evidence_count} declared evidence payloads")
    print("PASS: no integrated .olean/.ilean/Lake/lane-build artifacts in cold copy")

if __name__ == "__main__":
    main()
