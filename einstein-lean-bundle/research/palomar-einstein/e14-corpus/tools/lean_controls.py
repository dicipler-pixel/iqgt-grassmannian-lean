#!/usr/bin/env python3
"""Compile E14, audit its axiom report, and run semantic Lean failures."""
from __future__ import annotations

import argparse
import hashlib
import os
from pathlib import Path
import shlex
import subprocess
import tempfile


def run(command: list[str], **kwargs) -> subprocess.CompletedProcess[str]:
    print("command=" + shlex.join(command))
    return subprocess.run(command, text=True, capture_output=True, **kwargs)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--lane-root", type=Path, default=Path.cwd())
    args = parser.parse_args()
    lane = args.lane_root.resolve()
    build = lane / ".scratch/lean"
    (build / "PalomarEinstein/E14").mkdir(parents=True, exist_ok=True)
    source = lane / "PalomarEinstein/E14/CorpusInventory.lean"
    olean = build / "PalomarEinstein/E14/CorpusInventory.olean"
    source_hash = hashlib.sha256(source.read_bytes()).hexdigest()
    print("source_sha256=" + source_hash)

    version = run(["lean", "--version"], cwd=lane, timeout=20)
    print(version.stdout + version.stderr, end="")
    if version.returncode != 0 or "4.35.0" not in version.stdout:
        print("active Lean is not 4.35.0")
        return 1

    positive = run(["lean", "-j1", "-o", str(olean), str(source)], cwd=lane, timeout=45)
    positive_output = positive.stdout + positive.stderr
    print(positive_output, end="")
    print(f"positive_exit_status={positive.returncode}")
    if positive.returncode != 0:
        return 1
    axiom_lines = [line for line in positive_output.splitlines() if "does not depend on any axioms" in line]
    if len(axiom_lines) != 20 or len(positive_output.splitlines()) != 20:
        print(f"unexpected axiom report: {len(axiom_lines)} clean lines, "
              f"{len(positive_output.splitlines())} total lines")
        return 1
    print("positive_axioms=20/20 with no axioms: PASS")

    environment = dict(os.environ)
    environment["LEAN_PATH"] = str(build) + os.pathsep + environment.get("LEAN_PATH", "")
    umbrella_source = lane / "PalomarEinstein/E14.lean"
    umbrella_olean = build / "PalomarEinstein/E14.olean"
    umbrella = run(["lean", "-j1", "-o", str(umbrella_olean), str(umbrella_source)],
                   cwd=lane, env=environment, timeout=45)
    print(umbrella.stdout + umbrella.stderr, end="")
    print(f"umbrella_exit_status={umbrella.returncode}")
    if umbrella.returncode != 0:
        return 1

    false_cases = [
        ("all_16_called_complete", "completeFacsimiles.length = 16"),
        ("waves_called_Schilpp_112", 'schilppOf "1918-waves" = some 112'),
        ("foundations_called_CPAE_7_1", 'cpaeOf "1918-foundations" = some (7, 1)'),
        ("terminal_785_called_786", "november4TerminalGap.retrievedLast = 786"),
        ("Lawson_called_original_complete",
         'accessOf "1920-lawson-target" = some .originalFacsimileComplete'),
    ]
    scratch = lane / ".scratch"
    with tempfile.TemporaryDirectory(prefix="e14-lean-controls-", dir=scratch) as temporary:
        for name, proposition in false_cases:
            path = Path(temporary) / f"{name}.lean"
            path.write_text(
                "import PalomarEinstein.E14.CorpusInventory\n"
                "open PalomarEinstein.E14.CorpusCoverage\n"
                f"example : {proposition} := by decide\n", encoding="utf-8")
            result = run(["lean", "-j1", str(path)], cwd=lane, env=environment, timeout=30)
            output = result.stdout + result.stderr
            print(output, end="")
            # A failing import or syntax error is not a valid semantic control.
            if result.returncode == 0 or "is false" not in output or "decide" not in output:
                print(f"{name}: INVALID CONTROL status={result.returncode}")
                return 1
            print(f"{name}: EXPECTED REJECTION with nonzero status {result.returncode}: PASS")
    print(f"lean_negative_controls={len(false_cases)}: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
