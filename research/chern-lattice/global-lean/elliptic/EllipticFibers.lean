import EllipticOpen

/-! # Exact elementary fiber facts for the Weierstrass torus map -/

namespace ChernLattice.Global

open Filter Function Set Topology
open scoped Topology OnePoint

noncomputable section

/-- The sphere infinity value is attained exactly at lattice points. -/
theorem ellipticMap_eq_infty_iff (L : PeriodPair) (z : ℂ) :
    ellipticMap L z = ∞ ↔ z ∈ L.lattice := by
  by_cases hz : z ∈ L.lattice
  · simp [hz]
  · simp [hz]

/-- On the quotient torus, the infinity fiber is exactly the zero class. -/
theorem torusEllipticMap_eq_infty_iff (L : PeriodPair) (q : ComplexTorus L) :
    torusEllipticMap L q = ∞ ↔ q = 0 := by
  induction q using Quotient.inductionOn with
  | _ z =>
    rw [torusEllipticMap_mk, ellipticMap_eq_infty_iff]
    constructor
    · intro hz
      apply QuotientAddGroup.eq_iff_sub_mem.mpr
      simpa using hz
    · intro hz
      have h := QuotientAddGroup.eq_iff_sub_mem.mp hz
      simpa using h

/-- Global evenness of the sphere-valued Weierstrass map, poles included. -/
theorem ellipticMap_neg (L : PeriodPair) (z : ℂ) :
    ellipticMap L (-z) = ellipticMap L z := by
  have hneg : -z ∈ L.lattice ↔ z ∈ L.lattice := by
    constructor
    · intro h
      have hn := neg_mem h
      simpa using hn
    · exact neg_mem
  by_cases hz : z ∈ L.lattice
  · rw [ellipticMap_of_mem L (hneg.mpr hz), ellipticMap_of_mem L hz]
  · have hnz : -z ∉ L.lattice := fun h ↦ hz (hneg.mp h)
    rw [ellipticMap_of_notMem L hnz, ellipticMap_of_notMem L hz,
      L.weierstrassP_neg]

/-- A global lower valency bound away from every half-period value: if a value
is not attained at any half-period, it has at least two distinct torus
preimages, represented by `z` and `-z`. -/
theorem exists_two_distinct_preimages_of_not_halfPeriod_value
    (L : PeriodPair) (a : OnePoint ℂ)
    (ha : ∀ z : ℂ, 2 * z ∈ L.lattice → ellipticMap L z ≠ a) :
    ∃ q₁ q₂ : ComplexTorus L, q₁ ≠ q₂ ∧
      torusEllipticMap L q₁ = a ∧ torusEllipticMap L q₂ = a := by
  obtain ⟨z, hz⟩ := ellipticMap_surjective_on_plane L a
  refine ⟨(z : ComplexTorus L), ((-z : ℂ) : ComplexTorus L), ?_, hz, ?_⟩
  · intro heq
    have hmem : 2 * z ∈ L.lattice := by
      have hsub := QuotientAddGroup.eq_iff_sub_mem.mp heq
      simpa [two_mul] using hsub
    exact ha z hmem hz
  · rw [torusEllipticMap_mk, ellipticMap_neg]
    exact hz

#print axioms ellipticMap_eq_infty_iff
#print axioms torusEllipticMap_eq_infty_iff
#print axioms ellipticMap_neg
#print axioms exists_two_distinct_preimages_of_not_halfPeriod_value

end
end ChernLattice.Global
