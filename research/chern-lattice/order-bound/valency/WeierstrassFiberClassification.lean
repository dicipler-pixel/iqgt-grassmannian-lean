import WeierstrassSecondOrder
import AnalyticSecondOrder
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Tactic.Ring

/-!
# Fiber classification from the Weierstrass ODE

If two regular points have the same Weierstrass value and derivative, analytic
ODE uniqueness identifies their translates on the common regular domain.  The
double pole of the first translate then forces the difference of the points to
be a period.  Negating the second point handles the opposite-derivative case.
-/

namespace ChernLattice.OrderBound

open Filter Function Set Topology
open scoped Topology

noncomputable section

lemma deriv_weierstrassP_translate (L : PeriodPair) (z t : ℂ) :
    deriv (fun u ↦ L.weierstrassP (u + z)) t = L.derivWeierstrassP (t + z) := by
  rw [deriv_comp_add_const, L.deriv_weierstrassP]

lemma iteratedDeriv_two_weierstrassP_translate (L : PeriodPair) (z t : ℂ)
    (hz : t + z ∉ L.lattice) :
    iteratedDeriv 2 (fun u ↦ L.weierstrassP (u + z)) t =
      6 * L.weierstrassP (t + z) ^ 2 - L.g₂ / 2 := by
  simp only [show 2 = 1 + 1 by omega, iteratedDeriv_succ, iteratedDeriv_one,
    iteratedDeriv_zero]
  rw [show deriv (fun u ↦ L.weierstrassP (u + z)) =
      (fun u ↦ L.derivWeierstrassP (u + z)) from
    funext (deriv_weierstrassP_translate L z)]
  rw [deriv_comp_add_const, derivWeierstrassP_secondOrder L hz]

