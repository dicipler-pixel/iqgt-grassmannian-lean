import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.LinearAlgebra.Complex.Module

/-! # Exact local order guards for the actual Weierstrass series

These are local critical/regularity facts only.  They do not sum orders over a
period cell and do not prove an upper valency bound or a degree theorem.
-/

namespace ChernLattice.OrderBound.Computation

open Filter Function Set
open scoped PeriodPair Topology

noncomputable section

/-- At a regular finite point, `℘ - ℘(z)` has analytic order exactly one. -/
theorem analyticOrderAt_weierstrassP_sub_eq_one (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) (hd : L.derivWeierstrassP z ≠ 0) :
    analyticOrderAt (fun w ↦ L.weierstrassP w - L.weierstrassP z) z = 1 := by
  have hf : AnalyticAt ℂ L.weierstrassP z := L.analyticOnNhd_weierstrassP z hz
  have hd' : deriv L.weierstrassP z ≠ 0 := by
    rwa [L.deriv_weierstrassP]
  exact hf.analyticOrderAt_sub_eq_one_of_deriv_ne_zero hd'

/-- At a regular finite point, the meromorphic order of `℘ - ℘(z)` is the
finite integer `1`, not `⊤`. -/
theorem meromorphicOrderAt_weierstrassP_sub_eq_one (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) (hd : L.derivWeierstrassP z ≠ 0) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - L.weierstrassP z) z = 1 := by
  have hf : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - L.weierstrassP z) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  rw [hf.meromorphicOrderAt_eq, analyticOrderAt_weierstrassP_sub_eq_one L hz hd]
  rfl

/-- Vanishing of the first derivative forces analytic order at least two for
the centered Weierstrass function.  Infinite order is allowed by this lower
bound, although global nonconstancy rules it out elsewhere. -/
theorem two_le_analyticOrderAt_weierstrassP_sub_of_deriv_eq_zero
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice)
    (hd : L.derivWeierstrassP z = 0) :
    2 ≤ analyticOrderAt (fun w ↦ L.weierstrassP w - L.weierstrassP z) z := by
  have hf : AnalyticAt ℂ L.weierstrassP z := L.analyticOnNhd_weierstrassP z hz
  have hd' : deriv L.weierstrassP z = 0 := by
    rwa [L.deriv_weierstrassP]
  have horder : analyticOrderAt (deriv L.weierstrassP) z ≠ 0 :=
    analyticOrderAt_ne_zero.mpr ⟨hf.deriv, hd'⟩
  have hone : 1 ≤ analyticOrderAt (deriv L.weierstrassP) z :=
    Order.one_le_iff_ne_zero.mpr horder
  have hderive := hf.analyticOrderAt_deriv_add_one
  change 2 ≤ analyticOrderAt (L.weierstrassP · - L.weierstrassP z) z
  rw [← hderive]
  calc
    (2 : ℕ∞) = 1 + 1 := by norm_num
    _ ≤ analyticOrderAt (deriv L.weierstrassP) z + 1 :=
      add_le_add hone (le_refl 1)

/-- In `WithTop ℤ`, a critical finite point has zero order at least two.
The statement deliberately does not replace a possible infinite order by a
natural number. -/
theorem two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice)
    (hd : L.derivWeierstrassP z = 0) :
    2 ≤ meromorphicOrderAt (fun w ↦ L.weierstrassP w - L.weierstrassP z) z := by
  have hf : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - L.weierstrassP z) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  rw [hf.meromorphicOrderAt_eq]
  exact ENat.monotone_map_iff.mpr Nat.mono_cast
    (two_le_analyticOrderAt_weierstrassP_sub_of_deriv_eq_zero L hz hd)

/-- Oddness and periodicity force every half-period to be critical. -/
theorem derivWeierstrassP_eq_zero_of_two_mul_mem (L : PeriodPair) {z : ℂ}
    (h2z : 2 * z ∈ L.lattice) : L.derivWeierstrassP z = 0 := by
  have h := L.derivWeierstrassP_sub_coe z ⟨2 * z, h2z⟩
  have hzz : z - 2 * z = -z := by ring
  rw [hzz, L.derivWeierstrassP_neg] at h
  rw [← CharZero.eq_neg_self_iff]
  exact h.symm

