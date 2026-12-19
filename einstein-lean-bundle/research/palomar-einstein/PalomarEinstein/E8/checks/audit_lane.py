#!/usr/bin/env python3
"""Static/hash/receipt/consistency checks for the already executed E8 gate."""
from pathlib import Path
import csv
import hashlib
import re

ROOT = Path(__file__).resolve().parents[3]
LANE = ROOT / "PalomarEinstein" / "E8"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
MATHLIB_HEAD = "56a005855ea17e0b0958f73ec801ae140b0a1679"
ACCEPTED_CORE = "212999f3d8a1c3b606943cc279679b75d58c546f61dcdc06996e37f28914924a"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


manifest = LANE / "manifests" / "SOURCES.sha256"
entries = []
for line in manifest.read_text().splitlines():
    if not line.strip():
        continue
    expected, relative = line.split(maxsplit=1)
    path = ROOT / relative.strip()
    actual = sha(path)
    assert actual == expected, f"hash mismatch: {relative}: {actual} != {expected}"
    entries.append(relative.strip())
assert len(entries) == 12, f"unexpected manifest size: {len(entries)}"
core = LANE / "Historical" / "TensorCore.lean"
assert sha(core) == ACCEPTED_CORE, "frozen accepted source changed"

forbidden = re.compile(r"\b(?:sorry|sorryAx|native_decide|admit|unsafe|axiom)\b")
for relative in entries:
    if relative.endswith(".lean"):
        text = (ROOT / relative).read_text()
        assert not forbidden.search(text), f"forbidden construct in {relative}"

receipt_names = [
    "01-historical.log", "02-tensor-core.log", "03-inverse-metric.log",
    "04-polar.log", "05-production-wrapper.log", "06-controls.log",
    "07-axioms.log", "08-symbolic.log",
]
axiom_re = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")
records = {}
for name in receipt_names:
    text = (LANE / "logs" / name).read_text()
    assert text.count("EXIT_STATUS=0") == 1, f"missing unique success receipt: {name}"
    assert "EXIT_STATUS=1" not in text, f"failure status in final receipt: {name}"
    assert "sorryAx" not in text, f"sorryAx in final receipt: {name}"
    assert "warning:" not in text.lower(), f"untriaged warning in final receipt: {name}"
    assert "Lean (version 4.35.0" in text or name == "08-symbolic.log"
    if name != "08-symbolic.log":
        assert f"MATHLIB_HEAD={MATHLIB_HEAD}" in text, f"wrong pin receipt: {name}"
    for declaration, body in axiom_re.findall(text):
        used = {item.strip() for item in body.split(",")}
        assert used <= ALLOWED, f"unpermitted axioms for {declaration}: {used}"
        records[declaration] = used
assert len(records) == 43, f"expected 43 axiom reports, found {len(records)}"
assert "ALL EXACT POLAR CROSS-CHECKS PASSED" in (LANE / "logs/08-symbolic.log").read_text()

required_prints = {
    "EinsteinSteps.E8.covariant_metric_eq_zero",
    "EinsteinSteps.E8.eq_christoffel_of_torsionFree_metricCompatible",
    "PalomarEinstein.E8.leviCivita_component_uniqueness",
    "PalomarEinstein.E8.covariant_metric_eq_zero_at",
    "PalomarEinstein.E8.coordDeriv_inverse_contract",
    "PalomarEinstein.E8.covariant_inverse_eq_zero",
    "PalomarEinstein.E8.christoffel_covariant_inverse_eq_zero",
    "PalomarEinstein.E8.polar_covariant_metric_eq_zero",
    "PalomarEinstein.E8.Controls.polar_zero_admits_no_inverse",
    "PalomarEinstein.E8.Controls.polar_first_nonzero",
    "PalomarEinstein.E8.Controls.dropping_half_rejected",
    "PalomarEinstein.E8.Controls.wrong_raising_rejected",
    "PalomarEinstein.E8.Controls.wrong_sign_rejected",
}
assert required_prints <= records.keys(), sorted(required_prints - records.keys())

with (LANE / "manifests" / "COVERAGE.tsv").open(newline="") as handle:
    rows = list(csv.DictReader(handle, delimiter="\t"))
assert len(rows) == 29, f"expected 29 coverage rows, found {len(rows)}"
for row in rows:
    source = (ROOT / row["module"]).read_text()
    declaration = re.escape(row["declaration"])
    assert re.search(r"\b(?:def|lemma|theorem|alias)\s+" + declaration + r"\b", source), \
        f"declaration not found: {row['declaration']} in {row['module']}"

artifacts = [
    LANE / "build/lib/lean/PalomarEinstein/E8.olean",
    LANE / "build/lib/lean/PalomarEinstein/E8/Historical/TensorCore.olean",
    LANE / "build/lib/lean/PalomarEinstein/E8/TensorCore.olean",
    LANE / "build/lib/lean/PalomarEinstein/E8/InverseMetric.olean",
    LANE / "build/lib/lean/PalomarEinstein/E8/Polar.olean",
    LANE / "build/lib/lean/PalomarEinstein/E8/Controls.olean",
    LANE / "build/lib/lean/PalomarEinstein/E8/Audit.olean",
]
for artifact in artifacts:
    assert artifact.is_file() and artifact.stat().st_size > 0, f"missing artifact: {artifact}"

print("E8 LOCAL AUDIT PASSED")
print(f"  {len(entries)} current source hashes; {len(rows)} declaration/source links")
print(f"  {len(records)} permitted axiom reports; {len(receipt_names)} successful receipts")
print(f"  {len(artifacts)} nonempty olean artifacts; no warnings/forbidden constructs")
