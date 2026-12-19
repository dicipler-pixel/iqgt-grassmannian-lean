#!/usr/bin/env python3
"""Fail unless the actual compiler and all local dependency HEADs match ENVIRONMENT.json."""
from pathlib import Path
import json
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
ENV = json.loads((ROOT / "ENVIRONMENT.json").read_text())
errors = []

def check(ok: bool, message: str) -> None:
    if ok:
        print(f"PASS: {message}")
    else:
        errors.append(message)
        print(f"FAIL: {message}", file=sys.stderr)

def run(argv: list[str]) -> tuple[int, str]:
    proc = subprocess.run(argv, text=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, check=False)
    return proc.returncode, proc.stdout.strip()

status, out = run(["lean", "--version"])
print(f"$ lean --version\n{out}\nexit_status={status}")
match = re.search(r"Lean \(version ([^,]+).*commit ([0-9a-f]{40})", out)
check(status == 0 and match is not None, "Lean version command succeeds with a full commit")
if match:
    check(match.group(1) == ENV["leanVersion"], f"Lean version is {ENV['leanVersion']}")
    check(match.group(2) == ENV["leanCommit"], f"Lean commit is {ENV['leanCommit']}")
check((ROOT / "lean-toolchain").read_text().strip() == ENV["toolchain"],
      f"lean-toolchain is exactly {ENV['toolchain']}")
check(Path(ENV["mathlibRequirePath"]).resolve().as_posix() == ENV["mathlibResolvedPath"],
      f"mathlib symlink resolves to {ENV['mathlibResolvedPath']}")

for dep in ENV["dependencies"]:
    directory = dep["directory"]
    status, out = run(["git", f"-c", f"safe.directory={directory}", "-C", directory,
                       "rev-parse", "HEAD"])
    check(status == 0 and out == dep["head"],
          f"{dep['name']} HEAD is {dep['head']} (actual: {out!r}, exit {status})")

required = [
    Path("/opt/mathlib/.lake/build/lib/lean/Mathlib/Analysis/Real/Sqrt.olean"),
    Path("/opt/mathlib/.lake/build/lib/lean/Mathlib/Probability/BrownianMotion/Basic.olean"),
    Path("/opt/mathlib/.lake/build/lib/lean/Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.olean"),
]
for artifact in required:
    check(artifact.is_file(), f"prebuilt dependency artifact exists: {artifact}")

manifest = ROOT / "lake-manifest.json"
if manifest.exists():
    data = json.loads(manifest.read_text())
    check(data.get("packages") == [],
          "Lake manifest has no package requiring upstream replay (prebuilt adapter is used)")

if errors:
    print(f"Environment verification failed with {len(errors)} error(s).", file=sys.stderr)
    sys.exit(1)
print(f"Environment verified for {ROOT}")
