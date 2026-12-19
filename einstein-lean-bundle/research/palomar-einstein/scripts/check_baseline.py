#!/usr/bin/env python3
"""Read-only verification of the mirrored prior accepted synthesis and sources."""
from pathlib import Path
import hashlib
import sys

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "provenance/smxs5s3ep/m15"
EXPECTED_E1 = "13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3"
EXPECTED_SEED = "f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946"
errors = []

def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

def check(ok: bool, message: str) -> None:
    if ok:
        print(f"PASS: {message}")
    else:
        errors.append(message)
        print(f"FAIL: {message}", file=sys.stderr)

check(BASE.is_dir(), "accepted synthesis mirror exists")
ledger = BASE / "logs/INDEPENDENT_BUILDS.tsv"
rows = ledger.read_text().splitlines()
check(rows[0] == "lane\tsource\tsha256\tlog\tstatus", "baseline ledger schema")
entries = [line.split("\t") for line in rows[1:] if line]
check(len(entries) == 23, f"baseline ledger has 23 independent entries (actual {len(entries)})")
for row in entries:
    if len(row) != 5:
        errors.append(f"malformed baseline ledger row: {row}")
        continue
    lane, source, expected, log, status = row
    p, lg = BASE / source, BASE / log
    check(p.is_file() and sha(p) == expected, f"{lane}: source hash {expected}")
    check(status == "PASS" and lg.is_file(), f"{lane}: accepted log exists and ledger is PASS")
    if lg.is_file():
        text = lg.read_text()
        check(expected in text, f"{lane}: source hash occurs in independent build log")
        check("exit_status=0" in text or ("exit=0" in text and "exit_status=1" not in text),
              f"{lane}: independent build log has a zero exit")

manifest = BASE / "DELIVERABLES.sha256"
count = 0
# Only these generated mirror products are removed by the source-only transfer.
# Their declared frozen hashes still have to match whenever the files are supplied.
regenerable_olean = {
    "retained/E9/build/Curvature.olean",
    "retained/E9/build/CurvatureExamples.olean",
}
for line in manifest.read_text().splitlines():
    expected, rel = line.split("  ", 1)
    p = BASE / rel
    if rel in regenerable_olean:
        if p.is_file():
            check(sha(p) == expected,
                  f"retained generated mirror artifact has its original hash: {rel}")
        else:
            print(f"SOURCE-ONLY TRANSFER: omitting regenerable mirror artifact {rel}")
        continue
    if not p.is_file() or sha(p) != expected:
        errors.append(f"baseline DELIVERABLES mismatch or missing: {rel}")
    count += 1
if not errors:
    print(f"PASS: all {count} files listed in baseline DELIVERABLES.sha256 match")

checks = [
    (BASE / "retained/E1/E1.lean", EXPECTED_E1, "corrected retained E1"),
    (BASE / "retained/Seed/Electrodynamics.lean", EXPECTED_SEED, "current retained seed"),
    (ROOT / "Historical/Seed/Electrodynamics.lean", EXPECTED_SEED, "byte-preserved integrated seed"),
]
for path, expected, label in checks:
    check(path.is_file() and sha(path) == expected, f"{label} SHA-256 is {expected}")
report = (BASE / "REPORT.md").read_text()
check("Schilpp" in report and "**112**" in report and "**119**" in report,
      "baseline report preserves Schilpp 112/119 correction")
check("cos" in report and "transcription-only sine" in report,
      "baseline report preserves facsimile cosine versus transcription-only sine")
if errors:
    print(f"Baseline verification failed with {len(errors)} error(s).", file=sys.stderr)
    sys.exit(1)
print("Baseline mirror verification passed without mutating its logs or manifests.")
