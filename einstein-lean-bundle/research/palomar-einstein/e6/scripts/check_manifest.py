#!/usr/bin/env python3
"""Cross-check E6 source hashes, imports, environment and declaration coverage."""
import csv
from hashlib import sha256
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT.parents[2]
manifest = json.loads((ROOT / "manifests/MANIFEST.json").read_text(encoding="utf-8"))
source = (ROOT / manifest["source"]).read_text(encoding="utf-8")

def digest(path: Path) -> str:
    h = sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()

def require(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)

require(digest(ROOT / manifest["source"]) == manifest["sourceSha256"],
        "manifest/source SHA mismatch")
imports = [line.removeprefix("import ") for line in source.splitlines()
           if line.startswith("import ")]
require(imports == manifest["imports"], "manifest imports differ from source")
printed = [line.split()[2] for line in source.splitlines()
           if line.startswith("#print axioms ")]
with (ROOT / manifest["declarationLedger"]).open(encoding="utf-8", newline="") as stream:
    declarations = list(csv.DictReader(stream, delimiter="\t"))
ledger_names = [row["declaration"] for row in declarations]
require(len(ledger_names) == len(set(ledger_names)), "duplicate declaration ledger row")
require(ledger_names == printed,
        f"declaration ledger/source mismatch: ledger={len(ledger_names)}, prints={len(printed)}")

with (ROOT / manifest["sourceLedger"]).open(encoding="utf-8", newline="") as stream:
    sources = list(csv.DictReader(stream, delimiter="\t"))
for row in sources:
    path = PROJECT / row["retained_path"]
    require(path.is_file(), f"missing retained input {path}")
    actual = digest(path)
    require(actual == row["sha256"], f"input hash changed for {row['id']}: {actual}")

environment = json.loads((ROOT.parent / "ENVIRONMENT.json").read_text(encoding="utf-8"))
require(manifest["externalPalomarCertification"] is False, "external certification overclaim")
require(environment["externalPalomarCertification"] is False, "root certification mismatch")
require(manifest["mathlibHead"] == environment["mathlibHead"], "mathlib pin mismatch")
require(manifest["lean"]["toolchain"] == environment["toolchain"], "toolchain mismatch")
require((ROOT.parent / "lean-toolchain").read_text(encoding="utf-8").strip()
        == manifest["lean"]["toolchain"], "lean-toolchain file mismatch")
require(manifest["secondMetricJetExtractedInLean"] is False, "hidden second-jet completion claim")
require(manifest["deSitterLeanManifoldProof"] is False, "hidden de Sitter completion claim")
require(manifest["wholeCorpusClaim"] is False, "whole-corpus overclaim")

print(f"PASS: manifest matches source SHA and exact {len(imports)} imports")
print(f"PASS: {len(printed)} declaration rows exactly match #print axioms commands")
print(f"PASS: recomputed hashes for all {len(sources)} retained Lean/script/primary inputs")
print("PASS: Lean/mathlib pins and explicit analytic/corpus noncoverage flags match root")
