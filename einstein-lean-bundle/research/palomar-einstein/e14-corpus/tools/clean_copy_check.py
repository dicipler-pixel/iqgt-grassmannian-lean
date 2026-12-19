#!/usr/bin/env python3
"""Cold-copy the lane plus its declared closed source set and rerun all gates.

This is deliberately stronger than deleting local .olean files: the checks run
against a new repository root containing only paths listed in SOURCES.tsv and
this lane's source files. The temporary copy is removed on exit. It is not a
claim that unlisted prior reports or unrelated project files were cloned.
"""
from __future__ import annotations

import argparse
import csv
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile


def execute(command: list[str], cwd: Path, timeout: int) -> None:
    print("cold_command=" + shlex.join(command), flush=True)
    result = subprocess.run(command, cwd=cwd, text=True, capture_output=True,
                            timeout=timeout, env=dict(os.environ, PYTHONUNBUFFERED="1"))
    print(result.stdout + result.stderr, end="", flush=True)
    print(f"cold_exit_status={result.returncode}", flush=True)
    if result.returncode != 0:
        raise RuntimeError(f"cold command failed: {command}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--lane-root", type=Path, default=Path.cwd())
    parser.add_argument("--repo-root", type=Path, required=True)
    args = parser.parse_args()
    lane = args.lane_root.resolve()
    repo = args.repo_root.resolve()
    scratch = lane / ".scratch"
    scratch.mkdir(exist_ok=True)
    with (lane / "SOURCES.tsv").open(encoding="utf-8", newline="") as handle:
        source_paths = [row["path"] for row in csv.DictReader(handle, delimiter="\t")]
    if len(source_paths) != 41 or len(set(source_paths)) != 41:
        raise SystemExit("cold-copy gate expects exactly 41 unique declared sources")

    with tempfile.TemporaryDirectory(prefix="e14-cold-", dir=scratch) as temporary:
        cold_repo = Path(temporary) / "repo"
        cold_lane = cold_repo / "research/palomar-einstein/e14-corpus"
        cold_lane.parent.mkdir(parents=True)
        ignored = shutil.ignore_patterns(".scratch", "logs", "__pycache__",
                                         "*.olean", "*.ilean", "*.trace")
        shutil.copytree(lane, cold_lane, ignore=ignored)
        if list(cold_lane.rglob("*.olean")) or (cold_lane / ".scratch").exists():
            raise SystemExit("cold lane was contaminated by build/cache artifacts")
        for relative in source_paths:
            source = repo / relative
            target = cold_repo / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
        print("cold_copy=lane without logs/scratch/oleans + 41 listed source payloads only")
        execute([sys.executable, "tools/check_inventory.py", "--lane-root", ".",
                 "--repo-root", str(cold_repo)], cold_lane, 60)
        execute([sys.executable, "tools/negative_controls.py", "--lane-root", ".",
                 "--repo-root", str(cold_repo)], cold_lane, 90)
        execute([sys.executable, "tools/lean_controls.py", "--lane-root", "."], cold_lane, 120)
        print("cold_copy_full_gate: PASS")
    print("cold_copy_removed=True")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
