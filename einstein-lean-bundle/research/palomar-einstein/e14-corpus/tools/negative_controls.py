#!/usr/bin/env python3
"""Expected-failure mutations of the E14 machine-readable manifests."""
from __future__ import annotations

import argparse
import csv
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


def update_row(path: Path, key_field: str, key: str, updates: dict[str, str]) -> None:
    with path.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        fields = reader.fieldnames
        rows = list(reader)
    matched = 0
    for row in rows:
        if row[key_field] == key:
            row.update(updates)
            matched += 1
    if matched != 1:
        raise RuntimeError(f"mutation expected one {key}, got {matched}")
    with path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields, delimiter="\t", lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--lane-root", type=Path, default=Path.cwd())
    parser.add_argument("--repo-root", type=Path, required=True)
    args = parser.parse_args()
    lane = args.lane_root.resolve()
    repo = args.repo_root.resolve()
    scratch = lane / ".scratch"
    scratch.mkdir(exist_ok=True)
    checker = Path(__file__).resolve().with_name("check_inventory.py")
    tables = ["INVENTORY.tsv", "SOURCES.tsv", "CROSS_INDEX.tsv", "GAPS.tsv", "DECLARATIONS.tsv"]

    cases = [
        ("4Nov_promoted_to_complete", "INVENTORY.tsv", "key", "1915-11-04",
         {"access": "originalFacsimileComplete"}, "14+1+1 access partition failed"),
        ("waves_changed_to_Schilpp_113", "INVENTORY.tsv", "key", "1918-waves",
         {"schilpp": "113"}, "canonical 1918 Schilpp/CPAE map failed"),
        ("foundations_changed_to_CPAE_7_1", "INVENTORY.tsv", "key", "1918-foundations",
         {"cpae": "7.1"}, "CPAE identifiers are not 15 unique present values"),
        ("foundations_changed_to_CPAE_7_2", "INVENTORY.tsv", "key", "1918-foundations",
         {"cpae": "7.2"}, "canonical 1918 Schilpp/CPAE map failed"),
        ("Lawson_promoted_to_complete", "INVENTORY.tsv", "key", "1920-lawson-target",
         {"access": "originalFacsimileComplete"}, "14+1+1 access partition failed"),
        ("Lawson_first1920_gap_closed", "GAPS.tsv", "gap_id",
         "lawson-methuen-1920-facsimile-equivalence", {"status": "closed"},
         "first-1920 Lawson electronic access/facsimile gap was conflated"),
        ("November_source_hash_corrupted", "SOURCES.tsv", "path",
         ".ultramath/smxs5s3ep/m14/sources/primary/1915SPAW-778-786-zur-allgemeinen.pdf",
         {"sha256": "0" * 64}, "source SHA-256 mismatch"),
        ("Lean_row_left_stale", "", "", "", {}, "generated Lean differs"),
        ("axiom_print_removed", "", "", "", {}, "each of exactly 20 public theorems"),
        ("whole_corpus_bound_removed", "", "", "", {}, "five explicit bounds"),
    ]

    with tempfile.TemporaryDirectory(prefix="e14-negative-", dir=scratch) as temporary:
        base = Path(temporary)
        for name, table, key_field, key, updates, diagnostic in cases:
            copy = base / name
            copy.mkdir()
            for filename in tables:
                shutil.copyfile(lane / filename, copy / filename)
            shutil.copytree(lane / "PalomarEinstein", copy / "PalomarEinstein")
            if table:
                update_row(copy / table, key_field, key, updates)
            elif name == "Lean_row_left_stale":
                target = copy / "PalomarEinstein/E14/CorpusInventory.lean"
                changed = target.read_text(encoding="utf-8").replace(
                    '"1918-waves", "Über Gravitationswellen", 1918, 119,',
                    '"1918-waves", "Über Gravitationswellen", 1918, 120,', 1)
                target.write_text(changed, encoding="utf-8")
            elif name == "axiom_print_removed":
                target = copy / "PalomarEinstein/E14/CorpusInventory.lean"
                changed = target.read_text(encoding="utf-8").replace(
                    "#print axioms waves_bibliographic_identity\n", "", 1)
                target.write_text(changed, encoding="utf-8")
            elif name == "whole_corpus_bound_removed":
                target = copy / "GAPS.tsv"
                lines = target.read_text(encoding="utf-8").splitlines(keepends=True)
                target.write_text("".join(line for line in lines
                                           if not line.startswith("whole-corpus-mathematical-coverage\t")),
                                  encoding="utf-8")
            env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1")
            result = subprocess.run(
                [sys.executable, str(checker), "--lane-root", str(copy), "--repo-root", str(repo)],
                text=True, capture_output=True, env=env, timeout=45)
            output = result.stdout + result.stderr
            if result.returncode == 0 or diagnostic not in output:
                print(f"{name}: INVALID CONTROL (status={result.returncode})\n{output}", file=sys.stderr)
                return 1
            detail = next((line for line in output.splitlines() if diagnostic in line), diagnostic)
            print(f"{name}: EXPECTED REJECTION: {detail}")
    print(f"manifest_negative_controls={len(cases)}: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
