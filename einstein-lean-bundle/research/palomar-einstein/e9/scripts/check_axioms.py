#!/usr/bin/env python3
"""Reject disallowed axioms, missing output and untriaged warnings in the final log."""
from __future__ import annotations

import re
import sys
from pathlib import Path

lane = Path(sys.argv[1]).resolve()
log = Path(sys.argv[2]).resolve()
text = log.read_text()
commands = re.findall(
    r"^#print axioms (\S+)",
    (lane / "PalomarEinstein/E9/Axioms.lean").read_text(),
    flags=re.M,
)
outputs = re.findall(r"depends on axioms: \[([^]]*)\]", text)
if len(outputs) != len(commands):
    raise SystemExit(f"axiom output count {len(outputs)} != command count {len(commands)}")
allowed = {"propext", "Classical.choice", "Quot.sound"}
for index, output in enumerate(outputs, start=1):
    found = {item.strip() for item in output.split(",") if item.strip()}
    if not found <= allowed:
        raise SystemExit(f"disallowed axiom(s) at report {index}: {sorted(found - allowed)}")
if re.search(r"^.*\bwarning:", text, flags=re.M):
    raise SystemExit("untriaged warning in final verification log")
for command in commands:
    if f"'{command}' depends on axioms:" not in text:
        raise SystemExit(f"missing named axiom report for {command}")
print(f"final axiom/warning audit: PASS ({len(outputs)} reports, permitted axioms only)")
