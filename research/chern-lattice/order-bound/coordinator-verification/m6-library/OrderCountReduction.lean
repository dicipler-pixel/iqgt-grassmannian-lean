import WeierstrassOrderFacts

/-!
# Arithmetic reduction of a global order sum to zero multiplicity

The hypothesis `hsum` below is exactly the missing global zero-minus-pole
theorem.  Nothing in this file proves that hypothesis.  The conclusion is the
exact sum of positive divisor orders, not merely a cardinality bound.
-/

namespace ChernLattice.OrderBound.Library

open Filter Function Set Topology
open scoped Topology

noncomputable section

/-- If a cell has finite divisor support and exactly one lattice representative,
and its total zero-minus-pole order is zero, then its total positive zero
multiplicity is 2. -/
theorem positive_divisor_sum_eq_two_of_divisor_sum_eq_zero
    (L : PeriodPair) (a : ℂ) {U : Set ℂ}
    (hDinput : (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U).support.Finite)
    {z₀ : ℂ} (hz₀U : z₀ ∈ U) (hz₀L : z₀ ∈ L.lattice)
    (hunique : ∀ z ∈ U, z ∈ L.lattice → z = z₀)
    (hsum : ∑ᶠ z, MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U z = 0) :
    ∑ᶠ z, (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U z)⁺ = 2 := by
  let D := MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U
  have hf : MeromorphicOn (fun w ↦ L.weierstrassP w - a) U :=
    fun x _ ↦ meromorphic_weierstrassP_sub L a x
  have hD : D.support.Finite := by
    exact hDinput
  have hDpos : (fun z ↦ (D z)⁺).support.Finite := by
    apply hD.subset
    intro z hz
    simp only [Function.mem_support] at hz ⊢
    intro hzero
    apply hz
    simp [hzero]
  have hDneg : (fun z ↦ (D z)⁻).support.Finite := by
    apply hD.subset
    intro z hz
    simp only [Function.mem_support] at hz ⊢
    intro hzero
    apply hz
    simp [hzero]
  have hsplit : (∑ᶠ z, D z) = (∑ᶠ z, (D z)⁺) - ∑ᶠ z, (D z)⁻ := by
    rw [← finsum_sub_distrib]
    · apply finsum_congr
      intro z
      exact (posPart_sub_negPart (D z)).symm
    · exact hDpos
    · exact hDneg
  have hnegEval (z : ℂ) : (D z)⁻ = if z = z₀ then 2 else 0 := by
    by_cases hzz : z = z₀
    · subst z
      have hp : D z₀ = -2 := by
        exact divisor_weierstrassP_sub_of_mem L a U hz₀U hz₀L
      simp [hp]
    · simp only [hzz, ↓reduceIte]
      by_cases hzU : z ∈ U
      · have hzL : z ∉ L.lattice := by
          intro hz
          exact hzz (hunique z hzU hz)
        have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
          (L.analyticOnNhd_weierstrassP z hzL).sub analyticAt_const
        have hnneg : 0 ≤ meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z :=
          ha.meromorphicOrderAt_nonneg
        have hfinite := meromorphicOrderAt_weierstrassP_sub_ne_top L a z
        lift meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z to ℤ using hfinite with n hnorder
        have hn : 0 ≤ n := by
          exact_mod_cast hnneg
        have hdiv : D z = n := by
          change MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U z = n
          rw [hf.divisor_apply hzU, ← hnorder]
          rfl
        simp [hdiv, negPart_eq_zero.mpr hn]
      · have hzero : D z = 0 := by
          exact D.apply_eq_zero_of_notMem hzU
        simp [hzero]
  have hnegSum : (∑ᶠ z, (D z)⁻) = 2 := by
    rw [finsum_eq_sum_of_support_subset (s := {z₀}) _]
    · rw [Finset.sum_singleton, hnegEval]
      simp
    · intro z hz
      simp only [Function.mem_support] at hz
      rw [hnegEval] at hz
      by_cases hzz : z = z₀
      · simp [hzz]
      · simp [hzz] at hz
  change (∑ᶠ z, D z) = 0 at hsum
  change (∑ᶠ z, (D z)⁺) = 2
  rw [hsum, hnegSum] at hsplit
  exact sub_eq_zero.mp hsplit.symm

#print axioms positive_divisor_sum_eq_two_of_divisor_sum_eq_zero

end
end ChernLattice.OrderBound.Library
