import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Algebra.Group.Quotient

/-! # Global Weierstrass periodicity and pole charts

This file uses the actual convergent Weierstrass series from the configured
Mathlib.  It constructs the continuous `OnePoint ℂ`-valued elliptic map,
including its lattice poles, and descends it to the complex quotient torus.
No topological-degree assertion is made here. -/

namespace ChernLattice.Global

open Filter Function Set
open scoped Topology OnePoint

noncomputable section

/-- The actual complex torus determined by a period pair. -/
abbrev ComplexTorus (L : PeriodPair) := ℂ ⧸ L.lattice.toAddSubgroup

/-- The Weierstrass series is periodic for every lattice period, at every
complex point (including the conventional finite junk value at a pole). -/
theorem weierstrassP_global_periodic (L : PeriodPair) (l : L.lattice) :
    Function.Periodic L.weierstrassP (l : ℂ) :=
  L.periodic_weierstrassP l

/-- Every lattice point is a pole of meromorphic order exactly two. -/
theorem weierstrassP_global_pole_order (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : meromorphicOrderAt L.weierstrassP z = -2 :=
  L.order_weierstrassP z hz

/-- The derivative has a pole of meromorphic order exactly three at every
lattice point. -/
theorem derivWeierstrassP_global_pole_order (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : meromorphicOrderAt L.derivWeierstrassP z = -3 := by
  have h := meromorphicOrderAt_deriv_eq_sub_one (f := L.weierstrassP)
    (x := z) (n := -2) (by norm_num) (weierstrassP_global_pole_order L hz)
  rw [L.deriv_weierstrassP] at h
  norm_num at h ⊢
  exact h

/-- The inverse Weierstrass chart has a zero of meromorphic order exactly two
at every lattice point. -/
theorem invWeierstrassP_order (L : PeriodPair) {z : ℂ} (hz : z ∈ L.lattice) :
    meromorphicOrderAt (fun w ↦ (L.weierstrassP w)⁻¹) z = 2 := by
  change meromorphicOrderAt L.weierstrassP⁻¹ z = 2
  rw [meromorphicOrderAt_inv, weierstrassP_global_pole_order L hz]
  norm_num

/-- The inverse chart is genuinely complex analytic, not merely meromorphic,
at each lattice pole, and its value there is zero. -/
theorem invWeierstrassP_analyticAt (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : AnalyticAt ℂ (fun w ↦ (L.weierstrassP w)⁻¹) z := by
  apply AnalyticAt.of_meromorphicOrderAt_pos
  · rw [invWeierstrassP_order L hz]
    norm_num
  · simpa using congrArg Inv.inv (L.weierstrassP_coe ⟨z, hz⟩)

/-- Oddness and lattice periodicity make the derivative vanish at every
half-period, without any finite critical-point enumeration hypothesis. -/
theorem derivWeierstrassP_eq_zero_of_two_mul_mem (L : PeriodPair) {z : ℂ}
    (hz : 2 * z ∈ L.lattice) : L.derivWeierstrassP z = 0 := by
  have h := L.derivWeierstrassP_sub_coe z ⟨2 * z, hz⟩
  have hzz : z - 2 * z = -z := by ring
  rw [hzz, L.derivWeierstrassP_neg] at h
  rw [← CharZero.eq_neg_self_iff]
  exact h.symm

/-- The three finite half-period classes are critical points. -/
theorem derivWeierstrassP_half_periods (L : PeriodPair) :
    L.derivWeierstrassP (L.ω₁ / 2) = 0 ∧
    L.derivWeierstrassP (L.ω₂ / 2) = 0 ∧
    L.derivWeierstrassP ((L.ω₁ + L.ω₂) / 2) = 0 := by
  refine ⟨derivWeierstrassP_eq_zero_of_two_mul_mem L ?_,
    derivWeierstrassP_eq_zero_of_two_mul_mem L ?_,
    derivWeierstrassP_eq_zero_of_two_mul_mem L ?_⟩
  · convert L.ω₁_mem_lattice using 1; ring
  · convert L.ω₂_mem_lattice using 1; ring
  · convert add_mem L.ω₁_mem_lattice L.ω₂_mem_lattice using 1; ring

/-- The Riemann-sphere-valued Weierstrass map.  At lattice points its value is
`∞`, rather than the finite junk value assigned by the scalar series. -/
def ellipticMap (L : PeriodPair) (z : ℂ) : OnePoint ℂ := by
  classical
  exact if z ∈ L.lattice then ∞ else (L.weierstrassP z : OnePoint ℂ)

@[simp] theorem ellipticMap_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : ellipticMap L z = ∞ := by
  simp [ellipticMap, hz]

@[simp] theorem ellipticMap_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) : ellipticMap L z = (L.weierstrassP z : OnePoint ℂ) := by
  simp [ellipticMap, hz]

/-- The sphere-valued elliptic map is continuous away from the lattice. -/
theorem continuousAt_ellipticMap_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) : ContinuousAt (ellipticMap L) z := by
  have hw : ContinuousAt L.weierstrassP z :=
    (L.analyticOnNhd_weierstrassP z hz).continuousAt
  have hc : ContinuousAt (fun w ↦ (L.weierstrassP w : OnePoint ℂ)) z :=
    OnePoint.continuous_coe.continuousAt.comp hw
  apply hc.congr_of_eventuallyEq
  filter_upwards [L.isClosed_lattice.isOpen_compl.mem_nhds hz] with w hw
  exact ellipticMap_of_notMem L hw

/-- The sphere-valued elliptic map is continuous through every pole. -/
theorem continuousAt_ellipticMap_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : ContinuousAt (ellipticMap L) z := by
  rw [continuousAt_iff_punctured_nhds, ellipticMap_of_mem L hz]
  have ho : meromorphicOrderAt L.weierstrassP z < 0 := by
    rw [weierstrassP_global_pole_order L hz]
    exact WithTop.coe_lt_coe.mpr (by norm_num)
  have hb := tendsto_cobounded_of_meromorphicOrderAt_neg ho
  rw [Metric.cobounded_eq_cocompact, ← Filter.coclosedCompact_eq_cocompact] at hb
  have hb' : Tendsto L.weierstrassP (𝓝[≠] z) (coclosedCompact ℂ) := hb
  have hi := OnePoint.tendsto_coe_infty.comp hb'
  apply hi.congr'
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (L.compl_lattice_sdiff_singleton_mem_nhds z)] with w hw hgood
  have hwlat : w ∉ L.lattice := by
    intro hwmem
    have hmem : w ∈ (L.lattice : Set ℂ) \ {z} := ⟨hwmem, by simpa using hw⟩
    exact hgood hmem
  exact (ellipticMap_of_notMem L hwlat).symm

