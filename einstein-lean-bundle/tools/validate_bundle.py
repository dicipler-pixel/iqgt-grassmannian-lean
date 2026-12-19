#!/usr/bin/env python3
"""Read-only validation of the Einstein Lean ZIP and its embedded manifest."""
from __future__ import annotations

import hashlib
import json
from pathlib import PurePosixPath
import sys
import zipfile

ARCHIVE = sys.argv[1] if len(sys.argv) > 1 else "results/einstein-lean-bundle.zip"
with zipfile.ZipFile(ARCHIVE) as zf:
    metadata_name = None
    for name in zf.namelist():
        if name.endswith("/BUNDLE_MANIFEST.json"):
            metadata_name = name
            break
    if metadata_name is None:
        raise SystemExit("FAIL: BUNDLE_MANIFEST.json is absent")
    manifest = json.loads(zf.read(metadata_name))
    prefix = manifest["bundleRoot"] + "/"
    expected = set()
    lean_count = 0
    for payload in manifest["payloads"]:
        rel = PurePosixPath(payload["path"])
        if rel.is_absolute() or ".." in rel.parts or ".lake" in rel.parts:
            raise SystemExit(f"FAIL: unsafe/cache artifact path: {rel}")
        if rel.suffix in {".olean", ".ilean", ".pyc"}:
            raise SystemExit(f"FAIL: compiled artifact included: {rel}")
        if rel.suffix == ".lean":
            lean_count += 1
        name = prefix + rel.as_posix()
        expected.add(name)
        data = zf.read(name)
        assert len(data) == payload["bytes"], f"byte mismatch: {rel}"
        assert hashlib.sha256(data).hexdigest() == payload["sha256"], f"hash mismatch: {rel}"
        archived_mode = (zf.getinfo(name).external_attr >> 16) & 0o777
        assert archived_mode == payload["posixMode"], f"POSIX mode mismatch: {rel}"
    assert lean_count == manifest["includedLeanSourceCount"] == 192
    for extra in ("BUNDLE_README.md", "BUNDLE_MANIFEST.json", "SHA256SUMS"):
        assert zf.read(prefix + extra), f"missing {extra}"
    actual = set(zf.namelist())
    assert actual == expected | {prefix + extra for extra in ("BUNDLE_README.md", "BUNDLE_MANIFEST.json", "SHA256SUMS")}, "unlisted/missing ZIP entries"
    assert zf.testzip() is None, "CRC failure"
print(json.dumps({
    "status": "PASS",
    "archive": ARCHIVE,
    "payloadsVerified": len(manifest["payloads"]),
    "leanSourcesVerified": lean_count,
    "bytesVerified": sum(p["bytes"] for p in manifest["payloads"]),
    "sha256": hashlib.sha256(open(ARCHIVE, "rb").read()).hexdigest(),
}, indent=2))
