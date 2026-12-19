#!/usr/bin/env python3
"""Machine-checked P5 declaration, build, axiom, hash, and import-DAG gate."""
from __future__ import annotations

import csv
import hashlib
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOG = (ROOT / "logs/focused-build.log").read_text(encoding="utf-8")
assert "SCRIPT_EXIT_STATUS=0" in LOG
assert len(re.findall(r"^EXIT_STATUS=0$", LOG, re.M)) == 12
modules = re.findall(r"^MODULE=(.+)$", LOG, re.M)
assert len(modules) == 12 and len(set(modules)) == 12
assert not re.search(r"\b(?:warning|error):", LOG)
print(f"BUILD PASS {len(modules)} modules, sequential zero exits, no warnings/errors")

allowed = {"propext", "Classical.choice", "Quot.sound"}
axiom_blocks = re.findall(r"depends on axioms:\s*\[([^]]*)\]", LOG, re.S)
assert axiom_blocks
for block in axiom_blocks:
    names = {x.strip() for x in block.replace("\n", " ").split(",") if x.strip()}
    assert names <= allowed, f"forbidden axiom set: {names}"
print(f"AXIOMS PASS {len(axiom_blocks)} reports use only {sorted(allowed)}")

coverage_path = ROOT / "manifests/coverage.tsv"
with coverage_path.open(encoding="utf-8", newline="") as handle:
    rows = list(csv.DictReader(handle, delimiter="\t"))
assert len(rows) >= 30
covered = set()
for row in rows:
    declaration = row["declaration"]
    assert declaration and declaration not in covered
    covered.add(declaration)
    source = (ROOT / row["module_file"]).read_text(encoding="utf-8")
    assert re.search(r"\b" + re.escape(declaration.rsplit(".", 1)[-1]) + r"\b", source), declaration
    assert f"'{declaration}' depends on axioms:" in LOG, f"missing axiom receipt: {declaration}"
    assert row["anchor"] and row["layer"] and row["hypotheses"] and row["status"]
print(f"COVERAGE PASS {len(rows)} unique declaration/anchor/hypothesis/axiom rows")

required_controls = {
    "PalomarEinstein.E4.contraction_order_needs_inverse_symmetry_control",
    "PalomarEinstein.E4.trace_reversal_dimensionTwo_counterexample",
    "PalomarEinstein.E4.perihelion_first_order_coefficients_distinct",
    "PalomarEinstein.E5Lawson.fizeau_first_order_not_exact",
    "PalomarEinstein.E5Lawson.real_minkowski_not_euclidean",
    "PalomarEinstein.E5Lawson.gaussian_offDiagonal_factor_two_control",
    "PalomarEinstein.E5Lawson.doubleScaling_nullCone_not_interval",
}
assert required_controls <= covered
print(f"CONTROLS PASS {len(required_controls)} explicit negative fixtures are covered and proved")

lean_files = sorted((ROOT / "PalomarEinstein").rglob("*.lean"))
for source_path in lean_files:
    text = source_path.read_text(encoding="utf-8")
    assert not re.search(r"\b(?:sorry|sorryAx|admit|native_decide|axiom)\b", text), source_path
print(f"FORBIDDEN-CONSTRUCT PASS {len(lean_files)} Lean sources")

position = {module: i for i, module in enumerate(modules)}
edge_count = 0
for source_path in lean_files:
    relative = source_path.relative_to(ROOT).with_suffix("").as_posix()
    assert relative in position, f"module absent from focused build: {relative}"
    text = source_path.read_text(encoding="utf-8")
    for imported in re.findall(r"^import (PalomarEinstein\.[A-Za-z0-9_.]+)", text, re.M):
        imported_path = imported.replace(".", "/")
        assert imported_path in position, f"external/lane edge not audited: {relative} -> {imported_path}"
        assert position[imported_path] < position[relative], f"cyclic/out-of-order edge: {imported_path} -> {relative}"
        edge_count += 1
print(f"DAG PASS all {edge_count} internal imports are earlier in the acyclic focused build")

hashes = ROOT / "manifests/sources.sha256"
entries = 0
for line in hashes.read_text(encoding="utf-8").splitlines():
    expected, relative = line.split("  ", 1)
    path = ROOT / relative
    actual = hashlib.sha256(path.read_bytes()).hexdigest()
    assert actual == expected, f"stale source hash: {relative}"
    entries += 1
assert entries >= 15
print(f"HASH PASS {entries} current lane files match manifests/sources.sha256")
print("P5_GATE_RESULT=PASS")