/-- Every finite half-period critical value is a root of the cubic in the
actual library Weierstrass differential equation. -/
theorem halfPeriod_value_isCubicRoot (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) (h2z : 2 * z ∈ L.lattice) :
    4 * L.weierstrassP z ^ 3 - L.g₂ * L.weierstrassP z - L.g₃ = 0 := by
  have hrel := L.derivWeierstrassP_sq z hz
  rw [derivWeierstrassP_eq_zero_of_two_mul_mem L h2z] at hrel
  simpa using hrel.symm

/-- Every finite half-period has zero multiplicity at least two for its own
value.  This is a local lower bound, not an exact multiplicity assertion. -/
theorem two_le_meromorphicOrderAt_weierstrassP_sub_of_two_mul_mem
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice) (h2z : 2 * z ∈ L.lattice) :
    2 ≤ meromorphicOrderAt (fun w ↦ L.weierstrassP w - L.weierstrassP z) z :=
  two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero L hz
    (derivWeierstrassP_eq_zero_of_two_mul_mem L h2z)

/-- If `a` is not a root of the Weierstrass cubic, every finite point at
which `℘ = a` is regular. -/
theorem derivWeierstrassP_ne_zero_of_not_isCubicRoot (L : PeriodPair) {z a : ℂ}
    (hz : z ∉ L.lattice) (hza : L.weierstrassP z = a)
    (ha : 4 * a ^ 3 - L.g₂ * a - L.g₃ ≠ 0) :
    L.derivWeierstrassP z ≠ 0 := by
  intro hd
  have hrel := L.derivWeierstrassP_sq z hz
  rw [hza, hd] at hrel
  apply ha
  simpa using hrel.symm

/-- For a value outside the cubic-root set, every attained finite preimage
has zero multiplicity exactly one.  No assertion is made about how many such
preimages occur in a period cell. -/
theorem meromorphicOrderAt_weierstrassP_sub_const_eq_one
    (L : PeriodPair) {z a : ℂ} (hz : z ∉ L.lattice)
    (hza : L.weierstrassP z = a)
    (ha : 4 * a ^ 3 - L.g₂ * a - L.g₃ ≠ 0) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = 1 := by
  rw [← hza]
  exact meromorphicOrderAt_weierstrassP_sub_eq_one L hz
    (derivWeierstrassP_ne_zero_of_not_isCubicRoot L hz hza ha)

/-- The literal square period pair `(1, I)`, using Mathlib's actual real
basis of `ℂ`, not an abstract substitute lattice. -/
def squarePeriodPair : PeriodPair where
  ω₁ := 1
  ω₂ := Complex.I
  indep := by
    rw [← Complex.coe_basisOneI]
    exact Complex.basisOneI.linearIndependent

/-- The square lattice carries Mathlib's actual full-rank `IsZLattice`
instance, inherited from `PeriodPair`. -/
theorem squarePeriodPair_isZLattice : IsZLattice ℝ squarePeriodPair.lattice := inferInstance

example : IsZLattice ℝ squarePeriodPair.lattice := inferInstance

example : squarePeriodPair.ω₁ / 2 ∉ squarePeriodPair.lattice :=
  squarePeriodPair.ω₁_div_two_notMem_lattice

example : squarePeriodPair.ω₂ / 2 ∉ squarePeriodPair.lattice :=
  squarePeriodPair.ω₂_div_two_notMem_lattice

#print axioms analyticOrderAt_weierstrassP_sub_eq_one
#print axioms meromorphicOrderAt_weierstrassP_sub_eq_one
#print axioms two_le_analyticOrderAt_weierstrassP_sub_of_deriv_eq_zero
#print axioms two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero
#print axioms derivWeierstrassP_eq_zero_of_two_mul_mem
#print axioms halfPeriod_value_isCubicRoot
#print axioms two_le_meromorphicOrderAt_weierstrassP_sub_of_two_mul_mem
#print axioms derivWeierstrassP_ne_zero_of_not_isCubicRoot
#print axioms meromorphicOrderAt_weierstrassP_sub_const_eq_one
#print axioms squarePeriodPair_isZLattice

end
end ChernLattice.OrderBound.Computation
