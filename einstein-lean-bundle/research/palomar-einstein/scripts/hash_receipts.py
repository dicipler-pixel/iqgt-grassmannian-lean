#!/usr/bin/env python3
"""Hash active P1 receipts only after gate commands and their logs are closed."""
from pathlib import Path
import hashlib
import sys

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "RECEIPTS.sha256"
# These two driver logs denote the hash-write/check operations themselves.
# Excluding only their own open/future logs avoids a self-referential receipt;
# every other closed P1 and per-module receipt remains hashed.
SELF_LOGS = {"hash-receipts.log", "hash-receipts-check.log"}
paths = sorted(p for p in (ROOT / "logs").rglob("*")
               if p.is_file() and p.name not in SELF_LOGS)
paths += [p for p in [ROOT / "REPORT.md", ROOT / "DELIVERABLES.sha256",
                      ROOT / "manifests/sources.json", ROOT / "manifests/DAG.tsv",
                      ROOT / "manifests/AXIOM_DECLARATIONS.tsv",
                      ROOT / "manifests/CONTROL_RESULTS.json",
                      ROOT / "manifests/TOPOLOGICAL_BUILDS.json"] if p.is_file()]
lines = [f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.relative_to(ROOT).as_posix()}" for p in paths]
if "--check" in sys.argv:
    expected = OUT.read_text() if OUT.is_file() else None
    actual = "\n".join(lines) + "\n"
    if expected != actual:
        raise SystemExit("stale RECEIPTS.sha256")
    print(f"PASS: verified {len(paths)} P1 receipt hashes")
else:
    tmp = ROOT / "RECEIPTS.sha256.tmp"
    tmp.write_text("\n".join(lines) + "\n")
    tmp.replace(OUT)
    print(f"Wrote {OUT.name} for {len(paths)} closed receipts")
