import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass

/-!
# The library fundamental cell attached to a `PeriodPair`

This file packages the existing `ZLattice`/`IsAddFundamentalDomain` API for the
actual period lattice.  It does not construct a contour and does not assert an
order-count formula.
-/

namespace ChernLattice.OrderBound.Library

open Filter Function Set Topology MeasureTheory
open scoped Topology Pointwise

noncomputable section

/-- The real basis of `ℂ` underlying the period pair's integral basis. -/
noncomputable def periodBasis (L : PeriodPair) : Module.Basis (Fin 2) ℝ ℂ :=
  L.latticeBasis.ofZLatticeBasis ℝ L.lattice

/-- The half-open fundamental parallelogram supplied by `ZSpan`. -/
def periodCell (L : PeriodPair) : Set ℂ :=
  ZSpan.fundamentalDomain (periodBasis L)

/-- Translation of the period cell by an arbitrary complex vector. -/
def translatedPeriodCell (L : PeriodPair) (c : ℂ) : Set ℂ :=
  c +ᵥ periodCell L

/-- The closed parallelepiped supplied by the same real basis. -/
def closedPeriodParallelepiped (L : PeriodPair) : Set ℂ :=
  (periodBasis L).parallelepiped

@[simp] theorem periodBasis_apply (L : PeriodPair) (i : Fin 2) :
    periodBasis L i = (L.latticeBasis i : ℂ) := by
  exact Module.Basis.ofZLatticeBasis_apply ℝ L.lattice L.latticeBasis i

/-- The period cell really is an additive fundamental domain for the lattice. -/
theorem isAddFundamentalDomain_periodCell (L : PeriodPair) :
    IsAddFundamentalDomain L.lattice (periodCell L) (volume : Measure ℂ) := by
  exact ZLattice.isAddFundamentalDomain L.latticeBasis volume

/-- Every translate of the period cell is again a fundamental domain. -/
theorem isAddFundamentalDomain_translatedPeriodCell (L : PeriodPair) (c : ℂ) :
    IsAddFundamentalDomain L.lattice (translatedPeriodCell L c) (volume : Measure ℂ) := by
  simpa only [translatedPeriodCell] using
    (isAddFundamentalDomain_periodCell L).vadd_of_comm c

/-- Each point has a unique lattice translate in the half-open period cell. -/
theorem exists_unique_vadd_mem_periodCell (L : PeriodPair) (z : ℂ) :
    ∃! l : L.lattice, l +ᵥ z ∈ periodCell L := by
  have hspan : Submodule.span ℤ (Set.range (periodBasis L)) = L.lattice :=
    Module.Basis.ofZLatticeBasis_span ℝ L.lattice L.latticeBasis
  change ∃! l : L.lattice, l +ᵥ z ∈ ZSpan.fundamentalDomain (periodBasis L)
  rw [← hspan]
  exact ZSpan.exist_unique_vadd_mem_fundamentalDomain (periodBasis L) z

/-- The closed parallelepiped is compact. -/
theorem isCompact_closedPeriodParallelepiped (L : PeriodPair) :
    IsCompact (closedPeriodParallelepiped L) := by
  exact (periodBasis L).parallelepiped.isCompact

/-- The half-open cell lies in the compact parallelepiped. -/
theorem periodCell_subset_closedPeriodParallelepiped (L : PeriodPair) :
    periodCell L ⊆ closedPeriodParallelepiped L := by
  exact ZSpan.fundamentalDomain_subset_parallelepiped (periodBasis L)

