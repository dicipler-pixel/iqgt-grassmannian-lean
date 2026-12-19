import PeriodCell
import OrderCountReduction

/-!
# Conditional exact multiplicity on every translated period cell

This file proves the geometric support and unique-lattice-representative inputs
to the arithmetic reduction.  The only analytic hypothesis left in the final
theorem is the explicitly displayed zero-minus-pole divisor sum.
-/

namespace ChernLattice.OrderBound.Library

open Filter Function Set Topology MeasureTheory
open scoped Topology

noncomputable section

/-- A translated half-open cell has finite zero/pole support, via its compact
translated closed parallelepiped. -/
theorem divisor_weierstrassP_sub_support_finite_translatedPeriodCell
    (L : PeriodPair) (a : ℂ) (c : ℂ) :
    (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a)
      (translatedPeriodCell L c)).support.Finite := by
  have hf : MeromorphicOn (fun w ↦ L.weierstrassP w - a)
      (translatedClosedPeriodParallelepiped L c) :=
    fun x _ ↦ meromorphic_weierstrassP_sub L a x
  exact hf.divisor_support_finite_of_subset
    (isCompact_translatedClosedPeriodParallelepiped L c)
    (translatedPeriodCell_subset_translatedClosedPeriodParallelepiped L c)

/-- If the analytic zero-minus-pole sum vanishes on a translated period cell,
the total positive zero multiplicity on that cell is exactly two. -/
theorem positive_divisor_sum_eq_two_on_translatedPeriodCell_of_divisor_sum_eq_zero
    (L : PeriodPair) (a : ℂ) (c : ℂ)
    (hsum : ∑ᶠ z, MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a)
      (translatedPeriodCell L c) z = 0) :
    ∑ᶠ z, (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a)
      (translatedPeriodCell L c) z)⁺ = 2 := by
  obtain ⟨z₀, hz₀U, hunique⟩ := exists_unique_lattice_mem_translatedPeriodCell L c
  apply positive_divisor_sum_eq_two_of_divisor_sum_eq_zero L a
    (divisor_weierstrassP_sub_support_finite_translatedPeriodCell L a c)
    hz₀U z₀.2 _ hsum
  intro z hzU hzL
  have heq := hunique ⟨z, hzL⟩ hzU
  exact congrArg Subtype.val heq

#print axioms divisor_weierstrassP_sub_support_finite_translatedPeriodCell
#print axioms positive_divisor_sum_eq_two_on_translatedPeriodCell_of_divisor_sum_eq_zero

end
end ChernLattice.OrderBound.Library
