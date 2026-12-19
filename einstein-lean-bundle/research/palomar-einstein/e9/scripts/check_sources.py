#!/usr/bin/env python3
"""Check E9 source hygiene, declaration coverage, internal DAG and input pins."""
from __future__ import annotations

import hashlib
import json
import re
import sys
from pathlib import Path

lane = Path(sys.argv[1]).resolve()
project = Path(sys.argv[2]).resolve()
source_root = lane / "PalomarEinstein"
expected_inputs = {
    "Curvature.lean": "e545acf95634b0828c26cab7004be65810f4bd26385ec0c4e4150d50133a1ac1",
    "CurvatureExamples.lean": "feaba612ab5f5a6c47d5a24e18ad4b5f08779b38fb8a1661d71756c180b42f74",
    "Axioms.lean": "af8bbdabbc26cd716ff84d5919f067be199b1898e3dd987750bb496bad068a65",
}
prior = project / ".ultramath/smxs5s3ep/m9"
input_receipts = {}
for name, expected in expected_inputs.items():
    path = prior / name
    data = path.read_bytes()
    actual = hashlib.sha256(data).hexdigest()
    if actual != expected:
        raise SystemExit(f"accepted input hash mismatch: {path}: {actual}")
    input_receipts[str(path.relative_to(project))] = actual

forbidden = re.compile(
    r"(?m)\bsorry\b|\bsorryAx\b|\bnative_decide\b|\badmit\b|"
    r"^\s*(?:axiom|unsafe)\b"
)
declaration_re = re.compile(r"^(?:@\[simp\] )?(?:theorem|lemma) ([A-Za-z0-9_]+)")
axiom_re = re.compile(r"^#print axioms (\S+)")
modules: dict[str, Path] = {}
expected: list[str] = []
source_hashes = {}
for path in sorted(source_root.rglob("*.lean")):
    rel = path.relative_to(lane)
    text = path.read_text()
    if forbidden.search(text):
        raise SystemExit(f"forbidden proof construct in {rel}")
    source_hashes[str(rel)] = hashlib.sha256(path.read_bytes()).hexdigest()
    module = str(rel.with_suffix("")).replace("/", ".")
    modules[module] = path
    if path.name == "Axioms.lean":
        continue
    ns = "PalomarEinstein.E9.Historical" if "Historical" in path.parts else "PalomarEinstein.E9"
    for line in text.splitlines():
        match = declaration_re.match(line)
        if match:
            expected.append(f"{ns}.{match.group(1)}")
if len(expected) != len(set(expected)):
    raise SystemExit("duplicate fully qualified E9 theorem declaration")

axioms_path = lane / "PalomarEinstein/E9/Axioms.lean"
actual = [
    match.group(1)
    for line in axioms_path.read_text().splitlines()
    if (match := axiom_re.match(line))
]
if len(actual) != len(set(actual)):
    raise SystemExit("duplicate #print axioms command")
if set(actual) != set(expected):
    raise SystemExit(json.dumps({
        "missing_axiom_commands": sorted(set(expected) - set(actual)),
        "stale_axiom_commands": sorted(set(actual) - set(expected)),
    }, indent=2))

# Every project-internal import must name an existing E9 module; detect cycles.
graph: dict[str, list[str]] = {}
for module, path in modules.items():
    imports = []
    for line in path.read_text().splitlines():
        if line.startswith("import PalomarEinstein.E9"):
            target = line.removeprefix("import ").strip()
            if target not in modules:
                raise SystemExit(f"missing internal E9 import {target} from {module}")
            imports.append(target)
    graph[module] = imports
visiting: set[str] = set()
visited: set[str] = set()
def visit(module: str) -> None:
    if module in visiting:
        raise SystemExit(f"import cycle at {module}")
    if module in visited:
        return
    visiting.add(module)
    for target in graph[module]:
        visit(target)
    visiting.remove(module)
    visited.add(module)
for module in graph:
    visit(module)
production_imports = graph["PalomarEinstein.E9"]
if any(name.endswith(".Controls") or name.endswith(".Axioms") for name in production_imports):
    raise SystemExit("production umbrella must not import controls or audit commands")

coverage = {
    "schema": "e9-source-coverage-v1",
    "acceptedInputSHA256": input_receipts,
    "sourceSHA256": source_hashes,
    "theoremCount": len(expected),
    "axiomCommandCount": len(actual),
    "declarations": sorted(expected),
    "internalImportDAG": graph,
    "productionImports": production_imports,
}
(lane / "coverage.json").write_text(json.dumps(coverage, indent=2, sort_keys=True) + "\n")
print(f"source/declaration/import audit: PASS ({len(expected)} theorems, {len(modules)} modules)")
