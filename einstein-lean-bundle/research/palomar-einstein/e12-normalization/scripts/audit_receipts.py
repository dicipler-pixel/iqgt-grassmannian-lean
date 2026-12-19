#!/usr/bin/env python3
"""Audit final E12 receipts; this script never turns a failed command into a pass."""
from pathlib import Path
import hashlib
import re
import subprocess
import sys

MEMBER = Path(__file__).resolve().parents[1]
ROOT = Path(__file__).resolve().parents[4]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
EXPECTED_VERSION = "Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)"
EXPECTED_HEAD = "56a005855ea17e0b0958f73ec801ae140b0a1679"

CASES = {
    "normalization-core-final": MEMBER / "PalomarEinstein/E12/NormalizationCore.lean",
    "off-diagonal-final": MEMBER / "PalomarEinstein/E12/OffDiagonal.lean",
    "convention-controls-final": MEMBER / "PalomarEinstein/E12/ConventionControls.lean",
    "historical-seed-dependency-final": ROOT / "research/palomar-einstein/Historical/Seed/Electrodynamics.lean",
    "historical-seed-wrapper-final": ROOT / "research/palomar-einstein/PalomarEinstein/HistoricalSeed.lean",
    "regression-controls-final": MEMBER / "PalomarEinstein/E12/RegressionControls.lean",
    "aggregate-final": MEMBER / "PalomarEinstein/E12.lean",
}

def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

def fail(message: str):
    raise RuntimeError(message)

version = subprocess.run(["lean", "--version"], check=True, text=True,
                         capture_output=True).stdout.strip()
if version != EXPECTED_VERSION:
    fail(f"active Lean mismatch: {version}")
resolved = Path("/opt/mathlib").resolve()
head = subprocess.run(["git", "-c", f"safe.directory={resolved}", "-C", "/opt/mathlib",
                       "rev-parse", "HEAD"], check=True, text=True,
                      capture_output=True).stdout.strip()
if head != EXPECTED_HEAD:
    fail(f"mathlib HEAD mismatch: {head}")
print(f"PASS environment: {version}")
print(f"PASS mathlib: {resolved} HEAD {head}")

input_count = 0
for line in (MEMBER / "manifests/INPUTS.sha256").read_text().splitlines():
    if not line.strip():
        continue
    expected, rel = line.split(maxsplit=1)
    path = ROOT / rel.strip()
    if not path.is_file() or digest(path) != expected:
        fail(f"input hash mismatch: {rel}")
    input_count += 1
print(f"PASS retained input hashes: {input_count}")

axiom_rows = []
resource_rows = ["log\telapsed\tmaxrss_kb"]
printed_count = 0
for name, source in CASES.items():
    log_path = MEMBER / "logs" / f"{name}.log"
    if not log_path.is_file():
        fail(f"missing final receipt: {log_path}")
    log = log_path.read_text()
    if "exit_status=0" not in log:
        fail(f"nonzero or absent exit receipt: {name}")
    if re.search(r"error\(|error:|declaration has metavariables|sorryAx", log):
        fail(f"error or sorryAx in receipt: {name}")
    if "warning:" in log:
        fail(f"untriaged warning in final receipt: {name}")
    source_digest = digest(source)
    if source_digest not in log:
        fail(f"source hash does not match receipt: {name}: {source_digest}")
    if EXPECTED_VERSION not in log:
        fail(f"Lean version missing or mismatched in receipt: {name}")
    output_rel = {
        "normalization-core-final": "build/PalomarEinstein/E12/NormalizationCore.olean",
        "off-diagonal-final": "build/PalomarEinstein/E12/OffDiagonal.olean",
        "convention-controls-final": "build/PalomarEinstein/E12/ConventionControls.olean",
        "historical-seed-dependency-final": "build/Historical/Seed/Electrodynamics.olean",
        "historical-seed-wrapper-final": "build/PalomarEinstein/HistoricalSeed.olean",
        "regression-controls-final": "build/PalomarEinstein/E12/RegressionControls.olean",
        "aggregate-final": "build/PalomarEinstein/E12.olean",
    }[name]
    if not (MEMBER / output_rel).is_file():
        fail(f"missing compiled olean: {output_rel}")
    elapsed = re.search(r"Elapsed \(wall clock\) time \(h:mm:ss or m:ss\): ([^\n]+)", log)
    maxrss = re.search(r"Maximum resident set size \(kbytes\): (\d+)", log)
    resource_rows.append(f"{name}\t{elapsed.group(1) if elapsed else 'UNKNOWN'}\t{maxrss.group(1) if maxrss else 'UNKNOWN'}")
    actual = {m.group(1): m.group(2) for m in re.finditer(
        r"'([^']+)' (does not depend on any axioms|depends on axioms: \[[^\]]*\])",
        log, flags=re.S)}
    for expected_decl in re.findall(r"(?m)^#print axioms\s+([^\s]+)\s*$", source.read_text()):
        candidates = [full for full in actual if full == expected_decl or full.endswith("." + expected_decl)]
        if len(candidates) != 1:
            fail(f"expected exactly one axiom report for {expected_decl} in {name}, got {candidates}")
        status = actual[candidates[0]]
        deps = set() if status.startswith("does not") else set(
            item.strip() for item in status.removeprefix("depends on axioms: [").removesuffix("]").split(",") if item.strip())
        if not deps <= ALLOWED:
            fail(f"forbidden axioms {sorted(deps - ALLOWED)} in {candidates[0]}")
        axiom_rows.append(f"{candidates[0]}\t{','.join(sorted(deps)) if deps else 'NONE'}\t{name}")
        printed_count += 1
    print(f"PASS {name}: exit 0, source hash, olean, no errors/warnings, permitted axioms")

# Own source files may not hide an incomplete proof or a custom axiom. Historical
# input comments are deliberately not token-scanned as if they were new code.
own_sources = [MEMBER / "PalomarEinstein/E12.lean", *sorted((MEMBER / "PalomarEinstein/E12").glob("*.lean"))]
for source in own_sources:
    text = source.read_text()
    if re.search(r"\b(sorry|sorryAx|native_decide|admit)\b", text) or re.search(r"(?m)^\s*axiom\b", text):
        fail(f"forbidden proof construct in {source.relative_to(MEMBER)}")
print(f"PASS forbidden-construct scan: {len(own_sources)} member-owned Lean files")

py_log = (MEMBER / "logs/normalization-checks-final.log").read_text()
py_source = MEMBER / "scripts/normalization_checks.py"
if "exit_status=0" not in py_log or "ALL ASSERTIONS PASSED" not in py_log:
    fail("symbolic control did not pass")
if digest(py_source) not in py_log:
    fail("symbolic control source hash mismatch")
print("PASS exact symbolic controls and source hash")

(MEMBER / "manifests/AXIOMS.tsv").write_text(
    "declaration\taxioms\treceipt\n" + "\n".join(axiom_rows) + "\n")
(MEMBER / "manifests/RESOURCES.tsv").write_text("\n".join(resource_rows) + "\n")
print(f"PASS final axiom coverage: {printed_count} printed declarations")
print(f"WROTE {MEMBER / 'manifests/AXIOMS.tsv'}")
print(f"WROTE {MEMBER / 'manifests/RESOURCES.tsv'}")
print("ALL E12 RECEIPTS PASSED")
