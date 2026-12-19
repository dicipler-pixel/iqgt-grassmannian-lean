#!/usr/bin/env python3
"""Render or check the dependency-free Lean view of INVENTORY.tsv.

The TSV is the data source; the generated Lean file is never edited in the
check-only mode. This module formalizes access bookkeeping, not historical
completeness or mathematical coverage of the documents.
"""
from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path


def read_documents(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


def lean_string(value: str) -> str:
    # With ensure_ascii=False the JSON quoting used here is Lean string syntax
    # for the retained UTF-8 titles and metadata.
    return json.dumps(value, ensure_ascii=False)


def document_expr(row: dict[str, str]) -> str:
    cpae = (f"some ({row['cpae'].replace('.', ', ')})"
            if row["cpae"] else "none")
    return (f"  ⟨{lean_string(row['key'])}, {lean_string(row['title'])}, "
            f"{row['year']}, {row['schilpp']}, {cpae}, "
            f".{row['access']}⟩")


def render(rows: list[dict[str, str]]) -> str:
    documents = ",\n".join(document_expr(row) for row in rows)
    prefix = r'''/-
  Bounded Einstein early-core access inventory.

  This file is generated from INVENTORY.tsv by tools/render_lean.py.
  It proves finite bookkeeping facts only. It does not prove that the
  Einstein corpus is complete, that every page was read, or that a source's
  mathematics has been formalized. External access claims are audited by
  tools/check_inventory.py; the PageGap below records their measured data.
-/
namespace PalomarEinstein.E14.CorpusCoverage

inductive Evidence where
  | originalFacsimileComplete
  | originalFacsimilePaginationConflict
  | authorizedTranslationRevision
  deriving DecidableEq

structure Document where
  key : String
  title : String
  year : Nat
  schilpp : Nat
  cpae : Option (Nat × Nat)
  evidence : Evidence
  deriving DecidableEq

/-- The provisional sixteen-document bounded core. The Lawson row denotes
its retained revised-1924 core witness, not an untouched 1920 print. -/
def documents : List Document := [
'''
    suffix = r'''
]

def isCompleteFacsimile (d : Document) : Bool :=
  d.evidence == .originalFacsimileComplete

def isPaginationConflict (d : Document) : Bool :=
  d.evidence == .originalFacsimilePaginationConflict

def isTranslationRevision (d : Document) : Bool :=
  d.evidence == .authorizedTranslationRevision

def completeFacsimiles : List Document := documents.filter isCompleteFacsimile
def paginationConflicts : List Document := documents.filter isPaginationConflict
def translationRevisions : List Document := documents.filter isTranslationRevision

/-- Dependency-free duplicate removal for bibliography identifiers. -/
def uniqueNats : List Nat → List Nat
  | [] => []
  | n :: ns =>
      let rest := uniqueNats ns
      if rest.contains n then rest else n :: rest

def cpaeIds : List (Nat × Nat) := documents.filterMap Document.cpae
def schilppIds : List Nat := documents.map Document.schilpp
def november1915 : List Document := documents.filter (fun d => d.year == 1915)
def novemberSchilppIds : List Nat := november1915.map Document.schilpp

def findDocument? (key : String) : Option Document :=
  documents.find? (fun d => d.key == key)

def schilppOf (key : String) : Option Nat :=
  (findDocument? key).map Document.schilpp

def cpaeOf (key : String) : Option (Nat × Nat) :=
  (findDocument? key).bind Document.cpae

def accessOf (key : String) : Option Evidence :=
  (findDocument? key).map Document.evidence

/-- Measured witness data for 4 November 1915. `retrievedLast` is the
printed header on the eighth and last page of the retained ADS PDF. -/
structure PageGap where
  printedFirst : Nat
  expectedLast : Nat
  retrievedLast : Nat
  retrievedPdfPages : Nat
  deriving DecidableEq

def november4TerminalGap : PageGap := ⟨778, 786, 785, 8⟩

/-- No retained witness has yet been classified as an untouched Methuen-1920
print facsimile. PG #5001 is full edited electronic text, not such a scan. -/
def verifiedFirst1920PrintFacsimiles : List String := []
def first1920EditedElectronicWitnesses : List String :=
  ["PG#5001 (modernly edited; reviewed against the 1921 edition)"]

theorem document_count : documents.length = 16 := by decide

theorem complete_facsimile_count : completeFacsimiles.length = 14 := by decide

theorem pagination_conflict_count : paginationConflicts.length = 1 := by decide

theorem translation_revision_count : translationRevisions.length = 1 := by decide

theorem access_partition :
    completeFacsimiles.length + paginationConflicts.length +
      translationRevisions.length = documents.length := by decide

theorem cpae_ids_nodup : cpaeIds.Nodup := by decide

theorem cpae_identified_count : cpaeIds.length = 15 := by decide

theorem distinct_schilpp_count : (uniqueNats schilppIds).length = 15 := by decide

theorem november_document_count : november1915.length = 4 := by decide

theorem november_schilpp_count :
    (uniqueNats novemberSchilppIds).length = 3 := by decide

theorem schilpp_83_document_keys :
    (documents.filter (fun d => d.schilpp == 83)).map Document.key =
      ["1915-11-04", "1915-11-11"] := by decide

theorem waves_bibliographic_identity :
    schilppOf "1918-waves" = some 119 ∧
      cpaeOf "1918-waves" = some (7, 1) := by decide

theorem foundations_bibliographic_identity :
    schilppOf "1918-foundations" = some 112 ∧
      cpaeOf "1918-foundations" = some (7, 4) := by decide

/-- Focused controls against the former adjacent-entry and CPAE swaps. -/
theorem canonical_1918_not_adjacent_swaps :
    schilppOf "1918-waves" ≠ some 112 ∧
      schilppOf "1918-waves" ≠ some 113 ∧
      schilppOf "1918-waves" ≠ some 120 ∧
      schilppOf "1918-foundations" ≠ some 119 ∧
      schilppOf "1918-foundations" ≠ some 113 ∧
      schilppOf "1918-foundations" ≠ some 120 ∧
      cpaeOf "1918-waves" ≠ some (7, 4) ∧
      cpaeOf "1918-foundations" ≠ some (7, 1) := by decide

theorem november4_expected_page_count :
    november4TerminalGap.expectedLast + 1 - november4TerminalGap.printedFirst = 9 := by decide

theorem november4_retrieved_page_count :
    november4TerminalGap.retrievedLast + 1 - november4TerminalGap.printedFirst =
      november4TerminalGap.retrievedPdfPages := by decide

theorem november4_exact_missing_terminal_page :
    november4TerminalGap.retrievedLast + 1 = november4TerminalGap.expectedLast ∧
      november4TerminalGap.retrievedPdfPages = 8 := by decide

theorem lawson_core_row_is_revised_translation :
    accessOf "1920-lawson-target" = some .authorizedTranslationRevision := by decide

theorem lawson_first_1920_access_partition :
    verifiedFirst1920PrintFacsimiles.length = 0 ∧
      first1920EditedElectronicWitnesses.length = 1 := by decide

/-- A compact theorem recording, rather than exceeding, the bounded scope. -/
theorem core_access_is_not_full_corpus_coverage :
    documents.length = 16 ∧ cpaeIds.length = 15 ∧
      completeFacsimiles.length = 14 ∧ paginationConflicts.length = 1 ∧
      translationRevisions.length = 1 ∧
      verifiedFirst1920PrintFacsimiles.length = 0 := by decide

#print axioms document_count
#print axioms complete_facsimile_count
#print axioms pagination_conflict_count
#print axioms translation_revision_count
#print axioms access_partition
#print axioms cpae_ids_nodup
#print axioms cpae_identified_count
#print axioms distinct_schilpp_count
#print axioms november_document_count
#print axioms november_schilpp_count
#print axioms schilpp_83_document_keys
#print axioms waves_bibliographic_identity
#print axioms foundations_bibliographic_identity
#print axioms canonical_1918_not_adjacent_swaps
#print axioms november4_expected_page_count
#print axioms november4_retrieved_page_count
#print axioms november4_exact_missing_terminal_page
#print axioms lawson_core_row_is_revised_translation
#print axioms lawson_first_1920_access_partition
#print axioms core_access_is_not_full_corpus_coverage

end PalomarEinstein.E14.CorpusCoverage
'''
    return prefix + documents + suffix


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--inventory", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--write", action="store_true",
                        help="write output; without this flag only check bytes")
    args = parser.parse_args()
    expected = render(read_documents(args.inventory))
    if args.write:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(expected, encoding="utf-8")
        print(f"wrote {args.output} ({len(expected.encode('utf-8'))} bytes)")
        return 0
    if not args.output.is_file():
        raise SystemExit(f"missing generated Lean file: {args.output}")
    actual = args.output.read_text(encoding="utf-8")
    if actual != expected:
        raise SystemExit("Lean/TSV mismatch; regenerate deliberately with --write")
    print("generated Lean matches INVENTORY.tsv byte-for-byte: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
