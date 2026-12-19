#!/usr/bin/env python3
"""Read-only checks of retained E4/E5 source bytes and raw electronic glyphs."""
from __future__ import annotations

import hashlib
import os
import re
import subprocess
from pathlib import Path


def find_repo() -> Path:
    marker = Path(".ultramath/smxs5s3ep/m4/sources")
    override = os.environ.get("PALOMAR_EINSTEIN_REPO")
    candidates = [Path(override)] if override else []
    candidates += [Path.cwd(), *Path(__file__).resolve().parents]
    for candidate in candidates:
        if (candidate / marker).is_dir():
            return candidate.resolve()
    raise SystemExit("retained source tree not found; set PALOMAR_EINSTEIN_REPO")


ROOT = find_repo()
E4 = ROOT / ".ultramath/smxs5s3ep/m4"
E5 = ROOT / ".ultramath/smxs5s3ep/m5"


def check_hash(path: Path, expected: str) -> None:
    actual = hashlib.sha256(path.read_bytes()).hexdigest()
    assert actual == expected, f"hash mismatch: {path}: {actual} != {expected}"
    print(f"HASH PASS {path.relative_to(ROOT)} {actual}")


# Original journal scans and the separate 1921 Henry Holt facsimile.
for name, digest in {
    "einstein-1915-spaw-831-erklaerung-perihelbewegung-merkur.pdf":
        "63195c91fb4ef949b9684c88f8110b006447cb163dc6028b290046a67b77bd0e",
    "einstein-1915-spaw-844-feldgleichungen-bbaw.pdf":
        "6869b93aa40d096c20db9e6aea3c16865b8df3c0ddb0b74fdf77965dcc2a78b9",
    "einstein-1916-annalen-769-822.pdf":
        "a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d",
}.items():
    check_hash(E4 / "sources" / name, digest)
check_hash(E5 / "sources/ia-cu31924011804774.pdf",
           "39e74de07afc3eb9d98605957e0fa486896d9fe0851b18a12ddbf5580910538a")

# The literal SVG titles and use-elements are data; this is not OCR.
svgs = {
    "display-eqn-a4": "42785323fd2aa6d274b63df4af048f6114c26b43498b1b9a876cd69137b9387b",
    "display-f137": "612659bf501f22fafac2fee4838a4b75d980cf06880789224f42fc1b2a7db8a3",
    "display-f315": "860ff76daed3206c3261495d39ac14cbcd0fa796d61cedc83ac71c2234d263cb",
    "display-f428": "7ec641d425262ed6116fada4215d4e68f4e23d799f691e19fc5ca6cf2d098251",
    "display-f518": "0f71e166598267651bd55e5dbbda0372bccc11e4515629ebd24c3eb6bf1c9c9c",
    "display-f546": "00a64665adcce2d2a0acc15b41d8f3a0ffba2184fd2b99a9de2f109eeb44831f",
}
for stem, digest in svgs.items():
    check_hash(E5 / f"sources/pg5001-{stem}.svg", digest)


def glyph_data(stem: str) -> tuple[str, list[str]]:
    raw = (E5 / f"sources/pg5001-{stem}.svg").read_text(encoding="utf-8")
    title = re.search(r"<title[^>]*>(.*?)</title>", raw, re.S).group(1)
    glyphs = re.findall(r'(?:xlink:href|href)="#([^"]+)"', raw)
    return title, glyphs


title, glyphs = glyph_data("display-eqn-a4")
assert "equals mu" in title and "E1-MJMATHI-3BC" in glyphs
print("GLYPH PASS PG5001 Appendix I (4) retains mu (MJMATHI-3BC)")
title, glyphs = glyph_data("display-f428")
assert title.startswith("a equals") and "E1-MJMATHI-61" in glyphs
assert "E1-MJMATHI-62" not in glyphs  # latin b
print("GLYPH PASS PG5001 coefficient defect is literal a, not b")
title, glyphs = glyph_data("display-f137")
assert title.startswith("t prime equals")
print("GLYPH PASS PG5001 unit-clock display puts t-prime on left")
title, glyphs = glyph_data("display-f315")
assert "d u d v equals g 22" in title
assert glyphs.count("E1-MJMAIN-3D") == 2 and glyphs.count("E1-MJMAIN-2B") == 1
print("GLYPH PASS PG5001 Gaussian display has second equals, not plus")
title, glyphs = glyph_data("display-f518")
assert "upper T squared e squared" in title and "E1-MJMATHI-63" not in glyphs
print("GLYPH PASS PG5001 perihelion denominator literally has e-squared, no c glyph")
title, glyphs = glyph_data("display-f546")
assert "E1-MJMATHI-3BD" not in glyphs and glyphs.count("E1-MJMATHI-76") == 3
print("GLYPH PASS PG5001 rate display uses v throughout, not Greek nu")

for filename, digest, required in [
    ("pg30155-catalog.html", "91cb7f01b1f19091a5c29a5ead423d97ece84b9e9ff2e517bb751c54dc2663c1", "Methuen &amp; Co Ltd, 1924"),
    ("pg5001-catalog.html", "0531e14ff4d1e009fc76cab2d204a869a3faaf942814119c37d03e24c4c8fad1", "Methuen &amp; Co Ltd, 1920"),
    ("pg30155-h.html", "18597624dcce41dd6e120492fba1c74da4b7e505764ad86d730b624bbfb25738", "this revised edition: 1924"),
]:
    path = E5 / "sources" / filename
    check_hash(path, digest)
    assert required in path.read_text(encoding="utf-8")
    print(f"EDITION PASS {filename}: {required}")

reading = (E5 / "audit/lawson30155-fulltext.txt").read_text(encoding="utf-8")
assert "[chap34.p12] ( x′ + ct′ ) = ( x + ct )" in reading
assert "[chap34.p13]" in reading and "λ and μ" in reading
print("TRANSCRIPTION PASS PG30155 Appendix-I (4) omits mu, next paragraph introduces it")
p27 = next(line for line in reading.splitlines() if line.startswith("[chap27.p01]"))
p22 = next(line for line in reading.splitlines() if line.startswith("[chap22.p07]"))
assert "according to Section XXI" in p27
assert "cannot claim any unlimited validity" in p22
print("CROSSREF PASS XXVII cites XXI; the nonconstancy statement is in XXII")

# A text layer is only a navigation check, never a scan-glyph certificate.
pdf = E4 / "sources/einstein-1916-annalen-769-822.pdf"
text = subprocess.run(["pdftotext", "-f", "16", "-l", "16", "-layout", str(pdf), "-"],
                      check=True, capture_output=True, text=True).stdout
assert "Symmetrische Tensoren hoheren" in text and "als vierten Ranges" in text
assert "antisymmetrisch" in text
print("NAVIGATION PASS 1916 PDF page 16 / printed p784 contains symmetric-rank wording")
print("EVIDENCE BOUNDARY scanned mathematics was not recertified from OCR; raw SVGs above are direct glyph checks")
print("AUDIT_RESULT=PASS")
