import BaseTwo

/-! # Exact regular-value fibers, without a critical-fiber claim -/

namespace ChernLattice.Global

open Filter Function Set Topology Polynomial OrderBound
open scoped Topology OnePoint

noncomputable section

/-- Every value away from the cubic branch roots has exactly two points in its
actual quotient-torus fiber. -/
lemma natCard_torusEllipticMap_good_eq_two (L : PeriodPair) {a : ℂ}
    (ha : a ∈ goodComplex L) :
    Nat.card ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) = 2 := by
  obtain ⟨b, hb, hcard⟩ := exists_goodComplex_natCard_torus_fiber_two L
  rw [natCard_torusEllipticMap_fiber_eq_good L ha hb]
  exact hcard

/-- Exact regular fiber type.  This is deliberately not packaged as a
manifold mapping-degree or a claim about branch-root values. -/
noncomputable def goodFiberEquivFinTwo (L : PeriodPair) {a : ℂ}
    (ha : a ∈ goodComplex L) :
    ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) ≃ Fin 2 := by
  have hcov := isCoveringMapOn_torusEllipticMap_good L
  have ha' : (a : OnePoint ℂ) ∈ goodValues L := ⟨a, ha, rfl⟩
  letI : Finite ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) :=
    OrderBound.finite_fiber_of_compact_covering (continuous_torusEllipticMap L)
      (hcov (a : OnePoint ℂ) ha')
  exact Finite.equivFinOfCardEq (natCard_torusEllipticMap_good_eq_two L ha)

end
end ChernLattice.Global

#print axioms ChernLattice.Global.natCard_torusEllipticMap_good_eq_two
#print axioms ChernLattice.Global.goodFiberEquivFinTwo
