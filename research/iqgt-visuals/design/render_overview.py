#!/usr/bin/env python3
"""Render and validate the design overview; requires existing rsvg-convert/Pillow."""
from __future__ import annotations

import calendar
import datetime as dt
import hashlib
import json
import os
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

from PIL import Image

HERE = Path(__file__).resolve().parent
LIMIT = 256 * 1024
DESIGN_INPUTS = [
    "build_overview.py", "render_overview.py", "check_layout.py", "tokens.json", "panels.json",
    "source-hashes.json", "README.md",
]


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run(command: list[str], **kwargs) -> subprocess.CompletedProcess:
    return subprocess.run(command, check=True, text=True, capture_output=True, **kwargs)


receipt = json.loads((HERE / "source-hashes.json").read_text())
observed = dt.datetime.fromisoformat(receipt["observed_utc"].replace("Z", "+00:00"))
env = os.environ.copy()
env["SOURCE_DATE_EPOCH"] = str(calendar.timegm(observed.utctimetuple()))
run([sys.executable, str(HERE / "build_overview.py")], env=env)

raw_png = HERE / ".overview-rgb.png"
tmp_pdf = HERE / ".overview-build.pdf"
try:
    run(["rsvg-convert", "-w", "1800", "-h", "1500", str(HERE / "overview.svg"), "-o", str(raw_png)], env=env)
    run(["rsvg-convert", "-f", "pdf", str(HERE / "overview.svg"), "-o", str(tmp_pdf)], env=env)
    with Image.open(raw_png) as im:
        rgb = im.convert("RGB")
    colours_used = None
    for colours in (128, 96, 64, 32):
        quantized = rgb.quantize(colors=colours, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
        quantized.save(HERE / "overview.png", optimize=True, compress_level=9)
        if (HERE / "overview.png").stat().st_size <= LIMIT:
            colours_used = colours
            break
    if colours_used is None:
        raise SystemExit(f"PNG exceeds {LIMIT} bytes even at 32 palette colours")
    pdf_info = run(["pdfinfo", str(tmp_pdf)], env=env).stdout
    pages = int(re.search(r"^Pages:\s+(\d+)", pdf_info, re.M).group(1))
    page_size = re.search(r"^Page size:\s+(.+)$", pdf_info, re.M).group(1)
    if pages != 1:
        raise SystemExit(f"Expected one PDF page, got {pages}")
    os.replace(tmp_pdf, HERE / "overview.pdf")
finally:
    raw_png.unlink(missing_ok=True)
    tmp_pdf.unlink(missing_ok=True)

# Structural/access and conservative font-metric checks on the actual final SVG.
svg_path = HERE / "overview.svg"
layout = json.loads(run([sys.executable, str(HERE / "check_layout.py"), str(svg_path)], env=env).stdout)
tree = ET.parse(svg_path)
root = tree.getroot()
ns = {"s": "http://www.w3.org/2000/svg"}
panels = [e for e in root.findall("s:g", ns) if e.attrib.get("role") == "group"]
if len(panels) != 8:
    raise SystemExit(f"Expected eight accessible panel groups, got {len(panels)}")
for panel in panels:
    if panel.find("s:title", ns) is None or panel.find("s:desc", ns) is None:
        raise SystemExit(f"Missing title/description in {panel.attrib.get('id')}")
svg_text = "\n".join(e.text or "" for e in root.iter() if e.tag.endswith("text"))
required = [
    "Q = g − iΩ/2", "Hc=c(qσx+σz)/2", "fixed amplitudes", "576/5329",
    "Cs=−s≠0", "ABSTRACT LEAN SUBSET ONLY", "PENDING MATHEMATICAL REVIEW",
    "smxt45yqa", "V=0, W≠0", "Ωxy^A=−4", "Ωxy^B=0",
]
for token in required:
    if token not in svg_text:
        raise SystemExit(f"Required mathematical/status label missing: {token}")
for forbidden in ("Hc=c(qσx+qσz)/2", "LATTICE — PROVED", "Einstein anticipated"):
    if forbidden in svg_text:
        raise SystemExit(f"Forbidden claim/uncorrected typo present: {forbidden}")

with Image.open(HERE / "overview.png") as im:
    png_dimensions = list(im.size)
    png_mode = im.mode
if (HERE / "overview.png").stat().st_size > LIMIT:
    raise SystemExit("Final PNG preview exceeds limit")

artifacts = {
    "overview.svg": {
        "sha256": sha256(svg_path), "bytes": svg_path.stat().st_size,
        "dimensions": [2400, 2000], "units": "SVG user units / viewBox pixels",
        "accessible_titles": len(root.findall(".//s:title", ns)),
        "accessible_descriptions": len(root.findall(".//s:desc", ns)),
        "panel_groups": len(panels),
    },
    "overview.png": {
        "sha256": sha256(HERE / "overview.png"), "bytes": (HERE / "overview.png").stat().st_size,
        "dimensions": png_dimensions, "units": "pixels", "mode": png_mode,
        "palette_colours_requested": colours_used, "under_256_KiB": True,
    },
    "overview.pdf": {
        "sha256": sha256(HERE / "overview.pdf"), "bytes": (HERE / "overview.pdf").stat().st_size,
        "pages": pages, "page_size": page_size, "tagged": False,
    },
}
manifest = {
    "schema": "iqgt-design-overview-manifest-1",
    "rendered_utc": dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat().replace("+00:00", "Z"),
    "source_snapshot_utc": receipt["observed_utc"],
    "source_date_epoch": env["SOURCE_DATE_EPOCH"],
    "command": "python3 research/iqgt-visuals/design/render_overview.py",
    "requirements": "existing Python 3 + Pillow, rsvg-convert, pdfinfo; no network or installation",
    "source_hashes": receipt["sources"],
    "design_input_hashes": {name: sha256(HERE / name) for name in DESIGN_INPUTS},
    "artifacts": artifacts,
    "checks": {
        "source_hashes_verified": len(receipt["sources"]),
        "accessible_panel_groups": len(panels),
        "required_math_status_tokens": len(required),
        "forbidden_tokens_absent": 3,
        "one_pdf_page": True,
        "png_below_256_KiB": True,
        "font_metric_text_elements": layout["text_elements_in_panels"],
        "font_metric_outside": len(layout["outside"]),
        "font_metric_overlaps": len(layout["overlaps"]),
    },
    "access_limit": "Cairo PDF is untagged. Use the accessible SVG or HTML text alternatives; PNG alone does not expose equations to assistive technology.",
}
(HERE / "manifest.json").write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n")
print(json.dumps({"artifacts": artifacts, "checks": manifest["checks"]}, indent=2, ensure_ascii=False))
