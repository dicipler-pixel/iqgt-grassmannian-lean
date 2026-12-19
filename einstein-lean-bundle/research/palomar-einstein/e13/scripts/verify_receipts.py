#!/usr/bin/env python3
"""Reject missing/unknown E13 declarations and non-permitted Lean axioms."""
import csv
import pathlib
import re
import sys

PERMITTED = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = re.compile(r"\b(?:sorry|sorryAx|native_decide|admit)\b")
CUSTOM_AXIOM = re.compile(r"^\s*axiom\b", re.MULTILINE)
AXIOM_REPORT = re.compile(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]")


def main() -> int:
    if len(sys.argv) != 2:
        print("usage: verify_receipts.py BUILD_LOG", file=sys.stderr)
        return 2
    lane = pathlib.Path(__file__).resolve().parent.parent
    log_path = pathlib.Path(sys.argv[1]).resolve()
    log = log_path.read_text(encoding="utf-8")
    if "batch_exit_status=0" not in log:
        raise AssertionError("missing successful batch exit receipt")
    if "warning:" in log:
        raise AssertionError("untriaged Lean warning in final receipt")
    reports = {}
    for declaration, body in AXIOM_REPORT.findall(log):
        axioms = {item.strip() for item in body.split(",") if item.strip()}
        unknown = axioms - PERMITTED
        if unknown:
            raise AssertionError(f"{declaration}: forbidden axioms {sorted(unknown)}")
        reports[declaration] = axioms

    with (lane / "DECLARATIONS.tsv").open(encoding="utf-8", newline="") as handle:
        rows = list(csv.DictReader(handle, delimiter="\t"))
    if len(rows) != 28:
        raise AssertionError(f"expected 28 ledger rows, found {len(rows)}")
    missing = [row["declaration"] for row in rows if row["declaration"] not in reports]
    if missing:
        raise AssertionError(f"declarations without compiled axiom reports: {missing}")

    sources = sorted(lane.glob("Historical/E13/*.lean"))
    sources += sorted(lane.glob("PalomarEinstein/E13*.lean"))
    sources += sorted(lane.glob("PalomarEinstein/E13/*.lean"))
    if len(sources) != 6:
        raise AssertionError(f"expected six Lean sources, found {len(sources)}")
    for source in sources:
        text = source.read_text(encoding="utf-8")
        if FORBIDDEN.search(text):
            raise AssertionError(f"forbidden construct token in {source}")
        if CUSTOM_AXIOM.search(text):
            raise AssertionError(f"custom axiom declaration in {source}")
    print(f"verified Lean sources: {len(sources)}")
    print(f"verified declaration ledger rows: {len(rows)}")
    print(f"verified axiom reports in log: {len(reports)}")
    print("permitted axioms: propext, Classical.choice, Quot.sound")
    print("forbidden construct scan: PASS")
    print("E13 build receipt audit: PASS")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (AssertionError, OSError) as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        raise SystemExit(1)
