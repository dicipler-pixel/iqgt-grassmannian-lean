#!/usr/bin/env python3
"""Conservative font-metric bounds/overlap check for the known overview grid."""
from __future__ import annotations
import json
import sys
import xml.etree.ElementTree as ET
from pathlib import Path
from PIL import ImageFont

path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name("overview.svg")
root = ET.parse(path).getroot()
ns = {"s": "http://www.w3.org/2000/svg"}
panels = [(x, y, x + 1124, y + 397, i + 1) for i, (x, y) in enumerate(
    (x, y) for y in (212, 633, 1054, 1475) for x in (64, 1212))]
font_dir = Path("/usr/share/fonts/truetype/dejavu")


def get_font(element):
    size = round(float(element.attrib["font-size"]))
    family = element.attrib.get("font-family", "")
    bold = int(element.attrib.get("font-weight", "400")) >= 600
    if "Serif" in family:
        name = "DejaVuSerif-Bold.ttf" if bold else "DejaVuSerif.ttf"
    else:
        name = "DejaVuSans-Bold.ttf" if bold else "DejaVuSans.ttf"
    return ImageFont.truetype(str(font_dir / name), size)


records = []
outside = []
for element in root.findall(".//s:text", ns):
    value = element.text or ""
    x, y = float(element.attrib["x"]), float(element.attrib["y"])
    font = get_font(element)
    spacing = float(element.attrib.get("letter-spacing", "0"))
    width = font.getlength(value) + spacing * max(0, len(value) - 1)
    anchor = element.attrib.get("text-anchor", "start")
    x0 = x - width / 2 if anchor == "middle" else x - width if anchor == "end" else x
    asc, desc = font.getmetrics()
    bbox = (x0, y - asc, x0 + width, y + desc)
    containing = [p for p in panels if p[0] <= x <= p[2] and p[1] <= y <= p[3]]
    if not containing:
        continue
    left, top, right, bottom, pid = containing[0]
    records.append((pid, value, bbox))
    if bbox[0] < left + 5 or bbox[2] > right - 5 or bbox[1] < top + 2 or bbox[3] > bottom - 2:
        outside.append({"panel": pid, "text": value, "bbox": [round(v, 2) for v in bbox]})

overlaps = []
for i, (pid, value, a) in enumerate(records):
    for pid2, value2, b in records[i + 1:]:
        if pid2 != pid:
            continue
        overlap_x = min(a[2], b[2]) - max(a[0], b[0])
        overlap_y = min(a[3], b[3]) - max(a[1], b[1])
        if overlap_x > 2 and overlap_y > 2:
            overlaps.append({"panel": pid, "a": value, "b": value2,
                             "overlap": [round(overlap_x, 2), round(overlap_y, 2)]})

result = {
    "method": "DejaVu font-metric bounding boxes; known 1124x397 panel grid; overlaps below 2 SVG units ignored",
    "text_elements_in_panels": len(records),
    "outside": outside,
    "overlaps": overlaps,
    "pass": not outside and not overlaps,
    "limit": "Metric test is not a substitute for human visual review, source-fidelity audit or assistive-technology testing.",
}
print(json.dumps(result, ensure_ascii=False))
raise SystemExit(0 if result["pass"] else 1)
