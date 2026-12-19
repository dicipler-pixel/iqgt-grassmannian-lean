#!/usr/bin/env python3
"""Run declared mathematical Python controls with hashes, timeouts and output receipts."""
from pathlib import Path
import csv
import hashlib
import json
import os
import shlex
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parent.parent
LOGS = ROOT / "logs/controls"


def main() -> int:
    selected = set(sys.argv[1:])
    with (ROOT / "checks/CONTROLS.tsv").open(newline="") as handle:
        rows = list(csv.DictReader(handle, delimiter="\t"))
    LOGS.mkdir(parents=True, exist_ok=True)
    results = []
    overall = 0
    for row in rows:
        if selected and row["id"] not in selected:
            continue
        ident = row["id"]
        base_kind, relative_cwd = row["cwd"].split(":", 1)
        cwd = ROOT / relative_cwd if base_kind == "palomar" else REPO / relative_cwd
        argv = json.loads(row["argv_json"])
        log = LOGS / f"{ident}.log"
        started = time.monotonic()
        output = []
        output.append(f"id={ident}")
        output.append(f"cwd={cwd}")
        output.append("command=" + shlex.join(argv))
        output.append(f"LEAN_PATH_preserved={os.environ.get('LEAN_PATH', '')}")
        for arg in argv:
            candidate = cwd / arg
            if arg.endswith(".py") and candidate.is_file():
                output.append(f"script_sha256={hashlib.sha256(candidate.read_bytes()).hexdigest()}  {candidate}")
        status = -1
        try:
            proc = subprocess.run(argv, cwd=cwd, env=dict(os.environ, PYTHONUNBUFFERED="1"),
                                  text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                  timeout=int(row["timeout_seconds"]), check=False)
            status = proc.returncode
            output.append(proc.stdout)
        except subprocess.TimeoutExpired as exc:
            status = 124
            output.append((exc.stdout or "") if isinstance(exc.stdout, str) else "")
            output.append(f"TIMEOUT after {row['timeout_seconds']} seconds")
        except OSError as exc:
            status = 125
            output.append(f"OS ERROR: {exc}")
        elapsed = time.monotonic() - started
        output.append(f"elapsed_seconds={elapsed:.3f}")
        output.append(f"exit_status={status}")
        passed = status == 0 and row["marker"] in "\n".join(output)
        output.append(f"control_result={'PASS' if passed else 'FAIL'}")
        log.write_text("\n".join(x for x in output if x is not None) + "\n")
        results.append({"id": ident, "log": str(log.relative_to(ROOT)), "exitStatus": status,
                        "elapsedSeconds": round(elapsed, 3), "marker": row["marker"],
                        "status": "PASS" if passed else "FAIL"})
        print(f"{ident}: {'PASS' if passed else 'FAIL'} status={status} elapsed={elapsed:.3f}s log={log.relative_to(ROOT)}")
        if not passed:
            overall = 1
            print(log.read_text()[-3000:], file=sys.stderr)
    summary = ROOT / "manifests/CONTROL_RESULTS.json"
    summary.write_text(json.dumps({"schema": "palomar-einstein-controls-v1", "results": results}, indent=2) + "\n")
    print(f"CONTROL TOTAL: {len(results)}; failures={sum(r['status'] != 'PASS' for r in results)}")
    return overall

if __name__ == "__main__":
    raise SystemExit(main())
