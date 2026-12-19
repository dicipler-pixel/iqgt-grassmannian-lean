/-!
# Bounded Einstein core-corpus inventory (E14)

This file formalizes inventory arithmetic, not a claim that every publication,
every printed page, or every mathematical line has been covered. The scope is
the 16-document provisional early-relativity core listed below. Schilpp numbers
are cross-index metadata; CPAE identifiers are checked against Princeton's
cumulative *List of Writings, 1891–1921*.

Evidence levels record local repository checks, not merely a link's existence.
The 4 November 1915 ADS scan ends at printed p. 785 although CPAE and INSPIRE
give the range 778–786; it is consequently kept out of `completeFacsimiles`.
The Lawson row represents Gutenberg #30155, whose header identifies the 1924
revised authorized translation, not an unqualified first-1920 edition witness.
-/

namespace EinsteinSteps.CorpusCoverage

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

/-- The provisional 16-document core, with the two 1918 papers counted
individually and the November addendum counted as its own CPAE document. -/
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

/-- A small dependency-free duplicate-removing fold; using it avoids importing
all of Mathlib merely to count distinct bibliography identifiers. -/
def uniqueNats : List Nat → List Nat
  | [] => []
  | n :: ns =>
      let rest := uniqueNats ns
      if rest.contains n then rest else n :: rest

def cpaeIds : List (Nat × Nat) := documents.filterMap Document.cpae
def schilppIds : List Nat := documents.map Document.schilpp
def november1915 : List Document := documents.filter (fun d => d.year == 1915)
def novemberSchilppIds : List Nat := november1915.map Document.schilpp

/-- CPAE identifiers uniquely identify rows; a repeated Schilpp number need not
be a duplicate. This distinction is essential for the 1915 addendum. -/
theorem cpae_ids_nodup : cpaeIds.Nodup := by decide

theorem document_count : documents.length = 16 := by decide
theorem complete_facsimile_count : completeFacsimiles.length = 14 := by decide
theorem pagination_conflict_count : paginationConflicts.length = 1 := by decide
theorem translation_revision_count : translationRevisions.length = 1 := by decide
theorem any_original_facsimile_count :
    completeFacsimiles.length + paginationConflicts.length = 15 := by decide
theorem access_partition :
    completeFacsimiles.length + paginationConflicts.length +
      translationRevisions.length = documents.length := by decide

theorem cpae_identified_count : cpaeIds.length = 15 := by decide
theorem distinct_schilpp_count : (uniqueNats schilppIds).length = 15 := by decide
theorem november_document_count : november1915.length = 4 := by decide
theorem november_schilpp_count : (uniqueNats novemberSchilppIds).length = 3 := by decide

/-- Schilpp 83 deliberately indexes both the 4 November article and the
11 November addendum; it is not a one-to-one document identifier here. -/
theorem schilpp_83_document_keys :
    (documents.filter (fun d => d.schilpp == 83)).map Document.key =
      ["1915-11-04", "1915-11-11"] := by decide

/-- No theorem here asserts full-corpus or complete mathematical coverage. -/
theorem core_access_is_not_full_corpus_coverage :
    documents.length = 16 ∧ cpaeIds.length = 15 ∧
      completeFacsimiles.length = 14 ∧ paginationConflicts.length = 1 ∧
      translationRevisions.length = 1 := by decide

#print axioms cpae_ids_nodup
#print axioms document_count
#print axioms access_partition
#print axioms distinct_schilpp_count
#print axioms november_document_count
#print axioms november_schilpp_count
#print axioms schilpp_83_document_keys
#print axioms core_access_is_not_full_corpus_coverage

end EinsteinSteps.CorpusCoverage