/-- Equal value and equal derivative force two regular points to differ by a
period. -/
theorem weierstrassP_sub_mem_of_eq_of_deriv_eq (L : PeriodPair) {z w : ℂ}
    (hz : z ∉ L.lattice) (hw : w ∉ L.lattice)
    (hval : L.weierstrassP z = L.weierstrassP w)
    (hder : L.derivWeierstrassP z = L.derivWeierstrassP w) :
    w - z ∈ L.lattice := by
  let F : ℂ → ℂ := fun t ↦ L.weierstrassP (t + z)
  let G : ℂ → ℂ := fun t ↦ L.weierstrassP (t + w)
  let B : Set ℂ := (fun t : ℂ ↦ t + z) ⁻¹' (L.lattice : Set ℂ) ∪
    (fun t : ℂ ↦ t + w) ⁻¹' (L.lattice : Set ℂ)
  let U : Set ℂ := Bᶜ
  have hBclosed : IsClosed B :=
    (L.isClosed_lattice.preimage (by fun_prop)).union
      (L.isClosed_lattice.preimage (by fun_prop))
  have hBcount : B.Countable := by
    letI : Countable L.lattice := countable_of_Lindelof_of_discrete
    have hBrange : B = Set.range (fun l : L.lattice ↦ (l : ℂ) - z) ∪
        Set.range (fun l : L.lattice ↦ (l : ℂ) - w) := by
      ext t
      constructor
      · intro ht
        change t + z ∈ L.lattice ∨ t + w ∈ L.lattice at ht
        rcases ht with hzt | hwt
        · exact Or.inl ⟨⟨t + z, hzt⟩, by simp⟩
        · exact Or.inr ⟨⟨t + w, hwt⟩, by simp⟩
      · intro ht
        rcases ht with ⟨l, rfl⟩ | ⟨l, rfl⟩
        · exact Or.inl (by simpa using l.2)
        · exact Or.inr (by simpa using l.2)
    rw [hBrange]
    exact (Set.countable_range _).union (Set.countable_range _)
  have hUconn : IsConnected U := by
    exact hBcount.isConnected_compl_of_one_lt_rank (by simp)
  have hzeroU : (0 : ℂ) ∈ U := by
    change 0 ∉ B
    simp [B, hz, hw]
  have hFa : AnalyticOnNhd ℂ F U := by
    intro t ht
    have hzt : t + z ∉ L.lattice := by
      intro h
      exact ht (Or.inl h)
    have hi : AnalyticAt ℂ (fun u : ℂ ↦ u + z) t := by fun_prop
    simpa only [F, Function.comp_def] using
      AnalyticAt.comp (g := L.weierstrassP) (f := fun u : ℂ ↦ u + z) (x := t)
        (L.analyticOnNhd_weierstrassP (t + z) hzt) hi
  have hGa : AnalyticOnNhd ℂ G U := by
    intro t ht
    have hwt : t + w ∉ L.lattice := by
      intro h
      exact ht (Or.inr h)
    have hi : AnalyticAt ℂ (fun u : ℂ ↦ u + w) t := by fun_prop
    simpa only [G, Function.comp_def] using
      AnalyticAt.comp (g := L.weierstrassP) (f := fun u : ℂ ↦ u + w) (x := t)
        (L.analyticOnNhd_weierstrassP (t + w) hwt) hi
  have hF2 : ∀ᶠ t in 𝓝 (0 : ℂ),
      iteratedDeriv 2 F t = 6 * F t ^ 2 + (-L.g₂ / 2) := by
    filter_upwards [hBclosed.isOpen_compl.mem_nhds hzeroU] with t ht
    have hzt : t + z ∉ L.lattice := fun h ↦ ht (Or.inl h)
    dsimp [F]
    rw [iteratedDeriv_two_weierstrassP_translate L z t hzt]
    ring
  have hG2 : ∀ᶠ t in 𝓝 (0 : ℂ),
      iteratedDeriv 2 G t = 6 * G t ^ 2 + (-L.g₂ / 2) := by
    filter_upwards [hBclosed.isOpen_compl.mem_nhds hzeroU] with t ht
    have hwt : t + w ∉ L.lattice := fun h ↦ ht (Or.inr h)
    dsimp [G]
    rw [iteratedDeriv_two_weierstrassP_translate L w t hwt]
    ring
  have hlocal : F =ᶠ[𝓝 (0 : ℂ)] G :=
    eventuallyEq_of_secondOrder_of_analyticAt (-L.g₂ / 2)
      (hFa 0 hzeroU) (hGa 0 hzeroU)
      (by simpa [F, G] using hval)
      (by simpa [F, G, deriv_weierstrassP_translate] using hder) hF2 hG2
  have heq : EqOn F G U :=
    hFa.eqOn_of_preconnected_of_eventuallyEq hGa hUconn.isPreconnected hzeroU hlocal
  have avoid (c : ℂ) : ∀ᶠ t in 𝓝[≠] (-z), t + c ∉ L.lattice := by
    have hc : ContinuousAt (fun t : ℂ ↦ t + c) (-z) := by fun_prop
    have hmem := hc.eventually (L.compl_lattice_sdiff_singleton_mem_nhds (-z + c))
    filter_upwards [hmem.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht hne
    have hne' : t ≠ -z := by simpa using hne
    intro hlattice
    apply ht
    refine ⟨hlattice, ?_⟩
    simp only [Set.mem_singleton_iff]
    intro heq
    exact hne' (add_right_cancel heq)
  have heqPole : F =ᶠ[𝓝[≠] (-z)] G := by
    filter_upwards [avoid z, avoid w] with t hzt hwt
    apply heq
    change t ∉ B
    simp only [B, Set.mem_union, Set.mem_preimage, not_or]
    exact ⟨hzt, hwt⟩
  by_contra hperiod
  have hGaPole : AnalyticAt ℂ G (-z) := by
    have hreg : -z + w ∉ L.lattice := by
      simpa [sub_eq_add_neg, add_comm] using hperiod
    have hi : AnalyticAt ℂ (fun u : ℂ ↦ u + w) (-z) := by fun_prop
    simpa only [G, Function.comp_def] using
      AnalyticAt.comp (g := L.weierstrassP) (f := fun u : ℂ ↦ u + w) (x := -z)
        (L.analyticOnNhd_weierstrassP (-z + w) hreg) hi
  have hGorder : meromorphicOrderAt G (-z) = -2 := by
    calc
      meromorphicOrderAt G (-z) = meromorphicOrderAt F (-z) :=
        (meromorphicOrderAt_congr heqPole).symm
      _ = meromorphicOrderAt L.weierstrassP ((-z) + z) := by
        change meromorphicOrderAt (L.weierstrassP ∘ (· + z)) (-z) = _
        exact meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt
      _ = -2 := by
        simp only [neg_add_cancel]
        exact L.order_weierstrassP 0 (zero_mem _)
  have hnonneg := hGaPole.meromorphicOrderAt_nonneg
  rw [hGorder] at hnonneg
  exact (not_le_of_gt (WithTop.coe_lt_coe.mpr (by norm_num : (-2 : ℤ) < 0))) hnonneg

/-- Every regular point in a given finite fiber is congruent, modulo the
lattice, to a fixed point or its negative. -/
theorem weierstrassP_eq_iff_sub_or_add_mem (L : PeriodPair) {z w : ℂ}
    (hz : z ∉ L.lattice) (hw : w ∉ L.lattice)
    (hval : L.weierstrassP z = L.weierstrassP w) :
    w - z ∈ L.lattice ∨ w + z ∈ L.lattice := by
  have hsquare : L.derivWeierstrassP z ^ 2 = L.derivWeierstrassP w ^ 2 := by
    rw [L.derivWeierstrassP_sq z hz, L.derivWeierstrassP_sq w hw, hval]
  rcases eq_or_eq_neg_of_sq_eq_sq _ _ hsquare with heq | hneg
  · exact Or.inl (weierstrassP_sub_mem_of_eq_of_deriv_eq L hz hw hval heq)
  · have hwn : -w ∉ L.lattice := by simpa using hw
    have hval' : L.weierstrassP z = L.weierstrassP (-w) := by
      rw [L.weierstrassP_neg, hval]
    have hder' : L.derivWeierstrassP z = L.derivWeierstrassP (-w) := by
      rw [L.derivWeierstrassP_neg]
      exact hneg
    have hp := weierstrassP_sub_mem_of_eq_of_deriv_eq L hz hwn hval' hder'
    right
    have hn := neg_mem hp
    convert hn using 1 <;> ring

#print axioms deriv_weierstrassP_translate
#print axioms iteratedDeriv_two_weierstrassP_translate
#print axioms weierstrassP_sub_mem_of_eq_of_deriv_eq
#print axioms weierstrassP_eq_iff_sub_or_add_mem

end
end ChernLattice.OrderBound
