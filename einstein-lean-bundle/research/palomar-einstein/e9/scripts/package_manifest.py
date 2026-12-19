#!/usr/bin/env python3
"""Package a complete deterministic E9 receipt manifest; ignore no deliverable."""
from __future__ import annotations

import hashlib
import sys
from pathlib import Path

root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
sets = {
    "lean": sorted((root / "PalomarEinstein").rglob("*.lean")),
    "olean": sorted((root / "build-focused").rglob("*.olean")),
    "scripts": sorted(
        path for path in (root / "scripts").iterdir()
        if path.is_file() and path.suffix in {".py", ".sh"}
    ),
}
for kind, minimum in (("lean", 8), ("olean", 8), ("scripts", 5)):
    if len(sets[kind]) < minimum:
        raise SystemExit(f"incomplete {kind} artifacts: {len(sets[kind])} < {minimum}")
required_modules = {
    "PalomarEinstein/E9.lean",
    "PalomarEinstein/E9/Axioms.lean",
    "PalomarEinstein/E9/Controls.lean",
    "PalomarEinstein/E9/DeterminantJet.lean",
    "PalomarEinstein/E9/Geometry.lean",
    "PalomarEinstein/E9/MetricJet.lean",
    "PalomarEinstein/E9/Historical/Curvature.lean",
    "PalomarEinstein/E9/Historical/CurvatureExamples.lean",
}
actual_modules = {str(path.relative_to(root)) for path in sets["lean"]}
if not required_modules <= actual_modules:
    raise SystemExit(f"missing modules: {sorted(required_modules - actual_modules)}")
auxiliary = [
    root / "REPORT.md",
    root / "SOURCE_AUDIT.md",
    root / "coverage.json",
    root / "logs/FINAL.log",
]
for path in auxiliary:
    if not path.is_file():
        raise SystemExit(f"missing receipt/documentation file: {path}")
paths = sorted(set(sets["lean"] + sets["olean"] + sets["scripts"] + auxiliary))
lines = []
for path in paths:
    digest = hashlib.sha256(path.read_bytes()).hexdigest()
    lines.append(f"{digest}  {path.relative_to(root)}\n")
(root / "DELIVERABLES.sha256").write_text("".join(lines))
print(f"packaged_artifact_count={len(paths)}")
