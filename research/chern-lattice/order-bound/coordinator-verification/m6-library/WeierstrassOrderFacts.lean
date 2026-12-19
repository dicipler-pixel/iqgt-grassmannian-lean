import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.Analysis.Meromorphic.Divisor

/-!
# Local and finite-support order facts for `weierstrassP - a`

These are genuine facts about the Mathlib Weierstrass series for every period
pair.  No sum of orders over a fundamental cell is asserted or proved here.
-/

namespace ChernLattice.OrderBound.Library

open Filter Function Set Topology
open scoped Topology

noncomputable section

/-- Subtracting a finite target preserves global meromorphicity. -/
theorem meromorphic_weierstrassP_sub (L : PeriodPair) (a : ℂ) :
    Meromorphic (fun z ↦ L.weierstrassP z - a) := by
  fun_prop

/-- At every lattice point the subtracted Weierstrass function has order -2. -/
theorem meromorphicOrderAt_weierstrassP_sub_of_mem (L : PeriodPair) (a : ℂ)
    {z : ℂ} (hz : z ∈ L.lattice) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = -2 := by
  have hlt : meromorphicOrderAt L.weierstrassP z <
      meromorphicOrderAt (fun _ : ℂ ↦ -a) z := by
    rw [L.order_weierstrassP z hz]
    by_cases ha : a = 0
    · simp only [ha, neg_zero, meromorphicOrderAt_const, ↓reduceIte]
      exact WithTop.coe_lt_top _
    · simp [meromorphicOrderAt_const, ha]
      exact WithTop.coe_lt_coe.mpr (by norm_num)
  have h := meromorphicOrderAt_add_eq_left_of_lt
    (f₁ := L.weierstrassP) (f₂ := fun _ : ℂ ↦ -a) (x := z)
    (MeromorphicAt.const (-a) z) hlt
  rw [L.order_weierstrassP z hz] at h
  change meromorphicOrderAt (fun w ↦ L.weierstrassP w + -a) z = -2
  change meromorphicOrderAt (L.weierstrassP + fun _ : ℂ ↦ -a) z = -2
  exact h

/-- The subtracted Weierstrass function is not locally zero anywhere. -/
theorem meromorphicOrderAt_weierstrassP_sub_ne_top (L : PeriodPair) (a : ℂ) (z : ℂ) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z ≠ ⊤ := by
  have hf : MeromorphicOn (fun w ↦ L.weierstrassP w - a) Set.univ :=
    meromorphicOn_univ.mpr (meromorphic_weierstrassP_sub L a)
  apply ((hf.exists_meromorphicOrderAt_ne_top_iff_forall_mem isConnected_univ).mp ?_) z
    (Set.mem_univ z)
  refine ⟨0, Set.mem_univ 0, ?_⟩
  rw [meromorphicOrderAt_weierstrassP_sub_of_mem L a (zero_mem _)]
  exact WithTop.coe_ne_top

/-- At a non-lattice point, nonvanishing is equivalent to meromorphic order zero. -/
theorem meromorphicOrderAt_weierstrassP_sub_eq_zero_iff_of_notMem
    (L : PeriodPair) (a : ℂ) {z : ℂ} (hz : z ∉ L.lattice) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = 0 ↔
      L.weierstrassP z - a ≠ 0 := by
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  rw [ha.meromorphicOrderAt_eq]
  simpa using ha.analyticOrderAt_eq_zero

/-- Every zero away from the lattice has strictly positive meromorphic order. -/
theorem meromorphicOrderAt_weierstrassP_sub_pos_of_zero_of_notMem
    (L : PeriodPair) (a : ℂ) {z : ℂ} (hz : z ∉ L.lattice)
    (hzero : L.weierstrassP z - a = 0) :
    0 < meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z := by
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  have hne : meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z ≠ 0 := by
    intro ho
    exact ((meromorphicOrderAt_weierstrassP_sub_eq_zero_iff_of_notMem L a hz).mp ho) hzero
  exact lt_of_le_of_ne ha.meromorphicOrderAt_nonneg (Ne.symm hne)

/-- The divisor at a lattice point in the chosen domain is exactly -2. -/
theorem divisor_weierstrassP_sub_of_mem (L : PeriodPair) (a : ℂ) (U : Set ℂ)
    {z : ℂ} (hzU : z ∈ U) (hz : z ∈ L.lattice) :
    MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U z = -2 := by
  have hf : MeromorphicOn (fun w ↦ L.weierstrassP w - a) U :=
    fun x _ ↦ meromorphic_weierstrassP_sub L a x
  rw [hf.divisor_apply hzU, meromorphicOrderAt_weierstrassP_sub_of_mem L a hz]
  rfl

/-- The divisor vanishes at a non-lattice point which is not a solution. -/
theorem divisor_weierstrassP_sub_eq_zero_of_notMem_of_ne
    (L : PeriodPair) (a : ℂ) (U : Set ℂ) {z : ℂ} (hzU : z ∈ U)
    (hz : z ∉ L.lattice) (hne : L.weierstrassP z - a ≠ 0) :
    MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U z = 0 := by
  have hf : MeromorphicOn (fun w ↦ L.weierstrassP w - a) U :=
    fun x _ ↦ meromorphic_weierstrassP_sub L a x
  rw [hf.divisor_apply hzU,
    (meromorphicOrderAt_weierstrassP_sub_eq_zero_iff_of_notMem L a hz).mpr hne]
  rfl

/-- On any compact domain, all zero and pole orders have finite support. -/
theorem divisor_weierstrassP_sub_support_finite_of_compact
    (L : PeriodPair) (a : ℂ) {U : Set ℂ} (hU : IsCompact U) :
    (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U).support.Finite :=
  (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a) U).finiteSupport hU

#print axioms meromorphic_weierstrassP_sub
#print axioms meromorphicOrderAt_weierstrassP_sub_of_mem
#print axioms meromorphicOrderAt_weierstrassP_sub_ne_top
#print axioms meromorphicOrderAt_weierstrassP_sub_eq_zero_iff_of_notMem
#print axioms meromorphicOrderAt_weierstrassP_sub_pos_of_zero_of_notMem
#print axioms divisor_weierstrassP_sub_of_mem
#print axioms divisor_weierstrassP_sub_eq_zero_of_notMem_of_ne
#print axioms divisor_weierstrassP_sub_support_finite_of_compact

end
end ChernLattice.OrderBound.Library
