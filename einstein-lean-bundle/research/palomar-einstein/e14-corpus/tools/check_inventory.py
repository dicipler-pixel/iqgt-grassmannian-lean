#!/usr/bin/env python3
"""Non-mutating, offline E14 manifest/source/Lean consistency gate."""
from __future__ import annotations

import argparse
import csv
import hashlib
import html
import json
import re
import subprocess
import sys
from pathlib import Path, PurePosixPath

from render_lean import render


class CheckFailure(RuntimeError):
    pass


def require(condition: bool, message: str) -> None:
    if not condition:
        raise CheckFailure(message)


def load_tsv(path: Path, fields: list[str]) -> list[dict[str, str]]:
    require(path.is_file(), f"missing table: {path}")
    with path.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        require(reader.fieldnames == fields,
                f"{path.name}: header {reader.fieldnames!r} != {fields!r}")
        rows = list(reader)
    for number, row in enumerate(rows, 2):
        require(None not in row and all(value is not None for value in row.values()),
                f"{path.name}:{number}: malformed row")
    return rows


def split_paths(cell: str) -> list[str]:
    return [] if not cell else cell.split(";")


def safe_source(repo: Path, relative: str) -> Path:
    pure = PurePosixPath(relative)
    require(relative and not pure.is_absolute() and ".." not in pure.parts and "." not in pure.parts,
            f"unsafe repository-relative source path: {relative!r}")
    path = repo.joinpath(*pure.parts)
    resolved = path.resolve()
    require(resolved == repo or repo in resolved.parents,
            f"source escapes repository: {relative}")
    require(path.is_file(), f"source is not a file: {relative}")
    return path


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def normalized(raw: str) -> str:
    return re.sub(r"\s+", " ", raw).strip()


def text_of(root: Path, relative: str) -> str:
    return (root / relative).read_text(encoding="utf-8", errors="replace")


def strip_html(raw: str) -> str:
    return normalized(html.unescape(re.sub(r"<[^>]+>", " ", raw)))


