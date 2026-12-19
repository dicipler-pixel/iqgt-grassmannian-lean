#!/usr/bin/env python3
"""Offline structural, accessibility-metadata, link and size checks for the atlas.

This validates composition, not theorem truth. Run after generate_atlas.py and
build_index.py. It never runs Lean or edits mathematical source files.
"""
from __future__ import annotations

import hashlib
import json
import re
import struct
import subprocess
import sys
import xml.etree.ElementTree as ET
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote

ATLAS = Path(__file__).resolve().parents[1]
ROOT = ATLAS.parent.parent
LIMIT = 256 * 1024
EXPECTED = [
    "panel-01-carriers", "panel-02-residual", "panel-03-momentum",
    "panel-04-layers", "panel-05-topology", "panel-06-higher-information",
    "panel-07-method", "panel-08-open-work",
]
SOURCES = {
    "research/iqgt-ladder/README.md": "ac5512d61c1c04a8a3600ededa9641e44dfc5af7fffd2303768f7bedca3b7d89",
    "research/iqgt-ladder/paper/iqgt-renewed.md": "4773d49923b17cbd1ee2dc41865d40b530ebda2e293c4aaa074f62fb01112862",
    "research/iqgt-ladder/paper/SOURCES.md": "93110f9363d358858e3b04732f4a0db45adc34f64f9b938e1abcb0d95e76deef",
    "research/iqgt-ladder/audit/FINAL_SYNTHESIS.md": "601461e4ce3e6b9b250d3addfbde93238e9ffda027e513704d5f13c905e2bcb8",
    "research/iqgt-ladder/audit/CLAIM_LEDGER.md": "a9df52fc220cdf80fc2818c4a58b53195f5a2be93f482b221ad16db0174d9df5",
    "research/iqgt-ladder/notes/FRAMING.md": "81e4fbe30c1251dce02c423328bf8d8d07afd15a7bd62339388d4d3913fe238d",
    "research/iqgt-ladder/layers/REPORT.md": "35b424559a2a7497d40c527940fee022d0293dd98f6b9762648c7f541f842b88",
}


DESCRIPTION_MARKERS = {
    "panel-01-carriers": ["Q=g-i Omega/2", "separate"],
    "panel-02-residual": ["Z0=rW-yV-xX", "V=0", "matrix"],
    "panel-03-momentum": ["H_c", "keeps Pi and Q fixed", "Omega_A=-4", "Omega_B=0"],
    "panel-04-layers": ["Q_total", "metric costs subtract"],
    "panel-05-topology": ["576/5329", "C_s=-s", "S^2"],
    "panel-06-higher-information": ["Hessian", "global"],
    "panel-07-method": ["methodological", "not identification"],
    "panel-08-open-work": ["PENDING", "smxt45yqa"],
}
OVERVIEW_TOPICS = ["Separate carriers", "Exact residual", "Spectral ladder", "Moving layers", "Topology / walls", "Higher information", "Historical method", "Open boundary"]


