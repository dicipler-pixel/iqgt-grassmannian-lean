import ProjectorGlobal
import EllipticFibers

/-! # Summary of the checked global elliptic certificate -/

namespace ChernLattice.Global

open Filter Function Set Topology
open scoped Topology OnePoint

noncomputable section

/-- The main global certificate: actual Weierstrass periodicity, a continuous
surjective map on the compact complex torus, a continuous normalized projector
there, exact normalized spectral gap two, and the exact infinity fiber. -/
theorem global_elliptic_topological_certificate (L : PeriodPair) :
    (∀ l : L.lattice, Function.Periodic L.weierstrassP (l : ℂ)) ∧
    Continuous (torusEllipticMap L) ∧
    Function.Surjective (torusEllipticMap L) ∧
    Continuous (torusEllipticProjector L) ∧
    (∀ l : L.lattice, Function.Periodic (ellipticProjector L) (l : ℂ)) ∧
    (∀ z, ellipticHamiltonian L z ^ 2 = 1) ∧
    (∀ q, torusEllipticMap L q = ∞ ↔ q = 0) := by
  refine ⟨weierstrassP_global_periodic L,
    continuous_torusEllipticMap L,
    surjective_torusEllipticMap L,
    continuous_torusEllipticProjector L,
    ellipticProjector_periodic L,
    ellipticHamiltonian_sq L,
    torusEllipticMap_eq_infty_iff L⟩

#print axioms global_elliptic_topological_certificate

end
end ChernLattice.Global
