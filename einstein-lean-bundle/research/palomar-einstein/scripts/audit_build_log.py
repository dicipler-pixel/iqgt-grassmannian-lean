#!/usr/bin/env python3
"""Validate a successful integrated build log, all source hashes, warnings and axioms."""
from pathlib import Path
import json
import re
import sys

from triage_module_output import evaluate as evaluate_warnings

ROOT = Path(__file__).resolve().parents[1]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def main() -> int:
    if len(sys.argv) != 2:
        print("usage: audit_build_log.py BUILD_LOG", file=sys.stderr)
        return 2
    log = Path(sys.argv[1]).resolve()
    text = log.read_text()
    errors = []
    if not re.search(r"(?m)^exit_status=0$", text):
        errors.append("missing exact exit_status=0 receipt")
    if re.search(r"(?m)^exit_status=[1-9][0-9]*$", text):
        errors.append("nonzero compiler/build exit receipt")
    if re.search(r"(?m)^.*error:", text):
        errors.append("compiler/build error marker")
    # The consolidated axiom receipt is generated only from the environment
    # header and per-module logs. Re-evaluate every actual component warning;
    # accepted warnings remain visible and source/block-pinned, never erased.
    triaged = 0
    modules_manifest = json.loads((ROOT / "manifests/sources.json").read_text())
    for module in modules_manifest["modules"]:
        component = ROOT / "logs/topological" / (module["module"].replace(".", "_") + ".log")
        if not component.is_file():
            errors.append(f"missing module receipt for warning audit: {component}")
            continue
        result = evaluate_warnings(module["module"], module["sha256"], component)
        if not result["ok"]:
            errors.extend(f"{module['module']}: {message}" for message in result["errors"])
        else:
            triaged += result["accepted"]
    print_records = re.findall(r"depends on axioms:\s*\[(.*?)\]", text, re.S)
    axiom_counts = {}
    for record in print_records:
        names = [a.strip() for a in record.replace("\n", " ").split(",") if a.strip()]
        for name in names:
            axiom_counts[name] = axiom_counts.get(name, 0) + 1
            if name not in ALLOWED:
                errors.append(f"forbidden axiom {name}")
    no_axioms = len(re.findall(r"(?:does not depend on any axioms|depends on (?:no axioms|no axioms at all))", text))
    if not print_records and not no_axioms:
        errors.append("no #print axioms output found")
    if "sorryAx" in text or "declaration uses 'sorry'" in text:
        errors.append("sorryAx / sorry declaration marker in build log")

    manifest = json.loads((ROOT / "manifests/sources.json").read_text())
    missing = [m["source"] for m in manifest["modules"] if m["sha256"] not in text]
    if missing:
        errors.append(f"{len(missing)} integrated source hashes absent from build log: {missing}")
    logged_names = set(re.findall(r"'([^']+)'\s+(?:depends on axioms|does not depend on any axioms)", text))
    expected_prints = []
    for module in manifest["modules"]:
        for declaration in module.get("axiomDeclarations", []):
            expected_prints.append((module["source"], declaration))
            if declaration not in logged_names and not any(
                    name.endswith("." + declaration) for name in logged_names):
                errors.append(f"missing axiom report for {module['source']}: {declaration}")
    if errors:
        for error in errors:
            print(f"FAIL: {error}", file=sys.stderr)
        return 1
    print(f"PASS: exit status 0; no error markers; per-module warning triage accepted ({triaged} pinned historical warnings)")
    print(f"PASS: every one of {len(manifest['modules'])} integrated source SHA-256 values occurs in log")
    print(f"PASS: all {len(expected_prints)} registered #print declarations are covered by compiled reports")
    print(f"PASS: {len(print_records)} bracketed axiom reports and {no_axioms} axiom-free reports")
    print("PASS: axiom multiset is restricted to {propext, Classical.choice, Quot.sound}: "
          + json.dumps(axiom_counts, sort_keys=True))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
