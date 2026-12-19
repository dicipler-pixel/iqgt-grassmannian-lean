import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass

/-! Checked library probes for the actual Weierstrass construction.

The reciprocal results are in the target pole chart. They deliberately do not
use `affineH (weierstrassP L z)` at lattice points, where `weierstrassP` has a
junk value. No degree assertion is made in this file.
-/

open scoped PeriodPair Topology

namespace ChernLattice.GlobalLibrary

/-- Global periodicity of the library's actual lattice-series Weierstrass map. -/
theorem weierstrassP_add_lattice (L : PeriodPair) (z l : ℂ) (hl : l ∈ L.lattice) :
    L.weierstrassP (z + l) = L.weierstrassP z :=
  L.weierstrassP_add_coe z ⟨l, hl⟩

/-- Oddness and global periodicity force every half-period to be critical. -/
theorem derivWeierstrassP_halfPeriod (L : PeriodPair) {a : ℂ}
    (ha : 2 * a ∈ L.lattice) : L.derivWeierstrassP a = 0 := by
  have h : L.derivWeierstrassP a = -L.derivWeierstrassP a := by
    calc
      L.derivWeierstrassP a = L.derivWeierstrassP (-a + 2 * a) := by congr 1; ring
      _ = L.derivWeierstrassP (-a) := L.derivWeierstrassP_add_coe (-a) ⟨2 * a, ha⟩
      _ = -L.derivWeierstrassP a := L.derivWeierstrassP_neg a
  exact CharZero.eq_neg_self_iff.mp h

/-- The derivative has the expected triple pole at every lattice point. -/
theorem meromorphicOrderAt_derivWeierstrassP (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : meromorphicOrderAt L.derivWeierstrassP z = -3 := by
  rw [← L.deriv_weierstrassP]
  have horder : meromorphicOrderAt L.weierstrassP z = ((-3 + 1 : ℤ) : WithTop ℤ) := by
    simpa using L.order_weierstrassP z hz
  have h := meromorphicOrderAt_deriv (f := L.weierstrassP) (x := z) (n := -3)
    (by norm_num) horder
  simpa using h

/-- In the reciprocal target chart, the double pole becomes a zero of order two. -/
theorem meromorphicOrderAt_inv_weierstrassP (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : meromorphicOrderAt (L.weierstrassP)⁻¹ z = 2 := by
  rw [meromorphicOrderAt_inv, L.order_weierstrassP z hz]
  norm_num

/-- The reciprocal Weierstrass coordinate is genuinely analytic at each lattice
point, with the removable value zero; this is not an asserted pole extension. -/
theorem analyticAt_inv_weierstrassP (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : AnalyticAt ℂ (L.weierstrassP)⁻¹ z := by
  apply AnalyticAt.of_meromorphicOrderAt_pos
  · rw [meromorphicOrderAt_inv_weierstrassP L hz]
    norm_num
  · simp [L.weierstrassP_coe ⟨z, hz⟩]

/-- Periodicity persists in the reciprocal target chart, including at poles. -/
theorem inv_weierstrassP_add_lattice (L : PeriodPair) (z l : ℂ)
    (hl : l ∈ L.lattice) :
    (L.weierstrassP (z + l))⁻¹ = (L.weierstrassP z)⁻¹ := by
  rw [weierstrassP_add_lattice L z l hl]

#print axioms ChernLattice.GlobalLibrary.weierstrassP_add_lattice
#print axioms ChernLattice.GlobalLibrary.derivWeierstrassP_halfPeriod
#print axioms ChernLattice.GlobalLibrary.meromorphicOrderAt_derivWeierstrassP
#print axioms ChernLattice.GlobalLibrary.meromorphicOrderAt_inv_weierstrassP
#print axioms ChernLattice.GlobalLibrary.analyticAt_inv_weierstrassP
#print axioms ChernLattice.GlobalLibrary.inv_weierstrassP_add_lattice

end ChernLattice.GlobalLibrary
