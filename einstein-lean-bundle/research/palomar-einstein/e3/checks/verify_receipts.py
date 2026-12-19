#!/usr/bin/env python3
"""Adversarial local audit of final E3 sources, builds, axioms and scripts."""
from pathlib import Path
import hashlib
import re

ROOT = Path(__file__).resolve().parents[1]
SOURCES = [
    "PalomarEinstein/E3/Historical/Clock.lean",
    "PalomarEinstein/E3/Historical/Metric.lean",
    "PalomarEinstein/E3/Historical/Dynamics.lean",
    "PalomarEinstein/E3/Integrated.lean",
    "PalomarEinstein/E3.lean",
    "PalomarEinstein/E3/Controls.lean",
]
GREEN = {
    "Clock.final": "PalomarEinstein/E3/Historical/Clock.lean",
    "Metric.final": "PalomarEinstein/E3/Historical/Metric.lean",
    "Dynamics.retry4": "PalomarEinstein/E3/Historical/Dynamics.lean",
    "Integrated.final": "PalomarEinstein/E3/Integrated.lean",
    "E3.umbrella.retry2": "PalomarEinstein/E3.lean",
    "Controls": "PalomarEinstein/E3/Controls.lean",
    "Axioms": "checks/Axioms.lean",
}
for tag, source in GREEN.items():
    receipt = (ROOT / f"logs/{tag}.receipt").read_text()
    assert "EXIT_STATUS=0" in receipt, f"not a passing receipt: {tag}"
    assert "Lean (version 4.35.0" in receipt, f"wrong/missing version: {tag}"
    assert source in receipt, f"receipt does not compile its exact source: {tag}: {source}"
    log = (ROOT / f"logs/{tag}.log").read_text()
    if tag != "Axioms":
        assert not log.strip(), f"warnings/errors in final {tag} build: {log}"
    assert "warning:" not in log, f"buried warning in final {tag} log"
    print(f"PASS final build {tag}: {source}")

# No disabled proof obligations or decision-procedure escapes in library controls.
for source in SOURCES:
    text = (ROOT / source).read_text()
    assert not re.search(r"\b(?:sorry|sorryAx|native_decide|admit)\b", text), source
    assert not re.search(r"(?m)^\s*axiom\s+", text), source
    print(f"{hashlib.sha256(text.encode()).hexdigest()}  {source}")

rows = []
for line in (ROOT / "checks/DECLARATIONS.tsv").read_text().splitlines():
    module, name = line.split("\t")
    rows.append((module, name))
assert len(rows) == 52
coverage_text = (ROOT / "manifests/COVERAGE.tsv").read_text().splitlines()
coverage = [line.split("\t") for line in coverage_text]
assert coverage[0] == ["anchor", "declaration", "module", "layer", "exact_scope"]
coverage = coverage[1:]
assert len(coverage) == len(rows)
assert all(len(row) == 5 for row in coverage)
assert [(row[2], row[1]) for row in coverage] == rows
assert not any("placeholder" in cell or "var>" in cell for row in coverage for cell in row)
print("PASS source map: all 52 declarations exactly once with anchors and scope")
controls = [name for module, name in rows if module.endswith("Controls.lean")]
assert len(controls) == 8

# Whitespace-tolerant: two long #print outputs wrap their axiom lists.
log = (ROOT / "logs/Axioms.log").read_text()
pattern = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")
results = pattern.findall(log)
assert len(results) == len(rows), f"axiom coverage {len(results)} != {len(rows)}"
allowed = {"propext", "Classical.choice", "Quot.sound"}
seen = []
for qualified, raw_axioms in results:
    name = qualified.removeprefix("PalomarEinstein.E3.")
    seen.append(name)
    axioms = {part.strip() for part in raw_axioms.replace("\n", " ").split(",") if part.strip()}
    assert axioms <= allowed, f"unexpected axioms for {qualified}: {axioms}"
    assert axioms == allowed, f"changed expected axiom profile for {qualified}: {axioms}"
assert seen == [name for _, name in rows], "axiom/declaration ledger mismatch"
assert (ROOT / "checks/Axioms.lean").read_text().count("#print axioms") == 52
print(f"PASS exhaustive axiom coverage: {len(results)} declarations, 8 controls, permitted triple only")

for tag, marker in [
    ("derive-baseline", "ALL SYMBOLIC CHECKS PASSED"),
    ("derive-extended", "ALL EXTENDED EXACT CHECKS PASSED"),
]:
    assert "EXIT_STATUS=0" in (ROOT / f"logs/{tag}.receipt").read_text()
    assert marker in (ROOT / f"logs/{tag}.log").read_text()
    print(f"PASS symbolic check {tag}")
print("ALL E3 LOCAL RECEIPT CHECKS PASSED")
