#!/usr/bin/env python3
"""Build every integrated module in dependency order with at most one Lake child."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import shlex
import subprocess
import sys
import time

from triage_module_output import evaluate as evaluate_warnings

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / ".lake/build/lib/lean"
LOGS = ROOT / "logs/topological"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--require-fresh", action="store_true",
                        help="reject pre-existing integrated oleans (for a cold copy)")
    parser.add_argument("--only", nargs="*", default=[], help="development-only module subset")
    args = parser.parse_args()
    data = json.loads((ROOT / "manifests/sources.json").read_text())
    modules = {m["module"]: m for m in data["modules"]}
    order = []
    state = {}
    def visit(name):
        if state.get(name) == 2:
            return
        if state.get(name) == 1:
            raise SystemExit(f"cycle at {name}")
        state[name] = 1
        for dependency in modules[name]["localImports"]:
            visit(dependency)
        state[name] = 2
        order.append(name)
    for name in sorted(modules):
        visit(name)
    if args.only:
        unknown = set(args.only) - set(modules)
        if unknown:
            raise SystemExit(f"unknown --only modules: {sorted(unknown)}")
        wanted = set(args.only)
        order = [name for name in order if name in wanted]
    LOGS.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ,
               MATHLIB_NO_CACHE_ON_UPDATE="1",
               HTTPS_PROXY="http://127.0.0.1:9", HTTP_PROXY="http://127.0.0.1:9",
               ALL_PROXY="http://127.0.0.1:9", PYTHONUNBUFFERED="1")
    results = []
    for name in order:
        mod = modules[name]
        artifact = OUT / (name.replace(".", "/") + ".olean")
        preexisting = artifact.exists()
        if args.require_fresh and preexisting:
            raise SystemExit(f"fresh build refused pre-existing integrated artifact: {artifact}")
        log = LOGS / (name.replace(".", "_") + ".log")
        command = ["lake", "build", "+" + name]
        started = time.monotonic()
        header = [f"module={name}", f"source={mod['source']}", f"source_sha256={mod['sha256']}",
                  f"command={shlex.join(command)}", f"preexisting_olean={str(preexisting).lower()}",
                  f"timed_lake=/usr/bin/time -f elapsed=maxrss_kb=exit {shlex.join(command)}"]
        try:
            proc = subprocess.run(["/usr/bin/time", "-f", "elapsed=%e maxrss_kb=%M exit=%x"] + command,
                                  cwd=ROOT, env=env, text=True, stdout=subprocess.PIPE,
                                  stderr=subprocess.STDOUT, timeout=240, check=False)
            status, output = proc.returncode, proc.stdout
        except subprocess.TimeoutExpired as exc:
            status = 124
            output = (exc.stdout or "") if isinstance(exc.stdout, str) else ""
            output += "\nTIMEOUT: 240 seconds"
        elapsed = time.monotonic() - started
        artifact_ok = status == 0 and artifact.is_file() and artifact.stat().st_size > 0
        errors = "error:" in output or "sorryAx" in output
        axiom_bad = False
        import re
        for body in re.findall(r"depends on axioms:\s*\[(.*?)\]", output, re.S):
            used = {item.strip() for item in body.replace("\n", " ").split(",") if item.strip()}
            if not used <= ALLOWED:
                axiom_bad = True
        receipt = "\n".join(header + [output, f"elapsed_seconds={elapsed:.3f}",
                            f"artifact={artifact}", f"artifact_ok={str(artifact_ok).lower()}",
                            f"exit_status={status}", "module_result=PENDING_LINTER_TRIAGE"]) + "\n"
        log.write_text(receipt)
        warning_audit = evaluate_warnings(name, mod["sha256"], log)
        passed = status == 0 and artifact_ok and not errors and not axiom_bad and warning_audit["ok"]
        triage_lines = ([f"linter_triage=PASS accepted_blocks={warning_audit['accepted']} compiler_blocks={warning_audit['blocks']}"]
                        if warning_audit["ok"] else
                        [f"linter_triage=FAIL {message}" for message in warning_audit["errors"]])
        receipt = receipt.replace("module_result=PENDING_LINTER_TRIAGE",
                                  "\n".join(triage_lines) + f"\nmodule_result={'PASS' if passed else 'FAIL'}")
        log.write_text(receipt)
        results.append({"module": name, "source": mod["source"], "sha256": mod["sha256"],
                        "command": shlex.join(command), "preexistingOlean": preexisting,
                        "artifact": str(artifact), "log": str(log.relative_to(ROOT)),
                        "elapsedSeconds": round(elapsed, 3), "exitStatus": status,
                        "artifactOk": artifact_ok, "status": "PASS" if passed else "FAIL"})
        print(f"{name}: {'PASS' if passed else 'FAIL'} exit={status} elapsed={elapsed:.3f}s "
              f"preexisting={str(preexisting).lower()} log={log.relative_to(ROOT)}", flush=True)
        if not passed:
            print(receipt[-5000:], file=sys.stderr)
            break
    table = ROOT / "manifests/TOPOLOGICAL_BUILDS.json"
    table.write_text(json.dumps({"schema": "palomar-einstein-topological-builds-v1",
                                 "mathlibHead": data["mathlibHead"],
                                 "requireFresh": args.require_fresh, "results": results}, indent=2) + "\n")
    good = len(results) == len(order) and all(r["status"] == "PASS" for r in results)
    print(f"TOPOLOGICAL RESULT: {len(results)}/{len(order)} modules passed")
    return 0 if good else 1

if __name__ == "__main__":
    raise SystemExit(main())
