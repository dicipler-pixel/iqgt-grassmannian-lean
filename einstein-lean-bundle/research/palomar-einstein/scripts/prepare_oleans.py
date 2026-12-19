#!/usr/bin/env python3
"""Expose configured, prebuilt dependency artifacts without writing outside this project.

Lake 5 replaces LEAN_PATH for build jobs. A Lake-level mathlib `require` also tries
upstream trace replay into the read-only installation. We therefore verify the actual
checkouts and populate only this package's .lake/build/lib/lean with top-level symlinks.
"""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
ENV = json.loads((ROOT / "ENVIRONMENT.json").read_text())
subprocess.run([sys.executable, str(ROOT / "scripts/check_environment.py")], check=True)
OUT = ROOT / ".lake/build/lib/lean"
OUT.mkdir(parents=True, exist_ok=True)
configured = os.environ.get("LEAN_PATH", "")
if not configured:
    raise SystemExit("configured LEAN_PATH is empty; refusing to guess a dependency environment")
allowed = (Path("/opt/mathlib").resolve(), Path("/opt/cslib").resolve())
links = []
missing = []
for raw in configured.split(":"):
    if not raw:
        continue
    source = Path(raw)
    # Lake and Lean already supply their own sysroot, and a project-root entry is local output.
    if source == OUT or source.resolve() == Path("/opt/lean/lib/lean").resolve():
        continue
    if not source.is_dir():
        missing.append(raw)
        continue
    resolved = source.resolve()
    if not any(resolved == base or base in resolved.parents for base in allowed):
        raise SystemExit(f"refusing unapproved external artifact root: {source} -> {resolved}")
    for item in sorted(source.iterdir(), key=lambda p: p.name):
        target = OUT / item.name
        entry = {"name": item.name, "source": str(item), "artifactRoot": raw}
        if target.is_symlink():
            if Path(os.readlink(target)) != item:
                raise SystemExit(f"conflicting symlink: {target} -> {os.readlink(target)}")
        elif target.exists():
            raise SystemExit(f"refusing to replace a real Lake output or duplicate: {target}")
        else:
            target.symlink_to(item)
        links.append(entry)
if not any(x["source"].startswith("/opt/mathlib") and x["name"] == "Mathlib" for x in links):
    raise SystemExit("configured LEAN_PATH did not expose the mathlib Mathlib artifact tree")
record = {
    "schema": "palomar-einstein-prebuilt-olean-adapter-v1",
    "mathlibHead": ENV["mathlibHead"],
    "leanCommit": ENV["leanCommit"],
    "environmentSha256": hashlib.sha256((ROOT / "ENVIRONMENT.json").read_bytes()).hexdigest(),
    "scriptSha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    "configuredLeanPathSha256": hashlib.sha256(configured.encode()).hexdigest(),
    "missingOptionalRoots": missing,
    "links": links,
}
path = ROOT / "manifests/olean-adapter.json"
tmp = path.with_suffix(".json.tmp")
tmp.write_text(json.dumps(record, indent=2) + "\n")
tmp.replace(path)
print(f"PASS: {len(links)} checked top-level artifact symlinks in {OUT}")
print(f"PASS: wrote {path}")
for item in missing:
    print(f"NOTE: configured artifact root is absent and was skipped: {item}")
