#!/usr/bin/env python3
"""Offline E7 source/ledger/axiom receipt checker; uses only the stdlib."""

from __future__ import annotations

import csv
import hashlib
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
MODULES = (
    {
        "source": "PalomarEinstein/E7/LaterUnified.lean",
        "module": "PalomarEinstein.E7.LaterUnified",
        "namespace": "PalomarEinstein.E7",
        "log": "logs/LaterUnified.log",
    },
    {
        "source": "PalomarEinstein/E7/Controls.lean",
        "module": "PalomarEinstein.E7.Controls",
        "namespace": "PalomarEinstein.E7.Controls",
        "log": "logs/Controls.log",
    },
)
OTHER_RECEIPTS = (
    ("PalomarEinstein/E7.lean", "logs/Umbrella.log"),
)
DECL_RE = re.compile(r"(?m)^(?:theorem|lemma)\s+([A-Za-z0-9_']+)")
PRINT_RE = re.compile(r"(?m)^#print\s+axioms\s+([A-Za-z0-9_']+)")
LOG_AXIOM_RE = re.compile(
    r"'([^']+)'\s+depends on axioms:\s*\[(.*?)\]", re.DOTALL
)
BANNED_RE = re.compile(r"\b(?:sorryAx|sorry|admit|native_decide)\b")
CUSTOM_AXIOM_RE = re.compile(r"\baxiom\s+[A-Za-z_]")


def fail(message: str) -> None:
    raise ValueError(message)


def executable_code(text: str) -> str:
    """Remove nested Lean comments and strings, preserving line boundaries."""
    out: list[str] = []
    i = 0
    depth = 0
    string = False
    escaped = False
    while i < len(text):
        pair = text[i : i + 2]
        char = text[i]
        if depth:
            if pair == "/-":
                depth += 1
                i += 2
            elif pair == "-/":
                depth -= 1
                i += 2
            else:
                out.append("\n" if char == "\n" else " ")
                i += 1
            continue
        if string:
            out.append("\n" if char == "\n" else " ")
            i += 1
            if escaped:
                escaped = False
            elif char == "\\":
                escaped = True
            elif char == '"':
                string = False
            continue
        if pair == "--":
            end = text.find("\n", i)
            if end < 0:
                break
            out.extend(" " for _ in range(end - i))
            i = end
        elif pair == "/-":
            out.extend("  ")
            depth = 1
            i += 2
        elif char == '"':
            out.append(" ")
            string = True
            escaped = False
            i += 1
        else:
            out.append(char)
            i += 1
    if depth or string:
        fail("unterminated Lean comment or string")
    return "".join(out)


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def assert_clean_receipt(log_path: Path, source_path: Path) -> str:
    if not log_path.is_file():
        fail(f"missing receipt {log_path.relative_to(ROOT)}")
    log = log_path.read_text(encoding="utf-8")
    if "exit_status=0" not in log.splitlines():
        fail(f"receipt lacks final exit_status=0: {log_path}")
    if re.search(r"(?m)^exit_status=(?!0$)", log):
        fail(f"nonzero exit in final receipt: {log_path}")
    if "warning:" in log or "error:" in log:
        fail(f"warning/error text in final receipt: {log_path}")
    source_hash = sha256(source_path)
    if source_hash not in log:
        fail(f"receipt does not contain current source hash: {source_path}")
    return log


def main() -> int:
    ledger_path = ROOT / "manifests/COVERAGE.tsv"
    with ledger_path.open(encoding="utf-8", newline="") as handle:
        rows = list(csv.DictReader(handle, delimiter="\t"))
    expected_fields = {
        "module", "declaration", "source_anchor", "layer",
        "hypotheses_or_control", "receipt",
    }
    if set(rows[0]) != expected_fields:
        fail(f"unexpected ledger fields: {set(rows[0])}")
    ledger: dict[str, set[str]] = defaultdict(set)
    for row in rows:
        name = row["declaration"]
        if name in ledger[row["module"]]:
            fail(f"duplicate ledger declaration {name}")
        ledger[row["module"]].add(name)

    total = 0
    for spec in MODULES:
        source_path = ROOT / spec["source"]
        raw = source_path.read_text(encoding="utf-8")
        code = executable_code(raw)
        for banned in BANNED_RE.finditer(code):
            fail(f"banned token {banned.group()!r} in {source_path}")
        if CUSTOM_AXIOM_RE.search(code):
            fail(f"custom axiom declaration in {source_path}")
        declarations = DECL_RE.findall(code)
        prints = PRINT_RE.findall(code)
        if len(declarations) != len(set(declarations)):
            fail(f"duplicate theorem/lemma name in {source_path}")
        if set(declarations) != set(prints) or len(prints) != len(declarations):
            fail(
                f"declaration/#print mismatch in {source_path}: "
                f"missing_print={set(declarations)-set(prints)}, "
                f"extra_print={set(prints)-set(declarations)}"
            )
        full_names = {f"{spec['namespace']}.{name}" for name in declarations}
        if ledger[spec["module"]] != full_names:
            fail(
                f"ledger/source mismatch for {spec['module']}: "
                f"missing_rows={full_names-ledger[spec['module']]}, "
                f"extra_rows={ledger[spec['module']]-full_names}"
            )
        for row in rows:
            if row["module"] == spec["module"] and row["receipt"] != spec["log"]:
                fail(f"wrong receipt path in ledger for {row['declaration']}")
        log = assert_clean_receipt(ROOT / spec["log"], source_path)
        entries = LOG_AXIOM_RE.findall(log)
        logged_names = {name for name, _ in entries}
        if logged_names != full_names or len(entries) != len(full_names):
            fail(
                f"axiom log/source mismatch for {spec['module']}: "
                f"missing={full_names-logged_names}, extra={logged_names-full_names}"
            )
        for name, axiom_text in entries:
            axioms = {item.strip() for item in axiom_text.split(",") if item.strip()}
            if not axioms <= ALLOWED_AXIOMS:
                fail(f"disallowed axioms for {name}: {sorted(axioms-ALLOWED_AXIOMS)}")
        if "sorryAx" in log:
            fail(f"sorryAx text in final receipt {spec['log']}")
        total += len(full_names)
        print(f"PASS\t{spec['module']}\t{len(full_names)} declarations\tstandard axioms only")

    for source, receipt in OTHER_RECEIPTS:
        assert_clean_receipt(ROOT / receipt, ROOT / source)
        print(f"PASS\t{source}\tclean compile receipt")

    print(f"PASS\tstatic executable-code scan\t{len(MODULES) + 1} Lean files")
    print(f"PASS\tcoverage/axiom gate\t{total} declarations")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, csv.Error) as exc:
        print(f"FAIL\t{exc}", file=sys.stderr)
        sys.exit(1)