/-- The full sphere-valued elliptic map is continuous on the whole plane. -/
theorem continuous_ellipticMap (L : PeriodPair) : Continuous (ellipticMap L) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z ∈ L.lattice
  · exact continuousAt_ellipticMap_of_mem L hz
  · exact continuousAt_ellipticMap_of_notMem L hz

/-- Global period invariance of the sphere-valued map, including pole values. -/
theorem ellipticMap_periodic (L : PeriodPair) (l : L.lattice) :
    Function.Periodic (ellipticMap L) (l : ℂ) := by
  intro z
  have hz : z + (l : ℂ) ∈ L.lattice ↔ z ∈ L.lattice := by
    constructor
    · intro h
      have := sub_mem h l.2
      simpa using this
    · intro h
      exact add_mem h l.2
  by_cases h : z ∈ L.lattice
  · rw [ellipticMap_of_mem L (hz.mpr h), ellipticMap_of_mem L h]
  · rw [ellipticMap_of_notMem L (fun h' ↦ h (hz.mp h')),
      ellipticMap_of_notMem L h, L.weierstrassP_add_coe]

/-- The sphere-valued map respects the lattice quotient relation. -/
theorem ellipticMap_eq_of_quotient_eq (L : PeriodPair) {a b : ℂ}
    (h : (a : ComplexTorus L) = (b : ComplexTorus L)) :
    ellipticMap L a = ellipticMap L b := by
  have hsub : a - b ∈ L.lattice.toAddSubgroup :=
    QuotientAddGroup.eq_iff_sub_mem.mp h
  have hp := ellipticMap_periodic L ⟨a - b, hsub⟩ b
  simpa [sub_add_cancel] using hp

/-- The Weierstrass map defined on the actual complex quotient torus. -/
def torusEllipticMap (L : PeriodPair) : ComplexTorus L → OnePoint ℂ :=
  Quotient.lift (ellipticMap L) (fun _ _ hab ↦
    ellipticMap_eq_of_quotient_eq L (Quotient.sound hab))

@[simp] theorem torusEllipticMap_mk (L : PeriodPair) (z : ℂ) :
    torusEllipticMap L (z : ComplexTorus L) = ellipticMap L z := rfl

/-- The elliptic map on the quotient torus is continuous, poles included. -/
theorem continuous_torusEllipticMap (L : PeriodPair) :
    Continuous (torusEllipticMap L) :=
  (continuous_ellipticMap L).quotient_lift (fun _ _ hab ↦
    ellipticMap_eq_of_quotient_eq L (Quotient.sound hab))

#print axioms ellipticMap_of_mem
#print axioms ellipticMap_of_notMem
#print axioms continuousAt_ellipticMap_of_notMem
#print axioms continuousAt_ellipticMap_of_mem
#print axioms ellipticMap_eq_of_quotient_eq
#print axioms torusEllipticMap_mk
#print axioms weierstrassP_global_periodic
#print axioms weierstrassP_global_pole_order
#print axioms derivWeierstrassP_global_pole_order
#print axioms invWeierstrassP_order
#print axioms invWeierstrassP_analyticAt
#print axioms derivWeierstrassP_eq_zero_of_two_mul_mem
#print axioms derivWeierstrassP_half_periods
#print axioms continuous_ellipticMap
#print axioms ellipticMap_periodic
#print axioms continuous_torusEllipticMap

end
end ChernLattice.Global
