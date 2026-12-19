#!/usr/bin/env python3
"""Regenerate E9's one-per-theorem axiom audit deterministically."""
from __future__ import annotations

import re
import sys
from pathlib import Path

lane = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
root = lane / "PalomarEinstein/E9"
rows: list[tuple[Path, str]] = []
for path in sorted(root.rglob("*.lean")):
    if path.name == "Axioms.lean":
        continue
    namespace = "PalomarEinstein.E9.Historical" if "Historical" in path.parts else "PalomarEinstein.E9"
    for line in path.read_text().splitlines():
        match = re.match(r"^(?:@\[simp\] )?(?:theorem|lemma) ([A-Za-z0-9_]+)", line)
        if match:
            rows.append((path, f"{namespace}.{match.group(1)}"))
header = """import PalomarEinstein.E9.Controls
import PalomarEinstein.E9.DeterminantJet

/-!
# Kernel axiom audit for every retained E9 theorem

`scripts/check_sources.py` checks that this list has exactly the same fully
qualified declaration names as the source modules, with neither omissions nor
stale extras.  Only propext, Classical.choice, and Quot.sound are accepted.
-/

"""
chunks = [header]
current = None
for path, name in rows:
    relative = path.relative_to(lane)
    if relative != current:
        chunks.append(f"-- {relative.as_posix()}\n")
        current = relative
    chunks.append(f"#print axioms {name}\n")
(root / "Axioms.lean").write_text("".join(chunks))
print(f"generated {len(rows)} axiom commands")