/-- Periodic integrals are unchanged when the fundamental domain is translated. -/
theorem integral_periodic_translatedPeriodCell {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (L : PeriodPair) (c : ℂ) (f : ℂ → E)
    (hf : ∀ (l : L.lattice) (z : ℂ), f (l +ᵥ z) = f z) :
    (∫ z in periodCell L, f z) = ∫ z in translatedPeriodCell L c, f z := by
  letI : MeasurableVAdd L.lattice ℂ :=
    inferInstanceAs (MeasurableVAdd L.lattice.toAddSubgroup ℂ)
  letI : VAddInvariantMeasure L.lattice ℂ (volume : Measure ℂ) :=
    inferInstanceAs (VAddInvariantMeasure L.lattice.toAddSubgroup ℂ volume)
  exact (isAddFundamentalDomain_periodCell L).setIntegral_eq
    (isAddFundamentalDomain_translatedPeriodCell L c) hf

/-- Integrability of a periodic function may be tested on any translate of the cell. -/
theorem integrableOn_periodic_translatedPeriodCell_iff {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (L : PeriodPair) (c : ℂ) (f : ℂ → E)
    (hf : ∀ (l : L.lattice) (z : ℂ), f (l +ᵥ z) = f z) :
    IntegrableOn f (periodCell L) ↔ IntegrableOn f (translatedPeriodCell L c) := by
  letI : MeasurableVAdd L.lattice ℂ :=
    inferInstanceAs (MeasurableVAdd L.lattice.toAddSubgroup ℂ)
  letI : VAddInvariantMeasure L.lattice ℂ (volume : Measure ℂ) :=
    inferInstanceAs (VAddInvariantMeasure L.lattice.toAddSubgroup ℂ volume)
  exact (isAddFundamentalDomain_periodCell L).integrableOn_iff
    (isAddFundamentalDomain_translatedPeriodCell L c) hf

/-- The translated closed parallelepiped. -/
def translatedClosedPeriodParallelepiped (L : PeriodPair) (c : ℂ) : Set ℂ :=
  c +ᵥ closedPeriodParallelepiped L

/-- The origin belongs to the standard half-open cell. -/
theorem zero_mem_periodCell (L : PeriodPair) : (0 : ℂ) ∈ periodCell L := by
  rw [periodCell, ZSpan.mem_fundamentalDomain]
  simp

/-- The only lattice point of the standard half-open cell is the origin. -/
theorem lattice_mem_periodCell_eq_zero (L : PeriodPair) {z : ℂ}
    (hzU : z ∈ periodCell L) (hzL : z ∈ L.lattice) : z = 0 := by
  obtain ⟨l, hl, hunique⟩ := exists_unique_vadd_mem_periodCell L (0 : ℂ)
  have hz : ((⟨z, hzL⟩ : L.lattice) +ᵥ (0 : ℂ)) ∈ periodCell L := by
    change z + 0 ∈ periodCell L
    simpa using hzU
  have heq : (⟨z, hzL⟩ : L.lattice) = l := hunique _ hz
  have hzero : (0 : L.lattice) = l := by
    apply hunique
    change (0 : ℂ) + 0 ∈ periodCell L
    simpa using zero_mem_periodCell L
  have hzval := congrArg Subtype.val (heq.trans hzero.symm)
  simpa using hzval

/-- Every translate of the cell contains exactly one lattice point. -/
theorem exists_unique_lattice_mem_translatedPeriodCell (L : PeriodPair) (c : ℂ) :
    ∃! z : L.lattice, (z : ℂ) ∈ translatedPeriodCell L c := by
  obtain ⟨l, hl, hunique⟩ := exists_unique_vadd_mem_periodCell L (-c)
  change (l : ℂ) + (-c) ∈ periodCell L at hl
  refine ⟨l, ?_, ?_⟩
  · change (l : ℂ) ∈ translatedPeriodCell L c
    rw [translatedPeriodCell, Set.mem_vadd_set_iff_neg_vadd_mem]
    change (-c) + (l : ℂ) ∈ periodCell L
    simpa only [add_comm] using hl
  · intro z hz
    apply hunique
    change (z : ℂ) + (-c) ∈ periodCell L
    rw [translatedPeriodCell, Set.mem_vadd_set_iff_neg_vadd_mem] at hz
    change (-c) + (z : ℂ) ∈ periodCell L at hz
    simpa only [add_comm] using hz

/-- A translated half-open cell contains at most one representative of each
lattice coset. -/
theorem eq_of_mem_translatedPeriodCell_of_sub_mem (L : PeriodPair) {c z w : ℂ}
    (hz : z ∈ translatedPeriodCell L c) (hw : w ∈ translatedPeriodCell L c)
    (hsub : z - w ∈ L.lattice) : z = w := by
  have hper : w - z ∈ L.lattice := by
    simpa using neg_mem hsub
  have hz' := hz
  have hw' := hw
  rw [translatedPeriodCell, Set.mem_vadd_set_iff_neg_vadd_mem] at hz' hw'
  change (-c) + z ∈ periodCell L at hz'
  change (-c) + w ∈ periodCell L at hw'
  obtain ⟨l, hl, hunique⟩ := exists_unique_vadd_mem_periodCell L (z - c)
  have hzrep : (0 : L.lattice) +ᵥ (z - c) ∈ periodCell L := by
    change (0 : ℂ) + (z - c) ∈ periodCell L
    simpa only [zero_add, add_zero, sub_eq_add_neg, add_comm] using hz'
  have hwrep : (⟨w - z, hper⟩ : L.lattice) +ᵥ (z - c) ∈ periodCell L := by
    change (w - z) + (z - c) ∈ periodCell L
    convert hw' using 1 <;> ring_nf
  have hzero : (0 : L.lattice) = l := hunique 0 hzrep
  have hwl : (⟨w - z, hper⟩ : L.lattice) = l := hunique _ hwrep
  have hv := congrArg Subtype.val (hzero.trans hwl.symm)
  have hwz : w - z = 0 := by simpa using hv.symm
  exact (sub_eq_zero.mp hwz).symm

/-- A translated cell lies in its translated closed parallelepiped. -/
theorem translatedPeriodCell_subset_translatedClosedPeriodParallelepiped
    (L : PeriodPair) (c : ℂ) :
    translatedPeriodCell L c ⊆ translatedClosedPeriodParallelepiped L c := by
  intro z hz
  rw [translatedPeriodCell, Set.mem_vadd_set_iff_neg_vadd_mem] at hz
  rw [translatedClosedPeriodParallelepiped, Set.mem_vadd_set_iff_neg_vadd_mem]
  exact periodCell_subset_closedPeriodParallelepiped L hz

/-- Every translated closed parallelepiped is compact. -/
theorem isCompact_translatedClosedPeriodParallelepiped (L : PeriodPair) (c : ℂ) :
    IsCompact (translatedClosedPeriodParallelepiped L c) := by
  rw [translatedClosedPeriodParallelepiped, ← Set.image_vadd]
  simpa only [Pi.add_apply, id_eq, vadd_eq_add] using
    (isCompact_closedPeriodParallelepiped L).image (continuous_const.add continuous_id)

#print axioms periodBasis_apply
#print axioms isAddFundamentalDomain_periodCell
#print axioms isAddFundamentalDomain_translatedPeriodCell
#print axioms exists_unique_vadd_mem_periodCell
#print axioms isCompact_closedPeriodParallelepiped
#print axioms periodCell_subset_closedPeriodParallelepiped
#print axioms integral_periodic_translatedPeriodCell
#print axioms integrableOn_periodic_translatedPeriodCell_iff
#print axioms zero_mem_periodCell
#print axioms lattice_mem_periodCell_eq_zero
#print axioms exists_unique_lattice_mem_translatedPeriodCell
#print axioms eq_of_mem_translatedPeriodCell_of_sub_mem
#print axioms translatedPeriodCell_subset_translatedClosedPeriodParallelepiped
#print axioms isCompact_translatedClosedPeriodParallelepiped

end
end ChernLattice.OrderBound.Library
