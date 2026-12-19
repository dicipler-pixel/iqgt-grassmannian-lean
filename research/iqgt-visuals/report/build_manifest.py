#!/usr/bin/env python3
"""Write a deterministic, atlas-wide source/artifact manifest (stdlib + pdfinfo)."""
from __future__ import annotations

import hashlib
import json
import re
import struct
import subprocess
import xml.etree.ElementTree as ET
from pathlib import Path

ATLAS = Path(__file__).resolve().parents[1]
ROOT = ATLAS.parent.parent
SOURCES = (
    "research/iqgt-ladder/README.md",
    "research/iqgt-ladder/paper/iqgt-renewed.md",
    "research/iqgt-ladder/paper/SOURCES.md",
    "research/iqgt-ladder/audit/FINAL_SYNTHESIS.md",
    "research/iqgt-ladder/audit/CLAIM_LEDGER.md",
    "research/iqgt-ladder/notes/FRAMING.md",
    "research/iqgt-ladder/layers/REPORT.md",
)


def sha256(path: Path) -> str:
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def pdf_record(path: Path) -> dict:
    try:
        info_run = subprocess.run(["pdfinfo", str(path)], capture_output=True, text=True, timeout=10, check=False)
    except (OSError, subprocess.TimeoutExpired):
        return {"pages": None, "page_geometry_check": "pdfinfo unavailable"}
    if info_run.returncode:
        return {"pages": None, "page_geometry_check": "pdfinfo failed", "diagnostic": info_run.stderr.strip()}
    info = info_run.stdout
    pages_match = re.search(r"^Pages:\s+(\d+)", info, re.MULTILINE)
    if not pages_match:
        return {"pages": None, "page_geometry_check": "missing page count"}
    pages = int(pages_match.group(1))
    sizes: list[list[float]] = []
    try:
        detail = subprocess.run(["pdfinfo", "-f", "1", "-l", str(pages), str(path)], capture_output=True, text=True, timeout=10, check=False)
        if detail.returncode == 0:
            sizes = [[float(a), float(b)] for a, b in re.findall(
                r"^Page(?:\s+\d+)? size:\s+([\d.]+) x ([\d.]+) pts", detail.stdout, re.MULTILINE)]
    except (OSError, subprocess.TimeoutExpired):
        pass
    return {
        "pages": pages,
        "page_sizes_pt": sizes,
        "all_page_sizes_recorded": len(sizes) == pages,
        "tagged": bool(re.search(r"^Tagged:\s+yes", info, re.MULTILINE)),
        "tagged_reading_order_certified": False,
    }


def record(path: Path) -> dict:
    data = {"sha256": sha256(path), "bytes": path.stat().st_size}
    suffix = path.suffix.lower()
    if suffix == ".png":
        with path.open("rb") as stream:
            header = stream.read(29)
        if header[:8] != b"\x89PNG\r\n\x1a\n" or header[12:16] != b"IHDR":
            raise RuntimeError(f"invalid PNG: {path}")
        data["dimensions_px"] = list(struct.unpack(">II", header[16:24]))
        data["under_256_KiB"] = path.stat().st_size < 256 * 1024
    elif suffix == ".svg":
        root = ET.parse(path).getroot()
        data["viewBox"] = root.get("viewBox")
        data["svg_width"] = root.get("width")
        data["svg_height"] = root.get("height")
        data["role"] = root.get("role")
        data["accessible_name_description"] = bool(root.get("aria-labelledby"))
    elif suffix == ".pdf":
        data.update(pdf_record(path))
    return data


def main() -> None:
    source_hashes = {
        relative: {"sha256": sha256(ROOT / relative), "bytes": (ROOT / relative).stat().st_size}
        for relative in SOURCES
    }
    artifacts = {}
    for path in sorted(ATLAS.rglob("*")):
        if not path.is_file() or path == ATLAS / "manifest.json" or "__pycache__" in path.parts or path.suffix == ".pyc":
            continue
        relative = path.relative_to(ATLAS).as_posix()
        artifacts[relative] = record(path)
    manifest = {
        "schema": "iqgt-visual-atlas-manifest-1",
        "source_snapshot_utc": "2026-12-18T15:00:25+00:00",
        "scope": "Visual synthesis of the accepted IQGT renewal only. No new proof, priority/fidelity certificate, physical-validation or completed-lattice claim.",
        "rebuild_from_project_root": [
            "python3 research/iqgt-visuals/design/render_overview.py",
            "python3 research/iqgt-visuals/figures/generate_atlas.py",
            "python3 research/iqgt-visuals/report/build_index.py",
            "python3 research/iqgt-visuals/report/build_manifest.py",
            "python3 research/iqgt-visuals/report/validate.py",
        ],
        "source_hashes": source_hashes,
        "artifacts": artifacts,
        "preview_limit_bytes": 262144,
        "notes": [
            "Hashes cover the entry HTML, report/caption/text files, design exports, computational artifacts and independent audit; this manifest excludes itself and Python caches.",
            "PDF page geometry is read with pdfinfo; tagged PDF reading order is not certified. Use SVG or the text-only edition for accessible close reading.",
            "Exact scripts and composition checks do not replace the ordinary proofs or the restricted abstract Lean artifact in the accepted source reports.",
            "research/chern-lattice remains PENDING mathematical review and no candidate artifact is included.",
        ],
    }
    output = ATLAS / "manifest.json"
    output.write_text(json.dumps(manifest, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"Wrote {output}: {len(source_hashes)} sources, {len(artifacts)} artifacts")


if __name__ == "__main__":
    main()
