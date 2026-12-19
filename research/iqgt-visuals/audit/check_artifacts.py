#!/usr/bin/env python3
"""Structural, accessibility and hash checks for the IQGT visual atlas.

Run from the project root:
  python3 research/iqgt-visuals/audit/check_artifacts.py

Independent of figures/generate_atlas.py --verify. This validator does not run
Lean or the lattice work, and it does not certify mathematical prose fidelity.
"""
from __future__ import annotations
import argparse
import datetime as dt
import hashlib
from html.parser import HTMLParser
import json
from pathlib import Path, PurePosixPath
import re
import subprocess
import xml.etree.ElementTree as ET
from PIL import Image

VIS = Path(__file__).resolve().parent.parent
ROOT = VIS.parents[1]
SVG = "{http://www.w3.org/2000/svg}"
PANEL_NAMES = [
    "01-carriers", "02-residual", "03-momentum", "04-layers",
    "05-topology", "06-higher-information", "07-method", "08-open-work",
]

def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for b in iter(lambda: f.read(1 << 16), b""):
            h.update(b)
    return h.hexdigest()

def run_text(cmd: list[str]) -> dict[str, object]:
    try:
        p = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                           text=True, timeout=20, check=False)
        return {"exit": p.returncode, "stdout": p.stdout, "stderr": p.stderr}
    except (OSError, subprocess.TimeoutExpired) as e:
        return {"exit": None, "stdout": "", "stderr": str(e)}

