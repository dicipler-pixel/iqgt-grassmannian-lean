import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.Topology.Compactification.OnePoint.Basic

/-! A continuous genuine one-point-compactification model of Weierstrass `wp`.

At lattice points the value is infinity, rather than the junk value zero of the
scalar lattice series.  Continuity there follows from the proved pole order.
This file proves no manifold smoothness and no degree or valency statement.
-/

open Filter
open scoped PeriodPair Topology OnePoint

namespace ChernLattice.GlobalLibrary

/-- The Weierstrass map with its poles sent to infinity in the actual one-point
compactification.  Away from the lattice this is the finite scalar value. -/
noncomputable def weierstrassPOnePoint (L : PeriodPair) (z : ℂ) : OnePoint ℂ := by
  classical
  exact if z ∈ L.lattice then ∞ else (L.weierstrassP z : OnePoint ℂ)

/-- The scalar Weierstrass series tends to infinity at each lattice pole. -/
theorem tendsto_coe_weierstrassP_infty (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) :
    Tendsto (fun w => (L.weierstrassP w : OnePoint ℂ)) (𝓝[≠] z) (𝓝 ∞) := by
  have hpo : Tendsto L.weierstrassP (𝓝[≠] z) (Bornology.cobounded ℂ) :=
    tendsto_cobounded_of_meromorphicOrderAt_neg (by rw [L.order_weierstrassP z hz]; decide)
  rw [Metric.cobounded_eq_cocompact, ← Filter.coclosedCompact_eq_cocompact] at hpo
  exact OnePoint.tendsto_coe_infty.comp hpo

/-- The one-point extension is continuous at every lattice point, including its
assigned value at the pole itself. -/
theorem continuousAt_weierstrassPOnePoint_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : ContinuousAt (weierstrassPOnePoint L) z := by
  rw [continuousAt_iff_punctured_nhds]
  have hlim := tendsto_coe_weierstrassP_infty L hz
  have heq : weierstrassPOnePoint L =ᶠ[𝓝[≠] z]
      fun w => (L.weierstrassP w : OnePoint ℂ) := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds
      (L.compl_lattice_sdiff_singleton_mem_nhds z), self_mem_nhdsWithin] with w hw hwz
    simp only [Set.mem_compl_iff, Set.mem_sdiff, Set.mem_singleton_iff, not_and,
      not_not] at hw
    have hwL : w ∉ L.lattice := fun hmem => hwz (hw hmem)
    simp [weierstrassPOnePoint, hwL]
  simpa [weierstrassPOnePoint, hz] using hlim.congr' heq.symm

/-- Away from the lattice the extension is continuous by analyticity of the
original scalar function. -/
theorem continuousAt_weierstrassPOnePoint_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) : ContinuousAt (weierstrassPOnePoint L) z := by
  have hwp : ContinuousAt (fun w => (L.weierstrassP w : OnePoint ℂ)) z :=
    OnePoint.continuous_coe.continuousAt.comp
      (L.analyticOnNhd_weierstrassP z hz).continuousAt
  apply hwp.congr_of_eventuallyEq
  filter_upwards [L.isClosed_lattice.isOpen_compl.mem_nhds hz] with w hw
  change w ∉ L.lattice at hw
  simp [weierstrassPOnePoint, hw]

/-- The actual elliptic map to the one-point compactification is globally
continuous, with no lattice-point exception. -/
theorem continuous_weierstrassPOnePoint (L : PeriodPair) :
    Continuous (weierstrassPOnePoint L) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z ∈ L.lattice
  · exact continuousAt_weierstrassPOnePoint_of_mem L hz
  · exact continuousAt_weierstrassPOnePoint_of_notMem L hz

/-- Global lattice periodicity of the continuous one-point extension, including
at its poles. -/
theorem weierstrassPOnePoint_add_lattice (L : PeriodPair) (z l : ℂ)
    (hl : l ∈ L.lattice) :
    weierstrassPOnePoint L (z + l) = weierstrassPOnePoint L z := by
  have hmem : z + l ∈ L.lattice ↔ z ∈ L.lattice :=
    L.lattice.toAddSubgroup.add_mem_cancel_right hl
  by_cases hz : z ∈ L.lattice
  · have hzl : z + l ∈ L.lattice := hmem.mpr hz
    simp [weierstrassPOnePoint, hz, hzl]
  · have hzl : z + l ∉ L.lattice := fun h => hz (hmem.mp h)
    simp [weierstrassPOnePoint, hz, hzl, L.weierstrassP_add_coe z ⟨l, hl⟩]

#print axioms ChernLattice.GlobalLibrary.tendsto_coe_weierstrassP_infty
#print axioms ChernLattice.GlobalLibrary.continuousAt_weierstrassPOnePoint_of_mem
#print axioms ChernLattice.GlobalLibrary.continuousAt_weierstrassPOnePoint_of_notMem
#print axioms ChernLattice.GlobalLibrary.continuous_weierstrassPOnePoint
#print axioms ChernLattice.GlobalLibrary.weierstrassPOnePoint_add_lattice

end ChernLattice.GlobalLibrary
