#!/usr/bin/env python3
"""Verify frozen-source hashes and accepted E15 build logs, then emit manifests."""
from pathlib import Path
import hashlib
import re

status_path = Path("logs/INDEPENDENT_BUILDS.tsv")
lines = status_path.read_text().splitlines()
assert lines[0] == "lane\tsource\tsha256\tlog\tstatus"
rows = [line.split("\t") for line in lines[1:] if line]
assert len(rows) == 23, len(rows)
files = ["REPORT.md", "build-retained.sh", "verify_manifest.py"]
out = [lines[0]]
for lane, source, old_hash, log, old_status in rows:
    p, lg = Path(source), Path(log)
    assert p.is_file() and lg.is_file(), (source, log)
    text = lg.read_text()
    digest = hashlib.sha256(p.read_bytes()).hexdigest()
    assert digest in text, (lane, digest, "source hash absent from its build log")
    assert "sorryAx" not in text and "error:" not in text, lane
    assert "exit_status=0" in text or ("exit=0" in text and "exit_status=1" not in text), lane
    out.append(f"{lane}\t{source}\t{digest}\t{log}\tPASS")
    files.extend([source, log])
status_path.write_text("\n".join(out) + "\n")
files.append(str(status_path))
for p in Path("retained").rglob("*.lean"):
    text = p.read_text()
    assert "native_decide" not in text, p
    assert not re.search(r"^\s*(axiom|sorry|admit)\b", text, re.M), p
for p in Path("retained/E9/build").glob("*.olean"):
    files.append(str(p))
unique = sorted(set(files))
with Path("DELIVERABLES.sha256").open("w") as f:
    for source in unique:
        f.write(f"{hashlib.sha256(Path(source).read_bytes()).hexdigest()}  {source}\n")
print(f"PASS: {len(rows)} independently compiled source/wrapper entries")
print("PASS: all source hashes match logs; no compiler errors or sorryAx")
print("PASS: forbidden explicit-construct scan over retained Lean sources")
print(f"Wrote DELIVERABLES.sha256 for {len(unique)} files")