class EntryParser(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.ids: list[str] = []
        self.refs: list[dict[str, str]] = []
        self.images: list[dict[str, str]] = []
        self.h1 = 0
        self.lang = ""
        self.has_viewport = False
        self.parts: list[str] = []
    def handle_starttag(self, tag: str, attrs_list: list[tuple[str, str | None]]) -> None:
        attrs = {k: v or "" for k, v in attrs_list}
        if "id" in attrs: self.ids.append(attrs["id"])
        if tag == "html": self.lang = attrs.get("lang", "")
        if tag == "meta" and attrs.get("name", "").lower() == "viewport": self.has_viewport = True
        if tag == "h1": self.h1 += 1
        if tag == "img": self.images.append(attrs)
        for attr in ("src", "href", "poster", "data"):
            if attr in attrs: self.refs.append({"tag": tag, "attr": attr, "value": attrs[attr]})
    def handle_data(self, data: str) -> None:
        self.parts.append(data)

class Audit:
    def __init__(self) -> None:
        self.facts: dict[str, object] = {}
        self.errors: list[str] = []
        self.warnings: list[str] = []
    def fail(self, msg: str) -> None: self.errors.append(msg)
    def warn(self, msg: str) -> None: self.warnings.append(msg)

    def svg(self, path: Path) -> None:
        rel = str(path.relative_to(VIS))
        raw = path.read_text(encoding="utf-8")
        try:
            root = ET.fromstring(raw)
        except ET.ParseError as e:
            self.fail(f"{rel}: invalid SVG XML: {e}")
            return
        titles = [e for e in list(root) if e.tag == SVG+"title"]
        descs = [e for e in list(root) if e.tag == SVG+"desc"]
        title = " ".join("".join(t.itertext()).strip() for t in titles)
        desc = " ".join(" ".join("".join(d.itertext()).split()) for d in descs)
        ids = [e.get("id", "") for e in root.iter() if e.get("id")]
        labelled = root.get("aria-labelledby", "").split()
        refs = []
        for e in root.iter():
            for k, v in e.attrib.items():
                if k.split("}")[-1] in {"href", "src"}:
                    refs.append(v)
        external = [v for v in refs if re.match(r"(?:https?:)?//", v)]
        viewbox = root.get("viewBox", "")
        text_nodes = [e for e in root.iter() if e.tag in {SVG+"text", SVG+"tspan"}]
        # Remove comments first: correct LaTeX source is retained in comments,
        # whereas a displayed '$' signals a broken/unparsed math string.
        no_comments = re.sub(r"<!--.*?-->", "", raw, flags=re.S)
        try:
            visible_root = ET.fromstring(no_comments)
            visible = "\n".join(t.strip() for t in visible_root.itertext() if t.strip())
        except ET.ParseError:
            visible = ""
        corrupt = []
        if "$" in visible: corrupt.append("literal dollar sign in visible SVG text")
        if re.search(r"(?<![A-Za-z])e0(?:\$|:|\s|$)", visible): corrupt.append("broken \\ne -> e0")
        if re.search(r"(?<![A-Za-z])abla(?:_|\{|\$|\s|$)", visible): corrupt.append("broken \\nabla -> abla")
        if re.search(r"(?<![A-Za-z])u_[k{]", visible): corrupt.append("broken \\nu_k -> u_k")
        rec = {
            "bytes": path.stat().st_size, "sha256": sha256(path),
            "width": root.get("width"), "height": root.get("height"), "viewBox": viewbox,
            "role": root.get("role"), "title": title, "description_length": len(desc),
            "text_element_count": len(text_nodes), "references": refs,
        }
        self.facts.setdefault("svg", {})[rel] = rec
        if root.tag != SVG+"svg": self.fail(f"{rel}: root is not svg")
        if root.get("role") != "img": self.fail(f"{rel}: missing role=img")
        if len(titles) != 1 or not title: self.fail(f"{rel}: expected one nonempty root title")
        if len(descs) != 1 or len(desc) < 40: self.fail(f"{rel}: expected one substantive root description")
        if len(labelled) != 2 or any(x not in ids for x in labelled): self.fail(f"{rel}: broken aria-labelledby")
        if len(ids) != len(set(ids)): self.fail(f"{rel}: duplicate XML IDs")
        if external: self.fail(f"{rel}: external SVG references {external}")
        if not viewbox: self.fail(f"{rel}: missing viewBox")
        if not text_nodes: self.fail(f"{rel}: no selectable SVG text")
        if any(e.tag in {SVG+"script", SVG+"foreignObject"} for e in root.iter()): self.fail(f"{rel}: script/foreignObject dependency not allowed")
        if any(k.lower().startswith("on") for e in root.iter() for k in e.attrib): self.fail(f"{rel}: event-handler attribute present")
        for item in corrupt: self.fail(f"{rel}: {item}")

    def png(self, path: Path) -> None:
        rel = str(path.relative_to(VIS))
        try:
            with Image.open(path) as im:
                im.verify()
            with Image.open(path) as im:
                rec = {"bytes": path.stat().st_size, "sha256": sha256(path),
                       "dimensions_px": list(im.size), "mode": im.mode,
                       "title": im.text.get("Title", ""), "description_length": len(im.text.get("Description", ""))}
                if rel.startswith("figures/"):
                    expected = (1920, 1200) if path.stem == "overview" else (1200, 760)
                    if im.size != expected: self.fail(f"{rel}: dimensions {im.size}, expected {expected}")
                    if not im.text.get("Description"): self.fail(f"{rel}: missing PNG text alternative metadata")
        except Exception as e:
            self.fail(f"{rel}: invalid PNG: {e}")
            return
        self.facts.setdefault("png", {})[rel] = rec
        if rec["bytes"] >= 256*1024: self.fail(f"{rel}: preview is {rec['bytes']} bytes (limit is <262144)")

    def pdf(self, path: Path) -> None:
        rel = str(path.relative_to(VIS))
        info = run_text(["pdfinfo", str(path)])
        fonts = run_text(["pdffonts", str(path)])
        text = run_text(["pdftotext", str(path), "-"])
        rec: dict[str, object] = {"bytes": path.stat().st_size, "sha256": sha256(path),
                                  "pdfinfo_exit": info["exit"], "pdffonts_exit": fonts["exit"],
                                  "pdftotext_exit": text["exit"]}
        if info["exit"] == 0:
            for line in str(info["stdout"]).splitlines():
                if line.startswith(("Pages:", "Page size:", "Tagged:")):
                    key, value = line.split(":", 1)
                    rec[key] = value.strip()
        embedded = None
        if fonts["exit"] == 0:
            lines = str(fonts["stdout"]).splitlines()[2:]
            rows = [line for line in lines if line.strip()]
            embedded = all(re.search(r"\syes\s+(?:yes|no)\s+(?:yes|no)\s+", line) for line in rows) if rows else None
            rec["font_rows"] = len(rows)
            rec["all_fonts_embedded"] = embedded
        visible = str(text["stdout"])
        rec["extracted_text_characters"] = len(visible)
        self.facts.setdefault("pdf", {})[rel] = rec
        if info["exit"] != 0: self.fail(f"{rel}: pdfinfo failed: {info['stderr']}")
        if text["exit"] != 0 or len(visible.strip()) < 100: self.fail(f"{rel}: PDF text extraction failed or nearly empty")
        if embedded is False: self.warn(f"{rel}: not every PDF font is reported embedded")
        if path.parent.name == "design" and path.stem == "overview" or path.parent.name == "figures" and path.stem == "overview":
            if rec.get("Pages") != "1": self.fail(f"{rel}: overview PDF is not one page")
        if path.parent.name == "figures" and path.stem == "atlas" and rec.get("Pages") != "9":
            self.fail(f"{rel}: expected 9-page reading copy (overview + eight panels)")
        if path.parent.name == "figures" and path.stem == "atlas" and rec.get("Pages") == "9":
            boxes = run_text(["pdfinfo", "-f", "1", "-l", "9", "-box", str(path)])
            sizes = re.findall(r"^Page\s+(\d+)\s+size:\s+(.+)$", str(boxes["stdout"]), re.M)
            rec["page_sizes"] = {n: size.strip() for n,size in sizes}
            if boxes["exit"] != 0 or len(sizes) != 9:
                self.fail(f"{rel}: could not validate all nine page boxes")
            else:
                for n,size in sizes:
                    expected = "1152 x 720 pts" if n == "1" else "864 x 547.2 pts"
                    if size.strip() != expected: self.fail(f"{rel}: page {n} size {size.strip()}, expected {expected}")
        if re.search(r"(?<![A-Za-z])e0(?:\$|:|\s|$)", visible) or re.search(r"(?<![A-Za-z])abla_", visible):
            self.fail(f"{rel}: extracted PDF text retains newline-replacement math corruption")

    def manifest(self) -> None:
        path = VIS/"figures/manifest.json"
        if not path.exists():
            self.fail("figures/manifest.json: missing")
            return
        try: data = json.loads(path.read_text(encoding="utf-8"))
        except Exception as e:
            self.fail(f"figures/manifest.json: invalid JSON: {e}")
            return
        artifacts = data.get("artifacts", {})
        self.facts["manifest_artifact_count"] = len(artifacts)
        for rel, rec in artifacts.items():
            pp = PurePosixPath(rel)
            if pp.is_absolute() or ".." in pp.parts:
                self.fail(f"manifest: unsafe artifact path {rel}")
                continue
            p = VIS/"figures"/Path(*pp.parts)
            if not p.is_file():
                self.fail(f"manifest: missing artifact {rel}")
                continue
            if sha256(p) != rec.get("sha256"): self.fail(f"manifest: hash mismatch {rel}")
            if p.stat().st_size != rec.get("bytes"): self.fail(f"manifest: byte mismatch {rel}")
            if p.suffix == ".png":
                with Image.open(p) as im:
                    if list(im.size) != rec.get("dimensions_px"): self.fail(f"manifest: dimension mismatch {rel}")
        listed = set(artifacts)
        actual = {str(p.relative_to(VIS/"figures")) for p in (VIS/"figures").rglob("*")
                  if p.is_file() and p.name != "manifest.json" and "__pycache__" not in p.parts
                  and p.suffix in {".svg", ".png", ".pdf", ".json", ".md", ".py"}}
        for rel in sorted(actual-listed): self.warn(f"manifest: final file not listed: figures/{rel}")
        for rel in sorted(listed-actual): self.fail(f"manifest: listed path not a current artifact: {rel}")
        for rel, rec in data.get("source_hashes", {}).items():
            pp = PurePosixPath(rel)
            if pp.is_absolute() or ".." in pp.parts:
                self.fail(f"manifest: unsafe source path {rel}")
                continue
            p = ROOT/Path(*pp.parts)
            if not p.is_file(): self.fail(f"manifest: source missing {rel}")
            elif sha256(p) != rec.get("sha256"): self.fail(f"manifest: source changed {rel}")
        gen = data.get("generator", {})
        p = ROOT/gen.get("path", "")
        if p.is_file() and sha256(p) != gen.get("sha256"): self.fail("manifest: generator hash mismatch")
        self.facts["manifest_generated_utc"] = data.get("generated_utc")
        self.facts["manifest_source_count"] = len(data.get("source_hashes", {}))

    def atlas_manifest(self) -> None:
        path = VIS/"manifest.json"
        if not path.exists():
            self.fail("manifest.json: missing atlas-wide manifest")
            return
        try: data = json.loads(path.read_text(encoding="utf-8"))
        except Exception as e:
            self.fail(f"manifest.json: invalid JSON: {e}")
            return
        artifacts = data.get("artifacts", {})
        self.facts["atlas_manifest_artifact_count"] = len(artifacts)
        for rel, rec in artifacts.items():
            pp = PurePosixPath(rel)
            if pp.is_absolute() or ".." in pp.parts:
                self.fail(f"atlas manifest: unsafe artifact path {rel}")
                continue
            p = VIS/Path(*pp.parts)
            if not p.is_file():
                self.fail(f"atlas manifest: missing artifact {rel}")
                continue
            if sha256(p) != rec.get("sha256"): self.fail(f"atlas manifest: hash mismatch {rel}")
            if p.stat().st_size != rec.get("bytes"): self.fail(f"atlas manifest: byte mismatch {rel}")
            if p.suffix == ".png":
                with Image.open(p) as im:
                    if list(im.size) != rec.get("dimensions_px"): self.fail(f"atlas manifest: dimension mismatch {rel}")
                    if p.stat().st_size >= 256*1024 or rec.get("under_256_KiB") is not True:
                        self.fail(f"atlas manifest: preview-size record invalid {rel}")
        actual = {p.relative_to(VIS).as_posix() for p in VIS.rglob("*")
                  if p.is_file() and p != path and "__pycache__" not in p.parts and p.suffix != ".pyc"}
        for rel in sorted(actual-set(artifacts)): self.warn(f"atlas manifest: final file not listed: {rel}")
        for rel in sorted(set(artifacts)-actual): self.fail(f"atlas manifest: listed path not current: {rel}")
        for rel, rec in data.get("source_hashes", {}).items():
            pp = PurePosixPath(rel)
            if pp.is_absolute() or ".." in pp.parts:
                self.fail(f"atlas manifest: unsafe source path {rel}")
                continue
            p = ROOT/Path(*pp.parts)
            if not p.is_file(): self.fail(f"atlas manifest: source missing {rel}")
            elif sha256(p) != rec.get("sha256"): self.fail(f"atlas manifest: source changed {rel}")
        self.facts["atlas_manifest_source_count"] = len(data.get("source_hashes", {}))

    def html(self) -> None:
        path = VIS/"index.html"
        if not path.exists():
            self.fail("index.html: missing")
            return
        parser = EntryParser()
        raw = path.read_text(encoding="utf-8")
        try: parser.feed(raw)
        except Exception as e: self.fail(f"index.html: parser error: {e}")
        text = " ".join(" ".join(parser.parts).split())
        self.facts["html"] = {"bytes": path.stat().st_size, "sha256": sha256(path), "h1": parser.h1,
                              "language": parser.lang, "image_count": len(parser.images), "link_count": len(parser.refs),
                              "text_characters": len(text)}
        if not parser.lang: self.fail("index.html: missing lang")
        if parser.h1 != 1: self.fail(f"index.html: expected one h1, got {parser.h1}")
        if not parser.has_viewport: self.fail("index.html: missing responsive viewport")
        if len(parser.ids) != len(set(parser.ids)): self.fail("index.html: duplicate HTML IDs")
        for img in parser.images:
            if len(img.get("alt", "").strip()) < 30: self.fail(f"index.html: image lacks substantive alt: {img.get('src')}")
        for ref in parser.refs:
            value = ref["value"].strip()
            if not value: continue
            if value.startswith("#"):
                if value[1:] not in parser.ids: self.fail(f"index.html: broken fragment {value}")
                continue
            if re.match(r"(?:https?:)?//", value):
                if ref["tag"] in {"img", "script", "link", "object", "embed", "iframe"}:
                    self.fail(f"index.html: network-dependent asset {value}")
                continue
            if re.match(r"(?:mailto|data|javascript):", value):
                if value.startswith("javascript:"): self.fail("index.html: javascript URL")
                continue
            target = (path.parent/value.split("#",1)[0].split("?",1)[0]).resolve()
            try: target.relative_to(ROOT.resolve())
            except ValueError:
                self.fail(f"index.html: link escapes project: {value}")
                continue
            if not target.exists(): self.fail(f"index.html: broken local link {value}")
        for word in ("PROVED", "REUSED", "COUNTEREXAMPLE", "OPEN", "PENDING"):
            if word not in text.upper(): self.fail(f"index.html: status vocabulary missing {word}")
        for name in PANEL_NAMES:
            if f"panel-{name}" not in raw: self.fail(f"index.html: no reference to panel-{name}")
        if re.search(r"<script\b[^>]*(?:src=|https?://)", raw, flags=re.I):
            self.fail("index.html: external/script dependency")

    def run(self) -> None:
        required = [VIS/"index.html", VIS/"manifest.json", VIS/"figures/manifest.json"] + [
            VIS/f"figures/panel-{name}.{ext}" for name in PANEL_NAMES for ext in ("svg", "png")
        ] + [VIS/f"figures/overview.{ext}" for ext in ("svg", "png", "pdf")]
        for p in required:
            if not p.exists(): self.fail(f"required artifact missing: {p.relative_to(VIS)}")
        for p in sorted(VIS.rglob("*.svg")):
            if "audit" not in p.relative_to(VIS).parts: self.svg(p)
        for p in sorted(VIS.rglob("*.png")):
            if "audit" not in p.relative_to(VIS).parts: self.png(p)
        for p in sorted(VIS.rglob("*.pdf")):
            if "audit" not in p.relative_to(VIS).parts: self.pdf(p)
        self.manifest()
        self.atlas_manifest()
        self.html()

def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--output", type=Path, default=Path(__file__).with_name("artifact-checks.json"))
    ap.add_argument("--allow-incomplete", action="store_true", help="return zero despite findings during development")
    args = ap.parse_args()
    audit = Audit(); audit.run()
    result = {
        "generated_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        "script": str(Path(__file__).resolve().relative_to(ROOT)),
        "script_sha256": sha256(Path(__file__).resolve()),
        "status": "PASS" if not audit.errors else "FAIL",
        "errors": audit.errors, "warnings": audit.warnings,
        "scope": "Structural/accessibility/hash/displayed-text checks; mathematical prose status still requires human/source review.",
        "facts": audit.facts,
    }
    args.output.write_text(json.dumps(result, indent=2, ensure_ascii=False)+"\n", encoding="utf-8")
    print(json.dumps({"status": result["status"], "errors": len(audit.errors), "warnings": len(audit.warnings),
                      "svg": len(audit.facts.get("svg", {})), "png": len(audit.facts.get("png", {})),
                      "pdf": len(audit.facts.get("pdf", {}))}, indent=2))
    for msg in audit.errors: print("ERROR:", msg)
    for msg in audit.warnings: print("WARN:", msg)
    return 0 if args.allow_incomplete or not audit.errors else 1

if __name__ == "__main__": raise SystemExit(main())
