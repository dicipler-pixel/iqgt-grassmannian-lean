#!/usr/bin/env python3
"""Static/hash/receipt consistency checks for the already executed E11 gate."""
from pathlib import Path
import csv
import hashlib
import re

ROOT = Path(__file__).resolve().parents[3]
LANE = ROOT / "PalomarEinstein" / "E11"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

manifest = LANE / "manifests" / "SOURCES.sha256"
entries = []
for line in manifest.read_text().splitlines():
    if not line.strip():
        continue
    expected, relative = line.split(maxsplit=1)
    path = ROOT / relative.strip()
    actual = hashlib.sha256(path.read_bytes()).hexdigest()
    assert actual == expected, f"hash mismatch: {relative}: {actual} != {expected}"
    entries.append(relative.strip())
assert len(entries) == 7, f"unexpected manifest size: {len(entries)}"

forbidden = re.compile(r"\b(?:sorry|sorryAx|native_decide|admit|unsafe|axiom)\b")
for relative in entries:
    if relative.endswith(".lean"):
        text = (ROOT / relative).read_text()
        assert not forbidden.search(text), f"forbidden construct in {relative}"

receipt_names = [
    "01-historical.log", "02-conserved-speed.log", "03-production-wrapper.log",
    "04-controls.log", "05-symbolic.log",
]
axiom_re = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")
records = {}
for name in receipt_names:
    text = (LANE / "logs" / name).read_text()
    assert text.count("EXIT_STATUS=0") == 1, f"missing unique success receipt: {name}"
    assert "EXIT_STATUS=1" not in text, f"failure status in final receipt: {name}"
    assert "sorryAx" not in text, f"sorryAx in final receipt: {name}"
    for declaration, body in axiom_re.findall(text):
        used = {item.strip() for item in body.split(",")}
        assert used <= ALLOWED, f"unpermitted axioms for {declaration}: {used}"
        records[declaration] = used
assert len(records) == 25, f"expected 25 axiom reports, found {len(records)}"

required_prints = {
    "EinsteinSteps.Geodesics.sourceResidual_zero_iff_affineResidual_zero",
    "EinsteinSteps.Geodesics.hasDerivAt_squaredSpeed_zero_of_affineResidual",
    "EinsteinSteps.Geodesics.hasDerivAt_flatAction_zero_of_fixedEndpoints",
    "EinsteinSteps.Geodesics.newtonian_truncated_motion",
    "PalomarEinstein.E11.squaredSpeed_constant_of_affineResidual",
    "PalomarEinstein.E11.Controls.degenerate_affine_residual_nonzero",
    "PalomarEinstein.E11.Controls.asymmetric_literal_residual_nonzero",
    "PalomarEinstein.E11.Controls.asymmetric_speedDerivative_nonzero",
    "PalomarEinstein.E11.Controls.wrong_sign_truncation_rejected",
    "PalomarEinstein.E11.Controls.wrong_factor_truncation_rejected",
    "PalomarEinstein.E11.Controls.non_fixed_endpoint_actionCross_nonzero",
}
assert required_prints <= records.keys(), sorted(required_prints - records.keys())

with (LANE / "manifests" / "COVERAGE.tsv").open(newline="") as handle:
    rows = list(csv.DictReader(handle, delimiter="\t"))
assert len(rows) == 19, f"expected 19 coverage rows, found {len(rows)}"
for row in rows:
    source = (ROOT / row["module"]).read_text()
    declaration = re.escape(row["declaration"])
    assert re.search(r"\b(?:def|lemma|theorem)\s+" + declaration + r"\b", source), \
        f"declaration not found: {row['declaration']} in {row['module']}"

artifacts = [
    LANE / "build/lib/lean/PalomarEinstein/E11.olean",
    LANE / "build/lib/lean/PalomarEinstein/E11/ConservedSpeed.olean",
    LANE / "build/lib/lean/PalomarEinstein/E11/Historical/Geodesics.olean",
    LANE / "build/lib/lean/PalomarEinstein/E11/Controls.olean",
]
for artifact in artifacts:
    assert artifact.is_file() and artifact.stat().st_size > 0, f"missing artifact: {artifact}"

print("E11 LOCAL AUDIT PASSED")
print(f"  {len(entries)} current source hashes; {len(rows)} declaration links")
print(f"  {len(records)} permitted axiom reports; {len(receipt_names)} successful receipts")
print(f"  {len(artifacts)} nonempty olean artifacts; no forbidden source constructs")