def check_source_anchors(repo: Path) -> list[str]:
    """Read decisive local payloads; never fetch or infer from a URL alone."""
    messages: list[str] = []
    old14 = ".ultramath/smxs5s3ep/m14/"
    old5 = ".ultramath/smxs5s3ep/m5/"
    princeton = normalized(text_of(repo, old14 + "sources/cpae/princeton-writings-1891-1921.txt"))
    checks = [
        ("1918-waves", "“Über Gravitationswellen”", "Vol. 7, Doc. 1, 11–28"),
        ("1918-foundations", "“Prinzipielles zur allgemeinen Relativitätstheorie”", "Vol. 7, Doc. 4, 37–44"),
        ("1915-11-04", "Sitzungsberichte (1915): 778–786", "Vol. 6, Doc. 21, 214–224"),
    ]
    for key, title, identifier in checks:
        position = princeton.find(title)
        require(position >= 0, f"Princeton index lacks title anchor for {key}")
        require(identifier in princeton[position:position + 1000],
                f"Princeton index lacks {identifier} near {key}")
    messages.append("Princeton CPAE 6.21/7.1/7.4 anchors: PASS")

    inspire = json.loads(text_of(repo, old14 + "sources/secondary/inspire-42608.json"))
    metadata = inspire.get("metadata", {})
    publication = metadata.get("publication_info", [])
    require(metadata.get("number_of_pages") == 9 and publication,
            "INSPIRE does not record nine pages for 4 November 1915")
    require(publication[0].get("page_start") == "778" and
            publication[0].get("page_end") == "786",
            "INSPIRE page span differs from 778–786")

    november = repo / (old14 + "sources/primary/1915SPAW-778-786-zur-allgemeinen.pdf")
    info = subprocess.run(["pdfinfo", str(november)], check=True, capture_output=True,
                          text=True, timeout=20).stdout
    match = re.search(r"(?m)^Pages:\s+(\d+)\s*$", info)
    require(match is not None and int(match.group(1)) == 8,
            "retained 4-November ADS PDF is not eight pages")
    last = subprocess.run(["pdftotext", "-f", "8", "-l", "8", "-layout", str(november), "-"],
                          check=True, capture_output=True, text=True, timeout=20).stdout
    flat_last = normalized(last)
    require("785" in flat_last and "Einstein" in flat_last and "Zur allgemeinen" in flat_last,
            "eighth PDF page does not expose the expected printed-785 header")
    messages.append("4 Nov: metadata 778–786/9 pages; PDF 8 pages, terminal printed 785: PASS")

    lawson30155 = text_of(repo, old14 + "sources/primary/gutenberg-30155.txt")
    require("Original publication: Methuen & Co Ltd,, 1924" in lawson30155,
            "PG #30155 no longer exposes revised-1924 publication metadata")
    require("Written: 1916 (this revised edition: 1924)" in lawson30155,
            "PG #30155 revised-edition header missing")
    require("The fifth Appendix was added by Einstein" in lawson30155 and
            "cannot be added without the permission" in lawson30155,
            "PG #30155 Appendix-V omission note missing")
    messages.append("PG #30155 revised-1924 and omitted-Appendix-V anchors: PASS")

    pg5001_catalog = strip_html(text_of(repo, old5 + "sources/pg5001-catalog.html"))
    pg5001_html = text_of(repo, old5 + "sources/pg5001-h.html")
    flat5001 = normalized(pg5001_html)
    require("Original Publication Methuen & Co Ltd, 1920" in pg5001_catalog,
            "PG #5001 catalogue no longer identifies Methuen 1920")
    require("completely reviewed against the 1921 edition" in flat5001,
            "PG #5001 edited/1921-review provenance missing")
    identifiers = re.findall(r"\bid\s*=\s*[\"']([^\"']+)[\"']", pg5001_html)
    expected_ids = [f"ch{i}" for i in range(1, 33)] + [f"app{i}" for i in range(1, 5)]
    require([item for item in identifiers if item in set(expected_ids)] == expected_ids,
            "PG #5001 does not expose all 32 chapters plus Appendices I–IV in order")
    require("Since the publication of the first edition of this little book" in flat5001,
            "PG #5001 later Appendix-IV provenance anchor missing")
    messages.append("PG #5001 Methuen-1920 catalogue + edited 36-division HTML (not facsimile): PASS")

    schilpp = normalized(text_of(repo, ".ultramath/smxs5s3ep/m7/sources/" 
                               "schilpp-albert-einstein-philosopher-scientist-djvu.txt"))
    for spaced, plain in [("1 1 2", "112"), ("1 1 3", "113"),
                          ("1 1 9", "119"), ("1 2 0", "120")]:
        schilpp = schilpp.replace(spaced, plain)
    require(re.search(r"112\.\s+Prinzipielles\s+zur\s+allgemeinen\s+Relativitatstheorie", schilpp),
            "Schilpp 112 Prinzipielles anchor not found in retained OCR")
    require(re.search(r"113\.\s+Lassen\s+sich\s+Brechungsexponenten.*?Rontgenstrahlen\s+experimentell\s+ermitteln\?", schilpp),
            "Schilpp 113 distinct X-ray-refraction anchor not found")
    require(re.search(r"119\s*\.\s+Gr\s*a\s*vitations\s*wellen", schilpp),
            "Schilpp 119 Gravitationswellen anchor not found")
    require(re.search(r"120\.\s+Kritisches\s+zu\s+einer\s+von\s+Hrn\.\s+de\s+Sitter", schilpp),
            "Schilpp 120 distinct de-Sitter-critique anchor not found")
    messages.append("Schilpp OCR 112/113/119/120 bibliographic anchors: PASS (OCR not equation evidence)")
    return messages


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--lane-root", type=Path, default=Path.cwd())
    parser.add_argument("--repo-root", type=Path, required=True)
    parser.add_argument("--skip-source-hashes", action="store_true",
                        help="development only; never use this for a release receipt")
    args = parser.parse_args()
    lane = args.lane_root.resolve()
    repo = args.repo_root.resolve()
    require(repo.is_dir(), f"not a repository: {repo}")

    inventory_fields = ["key", "year", "title", "schilpp", "cpae", "cpae_pages",
                        "printed_anchor", "access", "evidence_files", "notes"]
    rows = load_tsv(lane / "INVENTORY.tsv", inventory_fields)
    expected_keys = ["1905-light", "1905-brownian", "1905-electrodynamics",
                     "1905-mass-energy", "1907-relativity-review", "1913-entwurf",
                     "1914-formal-foundations", "1915-11-04", "1915-11-11",
                     "1915-11-18", "1915-11-25", "1916-foundation-journal",
                     "1917-cosmology", "1918-waves", "1918-foundations",
                     "1920-lawson-target"]
    require([row["key"] for row in rows] == expected_keys,
            "core keys/order changed; this is a fixed bounded-16 ledger")
    by_key = {row["key"]: row for row in rows}
    counts = {status: sum(row["access"] == status for row in rows)
              for status in {row["access"] for row in rows}}
    require(counts == {"originalFacsimileComplete": 14,
                       "originalFacsimilePaginationConflict": 1,
                       "authorizedTranslationRevision": 1},
            f"14+1+1 access partition failed: {counts}")
    require(len({row["cpae"] for row in rows if row["cpae"]}) == 15 and
            sum(bool(row["cpae"]) for row in rows) == 15,
            "CPAE identifiers are not 15 unique present values")
    require(by_key["1920-lawson-target"]["cpae"] == "" and
            by_key["1920-lawson-target"]["access"] == "authorizedTranslationRevision",
            "Lawson row was silently promoted")
    november = [row for row in rows if row["year"] == "1915"]
    require(len(november) == 4 and len({row["schilpp"] for row in november}) == 3 and
            len({row["schilpp"] for row in rows}) == 15,
            "November 4-document/3-Schilpp or global 15-Schilpp arithmetic failed")
    require([row["key"] for row in rows if row["schilpp"] == "83"] ==
            ["1915-11-04", "1915-11-11"], "Schilpp-83 double-document map failed")
    require(by_key["1918-waves"]["schilpp"] == "119" and
            by_key["1918-waves"]["cpae"] == "7.1" and
            by_key["1918-waves"]["cpae_pages"] == "11–28" and
            by_key["1918-foundations"]["schilpp"] == "112" and
            by_key["1918-foundations"]["cpae"] == "7.4" and
            by_key["1918-foundations"]["cpae_pages"] == "37–44",
            "canonical 1918 Schilpp/CPAE map failed")
    require(by_key["1915-11-04"]["access"] == "originalFacsimilePaginationConflict" and
            "778–786" in by_key["1915-11-04"]["printed_anchor"],
            "4-November conflict was normalized away")

    source_fields = ["path", "role", "url", "sha256"]
    source_rows = load_tsv(lane / "SOURCES.tsv", source_fields)
    require(len({row["path"] for row in source_rows}) == len(source_rows),
            "duplicate source-manifest paths")
    sources = {row["path"]: row for row in source_rows}
    required_evidence: set[str] = set()
    for row in rows:
        required_evidence.update(split_paths(row["evidence_files"]))
    for filename in ["CROSS_INDEX.tsv", "GAPS.tsv"]:
        table = load_tsv(lane / filename,
                         ["system", "entry", "core_key", "title", "pages", "role", "evidence_files"]
                         if filename == "CROSS_INDEX.tsv" else
                         ["gap_id", "core_kind", "expected", "observed", "status",
                          "evidence_files", "limit"])
        for row in table:
            required_evidence.update(split_paths(row["evidence_files"]))
    require(required_evidence <= set(sources),
            f"evidence paths missing from SOURCES.tsv: {sorted(required_evidence - set(sources))}")
    for relative, row in sources.items():
        require(re.fullmatch(r"[0-9a-f]{64}", row["sha256"]) is not None,
                f"invalid SHA-256 for {relative}")
        path = safe_source(repo, relative)
        if not args.skip_source_hashes:
            actual = sha256(path)
            require(actual == row["sha256"],
                    f"source SHA-256 mismatch for {relative}: {actual} != {row['sha256']}")
    hashed = 0 if args.skip_source_hashes else len(sources)

    cross_rows = load_tsv(lane / "CROSS_INDEX.tsv",
                          ["system", "entry", "core_key", "title", "pages", "role", "evidence_files"])
    require(len({(row["system"], row["entry"]) for row in cross_rows}) == 6 and len(cross_rows) == 6,
            "canonical cross-index must have exactly six unique entries")
    external = {("Schilpp", "113"): "Lassen sich Brechungsexponenten",
                ("Schilpp", "120"): "Kritisches zu einer von Hrn. de Sitter"}
    for row in cross_rows:
        pair = (row["system"], row["entry"])
        if row["role"] == "canonical-core-map":
            require(row["core_key"] in by_key, f"cross-index unknown core key: {row['core_key']}")
            source = by_key[row["core_key"]]
            if row["system"] == "Schilpp":
                require(source["schilpp"] == row["entry"], f"Schilpp mismatch: {pair}")
            else:
                require(pair[0] == "CPAE" and source["cpae"] == row["entry"] and
                        source["cpae_pages"] == row["pages"], f"CPAE mismatch: {pair}")
        else:
            require(row["role"] == "different-article-negative-control" and not row["core_key"] and
                    pair in external and external[pair] in row["title"],
                    f"invalid negative cross-index control: {pair}")
    require({(row["system"], row["entry"], row["core_key"])
             for row in cross_rows if row["role"] == "canonical-core-map"} ==
            {("Schilpp", "112", "1918-foundations"), ("Schilpp", "119", "1918-waves"),
             ("CPAE", "7.1", "1918-waves"), ("CPAE", "7.4", "1918-foundations")},
            "canonical core maps differ from 112/119 and 7.1/7.4")

    gap_rows = load_tsv(lane / "GAPS.tsv",
                        ["gap_id", "core_kind", "expected", "observed", "status",
                         "evidence_files", "limit"])
    gaps = {row["gap_id"]: row for row in gap_rows}
    require(len(gaps) == len(gap_rows) == 5, "gap register must contain its five explicit bounds")
    require(gaps["1915-11-04-terminal-page"]["status"] == "open-missing-printed-p786" and
            "778–786" in gaps["1915-11-04-terminal-page"]["expected"] and
            "785" in gaps["1915-11-04-terminal-page"]["observed"],
            "4-November terminal-page gap changed")
    require(gaps["lawson-methuen-1920-facsimile-equivalence"]["status"] ==
            "open-first-1920-print-equivalence" and
            "PG #5001" in gaps["lawson-methuen-1920-facsimile-equivalence"]["observed"] and
            "1921" in gaps["lawson-methuen-1920-facsimile-equivalence"]["observed"],
            "first-1920 Lawson electronic access/facsimile gap was conflated")
    require(gaps["lawson-pg30155-appendix-V"]["status"] == "open-omitted-appendix-V" and
            gaps["1913-entwurf-journal-witness"]["status"] == "open-separate-journal-collation" and
            gaps["whole-corpus-mathematical-coverage"]["status"] == "out-of-scope",
            "Lawson/entwurf/whole-corpus bounds changed")

    lean_path = lane / "PalomarEinstein/E14/CorpusInventory.lean"
    lean = lean_path.read_text(encoding="utf-8")
    expected_lean = render(rows)
    for forbidden in ["sorry", "sorryAx", "native_decide", "admit"]:
        require(re.search(rf"\b{forbidden}\b", lean) is None,
                f"forbidden Lean construct present: {forbidden}")
    require(re.search(r"(?m)^\s*axiom\s", lean) is None, "custom axiom declaration present")

    theorem_names = re.findall(r"(?m)^theorem\s+([A-Za-z0-9_]+)\b", lean)
    namespace = "PalomarEinstein.E14.CorpusCoverage."
    printed = set(re.findall(r"(?m)^#print\s+axioms\s+([A-Za-z0-9_]+)\s*$", lean))
    require(printed == set(theorem_names) and len(printed) == 20,
            "each of exactly 20 public theorems must have #print axioms")
    declaration_rows = load_tsv(lane / "DECLARATIONS.tsv",
                                ["module", "declaration", "source_keys", "layer", "statement_scope"])
    require(len(declaration_rows) == 20 and
            {row["declaration"] for row in declaration_rows} ==
            {namespace + name for name in theorem_names},
            "declaration ledger and actual Lean theorem names differ")
    for row in declaration_rows:
        require(row["module"] == "PalomarEinstein.E14.CorpusInventory" and row["layer"] and row["statement_scope"],
                f"incomplete declaration ledger row: {row['declaration']}")
        require(row["source_keys"] == "*" or
                all(key in by_key for key in row["source_keys"].split(";")),
                f"unknown source key in declaration ledger: {row['declaration']}")
    require(lean == expected_lean, "generated Lean differs byte-for-byte from INVENTORY.tsv")

    anchor_messages = check_source_anchors(repo)
    print(f"validated_rows={len(rows)}")
    print("access_partition=14+1+1: PASS")
    print("cpae_identified=15 distinct_schilpp=15 november=4/3: PASS")
    print("canonical_1918=Schilpp 119/112; CPAE 7.1/7.4: PASS")
    print(f"source_files={len(sources)} hashes_verified={hashed}")
    print("Lean row/key/identifier/status bytes and 20-declaration ledger: PASS")
    for message in anchor_messages:
        print(message)
    print("E14 bounded access gate: PASS (not whole-corpus or mathematical completion)")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (CheckFailure, FileNotFoundError, subprocess.SubprocessError, json.JSONDecodeError) as error:
        print(f"E14 gate: FAIL: {error}", file=sys.stderr)
        raise SystemExit(1)
