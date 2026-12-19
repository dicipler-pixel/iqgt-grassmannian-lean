#!/usr/bin/env python3
"""Bundle the two existing Einstein Lean workstreams, without compiling authors' code.

Run from the project root. The ZIP contains source files and declared historical
work products, not regenerable Lean build caches or a portable Mathlib checkout.
"""
from __future__ import annotations

import hashlib
import json
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path, PurePosixPath
import stat
import zipfile

PROJECT = Path.cwd().resolve()
BUNDLE_ROOT = "einstein-lean-bundle"
SOURCES = [Path("research/einstein-steps"), Path("research/palomar-einstein")]
OUTPUT = PROJECT / "results/einstein-lean-bundle.zip"
DOC_DIR = PROJECT / "results/einstein-bundle"
COMPILED_SUFFIXES = {".olean", ".ilean", ".pyc"}
CACHE_PARTS = {".lake", "__pycache__"}


def sha_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def relative(path: Path, root: Path) -> PurePosixPath:
    return PurePosixPath(path.relative_to(root).as_posix())


def exclusion(relative_path: PurePosixPath) -> str | None:
    cache = CACHE_PARTS.intersection(relative_path.parts)
    if cache:
        return "cache: " + "/".join(sorted(cache))
    if relative_path.suffix in COMPILED_SUFFIXES:
        return "compiled artifact: " + relative_path.suffix
    return None


