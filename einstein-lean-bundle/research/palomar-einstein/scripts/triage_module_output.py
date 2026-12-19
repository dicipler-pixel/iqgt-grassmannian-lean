#!/usr/bin/env python3
"""Source-hash-pinned, full-block warning triage for integrated module receipts."""
from pathlib import Path
import hashlib
import json
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
BASELINES = ROOT / "checks/LINTER_BASELINES"


def warning_blocks(text: str) -> list[str]:
    starts = list(re.finditer(r"(?m)^warning:", text))
    blocks = []
    for index, match in enumerate(starts):
        end = starts[index + 1].start() if index + 1 < len(starts) else len(text)
        block = text[match.start():end]
        later = re.search(r"(?m)^(?:info:|✔|ℹ|Build completed|elapsed=|module=|source=|command=)", block[9:])
        if later:
            block = block[:9 + later.start()]
        blocks.append(block.rstrip() + "\n")
    return blocks


def warning_source(block: str) -> str:
    first = block.splitlines()[0]
    lake = re.match(r"^warning:\s+(.+?):(\d+):(\d+):", first)
    direct = re.match(r"^(.+?):(\d+):(\d+):\s+warning:", first)
    match = lake or direct
    if match is None:
        return "<unparsed>"
    return match.group(1)


def evaluate(module: str, source_sha: str, log: Path) -> dict:
    text = log.read_text()
    blocks = warning_blocks(text)
    baselines = []
    for path in sorted(BASELINES.glob("*.json")):
        baseline = json.loads(path.read_text())
        source = ROOT / baseline["source"]
        if not source.is_file() or hashlib.sha256(source.read_bytes()).hexdigest() != baseline["sourceSha256"]:
            return {"ok": False, "errors": [f"stale source for warning triage baseline: {source}"],
                    "blocks": len(blocks), "accepted": 0}
        baselines.append((path, baseline))
    own_path = BASELINES / f"{module}.json"
    own_baseline = json.loads(own_path.read_text()) if own_path.is_file() else None
    if own_baseline is not None and own_baseline["sourceSha256"] != source_sha:
        return {"ok": False, "errors": [f"stale warning triage baseline for {module}"],
                "blocks": len(blocks), "accepted": 0}
    remaining = list(own_baseline["warnings"]) if own_baseline is not None else []
    unknown = []
    matched = 0
    for block in blocks:
        fingerprint = hashlib.sha256(block.encode()).hexdigest()
        origin = warning_source(block)
        match = None
        for _, baseline in baselines:
            if baseline["source"] != origin:
                continue
            match = next((entry for entry in baseline["warnings"]
                          if entry["blockSha256"] == fingerprint), None)
            if match is not None:
                break
        if match is None:
            unknown.append((fingerprint, origin, block.splitlines()[0]))
        else:
            matched += 1
            if match in remaining:
                remaining.remove(match)
    errors = []
    if unknown:
        errors.append(f"{len(unknown)} untriaged warning block(s): " +
                      "; ".join(f"{fp}:{origin}:{line}" for fp, origin, line in unknown))
    if remaining:
        errors.append(f"{len(remaining)} registered warning block(s) for {module} are missing")
    return {"ok": not errors, "errors": errors, "blocks": len(blocks), "accepted": matched}


def main() -> int:
    if len(sys.argv) != 4:
        print("usage: triage_module_output.py MODULE SOURCE_SHA256 LOG", file=sys.stderr)
        return 2
    result = evaluate(sys.argv[1], sys.argv[2], Path(sys.argv[3]))
    if result["ok"]:
        print(f"PASS: {sys.argv[1]}: {result['blocks']} warning block(s), "
              f"{result['accepted']} source-pinned triaged warning(s)")
        return 0
    for error in result["errors"]:
        print(f"FAIL: {error}", file=sys.stderr)
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
