#!/usr/bin/env python3
"""Validate one preserved counterexample receipt with a narrow warning exception."""
from pathlib import Path
import re
import sys

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
if len(sys.argv) != 3:
    raise SystemExit("usage: triage_counterexample_log.py NAME LOG")
name, path = sys.argv[1], Path(sys.argv[2])
text = path.read_text()
errors = []
if "exit_status=0" not in text.splitlines():
    errors.append("missing exit_status=0")
if "error:" in text or "sorryAx" in text:
    errors.append("compiler error or sorryAx")
for body in re.findall(r"depends on axioms:\s*\[(.*?)\]", text, re.S):
    used = {x.strip() for x in body.replace("\n", " ").split(",") if x.strip()}
    if not used <= ALLOWED:
        errors.append(f"forbidden axiom set: {used}")
warnings = re.findall(r"warning:", text)
if name == "false-gamma":
    if len(warnings) != 1:
        errors.append(f"expected one frozen deprecated-import warning, found {len(warnings)}")
    if "Mathlib.Data.Real.Sqrt" not in text or "has been deprecated" not in text or \
       "import Mathlib.Analysis.Real.Sqrt" not in text:
        errors.append("warning is not the documented Data.Real.Sqrt deprecation")
elif name in {"one-sided-frame", "unrestricted-rms"}:
    if len(warnings) != 2:
        errors.append(f"expected two frozen sequence/style warnings, found {len(warnings)}")
    expected_location = ("provenance/smxs5s3ep/m15/FrameCounterexample.lean:29:14"
                         if name == "one-sided-frame" else
                         "provenance/smxs5s3ep/m15/BrownianCounterexample.lean:34:21")
    if expected_location not in text or \
       "Unused tactic linter" not in text or "unnecessarySeqFocus" not in text:
        errors.append(f"{name} warnings are not the documented sequence/style pair")
elif warnings:
    errors.append(f"{len(warnings)} untriaged warning marker(s)")
if errors:
    for error in errors:
        print(f"FAIL: {error}", file=sys.stderr)
    raise SystemExit(1)
print(f"PASS: {name} exit/axioms/warning triage accepted; warnings={len(warnings)}")