def main() -> None:
    records = []
    skipped = Counter()
    roots_seen = []
    for source in SOURCES:
        source_root = PROJECT / source
        if not source_root.is_dir():
            raise RuntimeError(f"Missing workstream root: {source}")
        source_files = list(source_root.rglob("*.lean"))
        if not source_files:
            raise RuntimeError(f"No Lean source files found: {source}")
        roots_seen.append({"root": source.as_posix(), "expectedLeanSources": len(source_files)})
        for path in sorted(source_root.rglob("*")):
            if not path.is_file():
                continue
            rel = relative(path, source_root)
            target = source / rel
            why = exclusion(rel)
            if path.suffix == ".lean" and why:
                # The request includes ALL Lean source files, including vendored
                # or build-adjacent ones, even if their suffix is unusual elsewhere.
                raise AssertionError(f"Skipped a Lean source by cache rule: {target}")
            if why:
                skipped[why] += 1
                continue
            data = path.read_bytes()
            records.append({"source": path, "path": target.as_posix(), "data": data,
                            "bytes": len(data), "sha256": sha_bytes(data), "code": False})

    included_lean = [r for r in records if r["path"].endswith(".lean")]
    total_expected = sum(r["expectedLeanSources"] for r in roots_seen)
    if len(included_lean) != total_expected:
        raise AssertionError("Lean-source inclusion mismatch")
    

    # Every .lean source is included; no .lean file is silently lost through
    # a cache-name filter. Cached build products remain excluded.
    for entry in roots_seen:
        entry["includedLeanSources"] = sum(r["source"].parent.is_relative_to(PROJECT / entry["root"])
                                          and r["path"].endswith(".lean") for r in included_lean)
        if entry["includedLeanSources"] != entry["expectedLeanSources"]:
            raise AssertionError(f"Changed while scanning: {entry}")

    docs = {
        "BUNDLE_README.md": (DOC_DIR / "README.md").read_bytes(),
        "tools/build_einstein_bundle.py": (PROJECT / "results/build_einstein_bundle.py").read_bytes(),
        "tools/validate_bundle.py": (DOC_DIR / "validate_bundle.py").read_bytes(),
    }
    for name, data in docs.items():
        records.append({"source": None, "path": name, "data": data,
                        "bytes": len(data), "sha256": sha_bytes(data), "code": False})

    records.sort(key=lambda r: r["path"])
    manifest = {
        "schema": "einstein-lean-bundle-v1",
        "bundleRoot": BUNDLE_ROOT,
        "createdUTC": datetime.now(timezone.utc).isoformat(),
        "sourceProject": "p-e83e9260e97547f7bd74006cb6b6328f (local snapshot)",
        "rootRecords": roots_seen,
        "includedLeanSourceCount": len(included_lean),
        "includedLeanSourceBytes": sum(r["bytes"] for r in included_lean),
        "includedFileCount": len(records),
        "includedBytes": sum(r["bytes"] for r in records),
        "ignoredFileCounts": dict(sorted(skipped.items())),
        "toolchain": {
            "lean": "4.35.0",
            "leanCommit": "eb6cafb7290e8bd5f2937522d8d804f58f02bafc",
            "mathlibHead": "56a005855ea17e0b0958f73ec801ae140b0a1679",
            "externalPalomarCertification": False,
        },
        "exclusions": "Only .lake directories, Python caches, and .olean/.ilean/.pyc artifacts. Every .lean source file is included. The full /opt toolchain and Mathlib are not vendored.",
        "proofScope": "Source compilation and source-fidelity evidence remain separate. The bundled existing logs are not a fresh full-gate replay by this packaging script. Finite/local developments do not establish full GR or full Einstein-corpus validity. Some historical partial/failed attempts are included by design.",
        "payloads": [{"path": r["path"], "bytes": r["bytes"], "sha256": r["sha256"],
                      "posixMode": stat.S_IMODE(r["source"].stat().st_mode) if r["source"] is not None else 0o644}
                     for r in records],
    }
    external_manifest_path = PROJECT / "results/einstein-lean-bundle-manifest.json"
    external_manifest_path.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    manifest_bytes = external_manifest_path.read_bytes()

    sums = "".join(f"{r['sha256']}  {r['path']}\n" for r in records).encode("utf-8")
    metadata = {"BUNDLE_MANIFEST.json": manifest_bytes, "SHA256SUMS": sums}
    temp = OUTPUT.with_suffix(".zip.tmp")
    if OUTPUT.exists() or temp.exists():
        raise RuntimeError("Refusing to overwrite an existing zip/temp; choose/rename output explicitly")
    try:
        with zipfile.ZipFile(temp, "x", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
            for record in records:
                # Keep source permissions and timestamps: gate.sh and the
                # supporting scripts must be runnable in an extracted copy.
                if record["source"] is not None:
                    archive.write(record["source"], f"{BUNDLE_ROOT}/{record['path']}")
                else:
                    info = zipfile.ZipInfo(f"{BUNDLE_ROOT}/{record['path']}")
                    info.external_attr = 0o644 << 16
                    archive.writestr(info, record["data"])
            for name, data in metadata.items():
                archive.writestr(f"{BUNDLE_ROOT}/{name}", data)
        with zipfile.ZipFile(temp) as archive:
            bad = archive.testzip()
            if bad:
                raise RuntimeError(f"ZIP CRC failure at {bad}")
            names = set(archive.namelist())
            expected = {f"{BUNDLE_ROOT}/{r['path']}" for r in records} | {f"{BUNDLE_ROOT}/{n}" for n in metadata}
            if names != expected:
                raise RuntimeError(f"ZIP entry mismatch: missing={expected-names}; extra={names-expected}")
            for record in records:
                data = archive.read(f"{BUNDLE_ROOT}/{record['path']}")
                if len(data) != record["bytes"] or sha_bytes(data) != record["sha256"]:
                    raise RuntimeError(f"ZIP content mismatch: {record['path']}")
                if record["source"] is not None:
                    expected_mode = stat.S_IMODE(record["source"].stat().st_mode)
                    actual_mode = (archive.getinfo(f"{BUNDLE_ROOT}/{record['path']}").external_attr >> 16) & 0o777
                    if actual_mode != expected_mode:
                        raise RuntimeError(f"POSIX mode mismatch: {record['path']}")
            for name, data in metadata.items():
                if archive.read(f"{BUNDLE_ROOT}/{name}") != data:
                    raise RuntimeError(f"ZIP metadata mismatch: {name}")
            # An independent re-scan of every source root excludes unintended
            # changes or symlinks leaking unrelated files during packaging.
            for source in SOURCES:
                current_lean = sorted(p.relative_to(PROJECT / source).as_posix()
                                     for p in (PROJECT / source).rglob("*.lean"))
                packed_lean = sorted(PurePosixPath(r["path"]).relative_to(source).as_posix()
                                     for r in included_lean if r["path"].startswith(source.as_posix() + "/"))
                if current_lean != packed_lean:
                    raise RuntimeError(f"Lean source tree changed while packaging: {source}")
        temp.rename(OUTPUT)
    finally:
        temp.unlink(missing_ok=True)

    zip_hash = sha_file(OUTPUT)
    receipt = {
        "archive": "results/einstein-lean-bundle.zip",
        "sha256": zip_hash,
        "bytes": OUTPUT.stat().st_size,
        "includedLeanSources": len(included_lean),
        "includedFiles": len(records),
        "includedBytes": sum(r["bytes"] for r in records),
        "ignoredFiles": dict(sorted(skipped.items())),
        "checks": [
            "every source .lean file appears exactly once",
            "every payload read back equals its source bytes and SHA-256",
            "ZIP CRC test passed; no unlisted entries",
            "independent post-pack source-tree scan matched Lean-file inventory",
            "original POSIX permissions verified for every payload",
            "build-einstein-bundle.py completed without running third-party proof scripts",
        ],
        "scope": "This is a source/evidence archive, not a fresh certification of every historical draft. The preserved Palomar artifact-free integrated cold gate is described by the included README/REPORT/COORDINATOR_REVIEW. Excluded build caches and missing full-Mathlib/Lean installation must be supplied separately according to the original dependency pins.",
    }
    receipt_path = PROJECT / "results/einstein-lean-bundle-receipt.json"
    receipt_path.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    (PROJECT / "results/einstein-lean-bundle.sha256").write_text(f"{zip_hash}  einstein-lean-bundle.zip\n", encoding="utf-8")
    print(json.dumps({k: receipt[k] for k in ["archive", "sha256", "bytes", "includedLeanSources", "includedFiles", "includedBytes", "ignoredFiles"]}, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
