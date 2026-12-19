/-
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
  ⟨"1905-light", "Über einen die Erzeugung und Verwandlung des Lichtes betreffenden heuristischen Gesichtspunkt", 1905, 7, some (2, 14), .originalFacsimileComplete⟩,
  ⟨"1905-brownian", "Über die von der molekularkinetischen Theorie der Wärme geforderte Bewegung von in ruhenden Flüssigkeiten suspendierten Teilchen", 1905, 8, some (2, 16), .originalFacsimileComplete⟩,
  ⟨"1905-electrodynamics", "Zur Elektrodynamik bewegter Körper", 1905, 9, some (2, 23), .originalFacsimileComplete⟩,
  ⟨"1905-mass-energy", "Ist die Trägheit eines Körpers von seinem Energieinhalt abhängig?", 1905, 10, some (2, 24), .originalFacsimileComplete⟩,
  ⟨"1907-relativity-review", "Über das Relativitätsprinzip und die aus demselben gezogenen Folgerungen", 1907, 21, some (2, 47), .originalFacsimileComplete⟩,
  ⟨"1913-entwurf", "Entwurf einer verallgemeinerten Relativitätstheorie und einer Theorie der Gravitation", 1913, 53, some (4, 13), .originalFacsimileComplete⟩,
  ⟨"1914-formal-foundations", "Die formale Grundlage der allgemeinen Relativitätstheorie", 1914, 70, some (6, 9), .originalFacsimileComplete⟩,
  ⟨"1915-11-04", "Zur allgemeinen Relativitätstheorie", 1915, 83, some (6, 21), .originalFacsimilePaginationConflict⟩,
  ⟨"1915-11-11", "Zur allgemeinen Relativitätstheorie (Nachtrag)", 1915, 83, some (6, 22), .originalFacsimileComplete⟩,
  ⟨"1915-11-18", "Erklärung der Perihelbewegung des Merkur aus der allgemeinen Relativitätstheorie", 1915, 84, some (6, 24), .originalFacsimileComplete⟩,
  ⟨"1915-11-25", "Die Feldgleichungen der Gravitation", 1915, 85, some (6, 25), .originalFacsimileComplete⟩,
  ⟨"1916-foundation-journal", "Die Grundlage der allgemeinen Relativitätstheorie", 1916, 89, some (6, 30), .originalFacsimileComplete⟩,
  ⟨"1917-cosmology", "Kosmologische Betrachtungen zur allgemeinen Relativitätstheorie", 1917, 107, some (6, 43), .originalFacsimileComplete⟩,
  ⟨"1918-waves", "Über Gravitationswellen", 1918, 119, some (7, 1), .originalFacsimileComplete⟩,
  ⟨"1918-foundations", "Prinzipielles zur allgemeinen Relativitätstheorie", 1918, 112, some (7, 4), .originalFacsimileComplete⟩,
  ⟨"1920-lawson-target", "Relativity: The Special and General Theory (authorized Lawson translation)", 1920, 130, none, .authorizedTranslationRevision⟩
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