class PageParser(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.ids: list[str] = []
        self.links: list[str] = []
        self.images: list[dict[str, str]] = []
        self.descriptions: list[str] = []
        self.scripts = 0
        self.external: list[str] = []

    def handle_starttag(self, tag: str, attrs_list: list[tuple[str, str | None]]) -> None:
        attrs = {key: value or "" for key, value in attrs_list}
        if "id" in attrs:
            self.ids.append(attrs["id"])
        if tag == "a" and "href" in attrs:
            self.links.append(attrs["href"])
        if tag in {"img", "script", "iframe", "link", "source"}:
            url = attrs.get("src", attrs.get("href", ""))
            if re.match(r"(?:https?:)?//", url):
                self.external.append(url)
        if tag == "img":
            self.images.append(attrs)
            self.descriptions.extend(filter(None, attrs.get("aria-describedby", "").split()))
        if tag in {"script", "iframe", "object", "embed"}:
            self.scripts += 1


def digest(path: Path) -> str:
    return hashlib.file_digest(path.open("rb"), "sha256").hexdigest()


def png_size(path: Path) -> tuple[int, int]:
    with path.open("rb") as stream:
        head = stream.read(24)
    if len(head) != 24 or head[:8] != b"\x89PNG\r\n\x1a\n" or head[12:16] != b"IHDR":
        raise ValueError(f"not a valid PNG/IHDR header: {path}")
    width, height = struct.unpack(">II", head[16:24])
    if not width or not height:
        raise ValueError(f"zero PNG dimension: {path}")
    return width, height


def validate_svg(path: Path, errors: list[str], notes: list[str]) -> None:
    try:
        tree = ET.parse(path)
    except (ET.ParseError, OSError) as exc:
        errors.append(f"SVG parse {path.name}: {exc}")
        return
    root = tree.getroot()
    ns = "{http://www.w3.org/2000/svg}"
    if not root.get("viewBox"):
        errors.append(f"{path.name}: missing viewBox")
    if root.get("role") != "img":
        errors.append(f"{path.name}: root role must be 'img'")
    titles = root.findall(f"{ns}title")
    descs = root.findall(f"{ns}desc")
    if not titles or not "".join(titles[0].itertext()).strip():
        errors.append(f"{path.name}: missing non-empty root title")
    if path.parent.name == "figures" and len(titles) != 1:
        errors.append(f"{path.name}: canonical SVG must have exactly one root title, found {len(titles)}")
    if not descs or not "".join(descs[0].itertext()).strip():
        errors.append(f"{path.name}: missing non-empty root description")
    ids = [node.get("id") for node in root.iter() if node.get("id")]
    if len(ids) != len(set(ids)):
        errors.append(f"{path.name}: duplicate SVG ids")
    refs = root.get("aria-labelledby", "").split()
    missing = [ref for ref in refs if ref not in ids]
    if not refs or missing:
        errors.append(f"{path.name}: aria-labelledby missing or unresolved ({missing})")
    text = " ".join("".join(node.itertext()).strip() for node in root.iter(f"{ns}text"))
    if len(text) < 40:
        errors.append(f"{path.name}: insufficient selectable SVG text ({len(text)} characters)")
    if root.findall(f".//{ns}image"):
        notes.append(f"{path.name}: contains raster image element(s); inspect detail loss")
    all_visible_text = " ".join(" ".join(node.itertext()) for node in root.iter(f"{ns}text"))
    for bad in ("e0", "abla"):
        if re.search(rf"(?<![A-Za-z0-9]){bad}(?![A-Za-z0-9])", all_visible_text):
            errors.append(f"{path.name}: probable raw-mathtext newline corruption token '{bad}'")
    description = " ".join(descs[0].itertext()) if descs else ""
    for marker in DESCRIPTION_MARKERS.get(path.stem, []):
        if marker not in description:
            errors.append(f"{path.name}: description lacks required mathematical coverage: {marker}")
    if path.stem == "overview" and path.parent.name == "figures":
        for marker in OVERVIEW_TOPICS:
            if marker not in all_visible_text:
                errors.append(f"overview.svg: missing visible topic card {marker}")
        if "Curvatures cancel; internal metric costs remain." in all_visible_text:
            errors.append("overview.svg: overbroad layer wording; only INTERNAL curvatures cancel IN TOTAL, and metric costs subtract")
    for node in root.iter():
        href = node.get("href", node.get("{http://www.w3.org/1999/xlink}href", ""))
        if re.match(r"(?:https?:)?//", href):
            errors.append(f"{path.name}: external SVG reference {href}")


def main() -> int:
    errors: list[str] = []
    notes: list[str] = []
    index_path = ATLAS / "index.html"
    index = index_path.read_text(encoding="utf-8")
    parser = PageParser()
    parser.feed(index)
    if len(parser.ids) != len(set(parser.ids)):
        errors.append("index.html: duplicate HTML ids")
    idset = set(parser.ids)
    if parser.scripts:
        errors.append("index.html: script/iframe/object/embed elements violate the static composition contract")
    if parser.external:
        errors.append(f"index.html: network dependencies {parser.external}")
    if re.search(r"@import|url\(\s*['\"]?https?://", index):
        errors.append("index.html: external CSS dependency")
    for marker in ["p01-carriers", "p02-residual", "p03-momentum", "p04-layers", "p05-topology", "p06-information", "p07-method", "p08-boundary"]:
        if marker not in idset:
            errors.append(f"index.html: missing section id {marker}")
    for ref in parser.descriptions:
        if ref not in idset:
            errors.append(f"index.html: unresolved aria-describedby={ref}")

    for link in parser.links:
        if link.startswith(("mailto:", "javascript:")):
            errors.append(f"index.html: disallowed link {link}")
        if link.startswith(("http://", "https://", "//")):
            errors.append(f"index.html: non-offline link {link}")
            continue
        target_text, _, fragment = link.partition("#")
        if target_text:
            target = (ATLAS / unquote(target_text)).resolve()
            try:
                target.relative_to(ATLAS.parent)
            except ValueError:
                errors.append(f"index.html: link escapes research directory: {link}")
                continue
            if not target.exists():
                errors.append(f"index.html: broken file link {link}")
        elif fragment and fragment not in idset:
            errors.append(f"index.html: unresolved fragment #{fragment}")

    expected_names = ["overview"] + EXPECTED
    dimensions: dict[str, tuple[int, int]] = {}
    for name in expected_names:
        base = ATLAS / "figures" / name
        for ext in (".svg", ".png"):
            path = base.with_suffix(ext)
            if not path.is_file():
                errors.append(f"missing artifact figures/{name}{ext}")
                continue
            size = path.stat().st_size
            if ext == ".png":
                if size >= LIMIT:
                    errors.append(f"figures/{name}{ext}: {size} bytes >= {LIMIT}")
                try:
                    dimensions[name] = png_size(path)
                    notes.append(f"figures/{name}{ext}: {dimensions[name][0]}×{dimensions[name][1]}, {size} bytes, <256 KiB")
                except ValueError as exc:
                    errors.append(str(exc))
            else:
                validate_svg(path, errors, notes)
    for image in parser.images:
        src = image.get("src", "")
        name = Path(src).stem
        if name not in dimensions:
            continue
        declared = (int(image.get("width", "0")), int(image.get("height", "0")))
        if declared != dimensions[name]:
            errors.append(f"index.html: {src} declares {declared}, PNG is {dimensions[name]}")
        if not image.get("alt", "").strip():
            errors.append(f"index.html: empty alt on {src}")

    for relative, expected_hash in SOURCES.items():
        path = ROOT / relative
        if not path.is_file():
            errors.append(f"pinned source missing: {relative}")
        else:
            actual_hash = digest(path)
            if actual_hash != expected_hash:
                errors.append(f"source changed since composition pin: {relative}: {actual_hash} != {expected_hash}")

    if not (ATLAS / "figures" / "manifest.json").is_file():
        errors.append("missing figures/manifest.json")
    if not (ATLAS / "audit" / "REPORT.md").is_file():
        errors.append("missing audit/REPORT.md")
    if not (ATLAS / "report" / "text-alternative.txt").is_file():
        errors.append("missing text-only edition")
    else:
        text = (ATLAS / "report" / "text-alternative.txt").read_text(encoding="utf-8")
        for marker in ["p01-carriers", "p08-boundary", "576/5329", "PENDING MATHEMATICAL REVIEW", "ABSTRACT LEAN SUBSET ONLY"]:
            if marker not in text:
                errors.append(f"text-only edition lacks required marker: {marker}")
    try:
        ledger = json.loads((ATLAS / "report" / "caption-ledger.json").read_text(encoding="utf-8"))
        if len(ledger.get("panels", [])) != 8:
            errors.append("caption ledger must have eight panels")
        if ledger.get("manuscript_sha256") != SOURCES["research/iqgt-ladder/paper/iqgt-renewed.md"]:
            errors.append("caption ledger manuscript hash mismatch")
    except (OSError, json.JSONDecodeError) as exc:
        errors.append(f"caption ledger: {exc}")

    large_base = ATLAS / "design" / "overview"
    for ext in (".svg", ".png", ".pdf"):
        if not large_base.with_suffix(ext).is_file():
            errors.append(f"missing exposed large-text alternative design/overview{ext}")
    large_png = large_base.with_suffix(".png")
    if large_png.is_file():
        if large_png.stat().st_size >= LIMIT:
            errors.append("large-text overview.png exceeds preview budget")
        else:
            try:
                large_dimensions = png_size(large_png)
                notes.append(f"design/overview.png: {large_dimensions[0]}×{large_dimensions[1]}, {large_png.stat().st_size} bytes, <256 KiB")
            except ValueError as exc:
                errors.append(str(exc))
    if large_base.with_suffix(".svg").is_file():
        validate_svg(large_base.with_suffix(".svg"), errors, notes)
    large_pdf = large_base.with_suffix(".pdf")
    if large_pdf.is_file():
        try:
            run = subprocess.run(["pdfinfo", str(large_pdf)], text=True, capture_output=True, timeout=10, check=False)
            match = re.search(r"^Pages:\s+(\d+)", run.stdout, re.MULTILINE)
            if run.returncode or not match or int(match.group(1)) != 1:
                errors.append("design/overview.pdf must be readable and exactly one page")
            else:
                notes.append(f"design/overview.pdf: 1 page, {large_pdf.stat().st_size} bytes")
        except (OSError, subprocess.TimeoutExpired) as exc:
            notes.append(f"large-text PDF check unavailable: {exc}")

    aggregate_path = ATLAS / "manifest.json"
    if not aggregate_path.is_file():
        errors.append("missing atlas-wide manifest.json")
    else:
        try:
            aggregate = json.loads(aggregate_path.read_text(encoding="utf-8"))
            records = aggregate.get("artifacts", {})
            expected_files = {
                path.relative_to(ATLAS).as_posix(): path
                for path in ATLAS.rglob("*")
                if path.is_file() and path != aggregate_path and "__pycache__" not in path.parts and path.suffix != ".pyc"
            }
            for relative, path in expected_files.items():
                if relative not in records:
                    errors.append(f"atlas manifest omitted {relative}")
                    continue
                rec = records[relative]
                if rec.get("bytes") != path.stat().st_size or rec.get("sha256") != digest(path):
                    errors.append(f"atlas manifest stale for {relative}")
            for relative in records.keys() - expected_files.keys():
                errors.append(f"atlas manifest references absent file {relative}")
            for required in ("index.html", "report/caption-ledger.json", "report/text-alternative.txt", "audit/REPORT.md", "figures/manifest.json"):
                if required not in records:
                    errors.append(f"atlas manifest lacks required entry {required}")
        except (OSError, json.JSONDecodeError) as exc:
            errors.append(f"atlas manifest: {exc}")

    pdf = ATLAS / "figures" / "overview.pdf"
    if not pdf.is_file():
        errors.append("missing figures/overview.pdf")
    else:
        try:
            run = subprocess.run(["pdfinfo", str(pdf)], text=True, capture_output=True, timeout=10, check=False)
            match = re.search(r"^Pages:\s+(\d+)", run.stdout, re.MULTILINE)
            if run.returncode or not match:
                errors.append(f"pdfinfo overview.pdf failed: {run.stderr.strip()}")
            elif int(match.group(1)) != 1:
                errors.append(f"overview.pdf must have exactly one page, found {match.group(1)}")
            else:
                notes.append(f"figures/overview.pdf: 1 page, {pdf.stat().st_size} bytes")
        except (OSError, subprocess.TimeoutExpired) as exc:
            notes.append(f"PDF check unavailable: {exc}")

    reading_pdf = ATLAS / "figures" / "atlas.pdf"
    if not reading_pdf.is_file():
        errors.append("missing figures/atlas.pdf reading copy")
    else:
        try:
            run = subprocess.run(["pdfinfo", str(reading_pdf)], text=True, capture_output=True, timeout=10, check=False)
            match = re.search(r"^Pages:\s+(\d+)", run.stdout, re.MULTILINE)
            if run.returncode or not match:
                errors.append(f"pdfinfo atlas.pdf failed: {run.stderr.strip()}")
            elif int(match.group(1)) != 9:
                errors.append(f"atlas.pdf must have overview + 8 panels = 9 pages, found {match.group(1)}")
            else:
                notes.append(f"figures/atlas.pdf: 9 pages, {reading_pdf.stat().st_size} bytes")
        except (OSError, subprocess.TimeoutExpired) as exc:
            notes.append(f"reading-copy PDF check unavailable: {exc}")

    print(f"Atlas root: {ATLAS}")
    for note in notes:
        print("NOTE:", note)
    if errors:
        for error in errors:
            print("ERROR:", error)
        print(f"FAIL: {len(errors)} composition error(s); {len(notes)} note(s)")
        return 1
    print(f"PASS: eight panels, one-page overview, offline links, SVG accessibility metadata, source pins and PNG <256 KiB budget ({len(notes)} notes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
