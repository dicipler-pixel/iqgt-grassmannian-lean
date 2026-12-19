import WeierstrassFiberClassification
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Meromorphic.Order

/-!
# Local and counted multiplicity bounds for Weierstrass fibers

A zero of `℘ - a` of order at least three would give the same value, first
derivative and second derivative as a constant solution of `f'' = 6f² - g₂/2`.
Analytic ODE uniqueness would then make `℘` locally constant.  Thus every
regular-point order is at most two, and it is exactly one at a nonzero derivative.
-/

namespace ChernLattice.OrderBound

open Filter Function Set Topology
open scoped Topology

noncomputable section

/-- No finite-level zero of a translate of `℘` has order three or more. -/
theorem not_three_le_analyticOrderAt_weierstrassP_sub (L : PeriodPair)
    {z : ℂ} (hz : z ∉ L.lattice) (a : ℂ) :
    ¬ (3 : ℕ∞) ≤ analyticOrderAt (fun w ↦ L.weierstrassP w - a) z := by
  intro hge
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  have hjet := (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero ha).mp hge
  have hval : L.weierstrassP z = a := by
    have h := hjet 0 (by norm_num)
    exact sub_eq_zero.mp (by simpa [iteratedDeriv_zero] using h)
  have hd : L.derivWeierstrassP z = 0 := by
    simpa [iteratedDeriv_one, L.deriv_weierstrassP] using hjet 1 (by norm_num)
  have hd2 : deriv L.derivWeierstrassP z = 0 := by
    have h := hjet 2 (by norm_num)
    simp only [show 2 = 1 + 1 by norm_num, iteratedDeriv_succ, iteratedDeriv_one,
      iteratedDeriv_zero] at h
    simpa [L.deriv_weierstrassP] using h
  have hsecond : 0 = 6 * a ^ 2 - L.g₂ / 2 := by
    rw [derivWeierstrassP_secondOrder L hz, hval] at hd2
    exact hd2.symm
  let F : ℂ → ℂ := fun t ↦ L.weierstrassP (t + z)
  have hi : AnalyticAt ℂ (fun t : ℂ ↦ t + z) 0 := by fun_prop
  have hFa : AnalyticAt ℂ F 0 := by
    simpa only [F, Function.comp_def] using
      AnalyticAt.comp (g := L.weierstrassP) (f := fun t : ℂ ↦ t + z) (x := 0)
        (L.analyticOnNhd_weierstrassP (0 + z) (by simpa using hz)) hi
  have hreg : ∀ᶠ t in 𝓝 (0 : ℂ), t + z ∉ L.lattice := by
    have hc0 : Tendsto (fun t : ℂ ↦ t + z) (𝓝 0) (𝓝 (0 + z)) := by
      exact (by fun_prop : ContinuousAt (fun t : ℂ ↦ t + z) 0)
    have hc : Tendsto (fun t : ℂ ↦ t + z) (𝓝 0) (𝓝 z) := by
      simpa only [zero_add] using hc0
    exact hc.eventually (L.isClosed_lattice.isOpen_compl.mem_nhds hz)
  have hF2 : ∀ᶠ t in 𝓝 (0 : ℂ),
      iteratedDeriv 2 F t = 6 * F t ^ 2 + (-L.g₂ / 2) := by
    filter_upwards [hreg] with t ht
    dsimp [F]
    rw [iteratedDeriv_two_weierstrassP_translate L z t ht]
    ring
  have hC2 : ∀ᶠ t in 𝓝 (0 : ℂ), iteratedDeriv 2 (fun _ : ℂ ↦ a) t =
      6 * a ^ 2 + (-L.g₂ / 2) := by
    apply Filter.Eventually.of_forall
    intro t
    calc
      iteratedDeriv 2 (fun _ : ℂ ↦ a) t = 0 := by simp [iteratedDeriv_succ]
      _ = 6 * a ^ 2 - L.g₂ / 2 := hsecond
      _ = 6 * a ^ 2 + (-L.g₂ / 2) := by ring
  have hlocal : F =ᶠ[𝓝 (0 : ℂ)] (fun _ ↦ a) :=
    eventuallyEq_of_secondOrder_of_analyticAt (-L.g₂ / 2) hFa analyticAt_const
      (by simpa [F] using hval)
      (by simpa [F, deriv_weierstrassP_translate, hd]) hF2 hC2
  have hc0 : Tendsto (fun w : ℂ ↦ w - z) (𝓝 z) (𝓝 (z - z)) := by
    exact (by fun_prop : ContinuousAt (fun w : ℂ ↦ w - z) z)
  have hc : Tendsto (fun w : ℂ ↦ w - z) (𝓝 z) (𝓝 0) := by
    simpa only [sub_self] using hc0
  have hev := hc.eventually hlocal
  apply ChernLattice.Global.weierstrassP_not_eventually_const L hz
  filter_upwards [hev] with w hw
  dsimp [F] at hw
  simpa only [sub_add_cancel, hval] using hw

/-- At every regular point, the meromorphic order of `℘ - a` is at most two.
The order has its library type `WithTop ℤ`; no finite-order premise is hidden. -/
theorem meromorphicOrderAt_weierstrassP_sub_le_two (L : PeriodPair)
    {z : ℂ} (hz : z ∉ L.lattice) (a : ℂ) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z ≤ 2 := by
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  have hnot := not_three_le_analyticOrderAt_weierstrassP_sub L hz a
  rw [ha.meromorphicOrderAt_eq]
  cases hn : analyticOrderAt (fun w ↦ L.weierstrassP w - a) z with
  | top => simp [hn] at hnot
  | coe n =>
      rw [ENat.map_natCast]
      have hn2 : n ≤ 2 := by
        by_contra h
        apply hnot
        rw [hn]
        exact_mod_cast (by omega : 3 ≤ n)
      exact WithTop.coe_le_coe.mpr (by exact_mod_cast hn2)

/-- At a zero with nonzero derivative, the meromorphic order is exactly one. -/
theorem meromorphicOrderAt_weierstrassP_sub_eq_one_of_deriv_ne_zero
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice) {a : ℂ}
    (hzero : L.weierstrassP z - a = 0) (hd : L.derivWeierstrassP z ≠ 0) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = 1 := by
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  have hd' : deriv (fun w ↦ L.weierstrassP w - a) z ≠ 0 := by
    simpa [L.deriv_weierstrassP] using hd
  rw [ha.meromorphicOrderAt_eq,
    ha.analyticOrderAt_eq_one_of_zero_deriv_ne_zero hzero hd']
  simp

/-- At a zero of `℘ - a`, the order is one or two. -/
theorem meromorphicOrderAt_weierstrassP_sub_eq_one_or_two
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice) {a : ℂ}
    (hzero : L.weierstrassP z - a = 0) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = 1 ∨
      meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = 2 := by
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  have h1an : (1 : ℕ∞) ≤ analyticOrderAt (fun w ↦ L.weierstrassP w - a) z := by
    apply (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero ha).mpr
    intro i hi
    have : i = 0 := by omega
    subst i
    simpa [iteratedDeriv_zero] using hzero
  have hpos : 0 < meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z := by
    rw [ha.meromorphicOrderAt_eq]
    cases hn : analyticOrderAt (fun w ↦ L.weierstrassP w - a) z with
    | top => simp
    | coe n =>
        rw [ENat.map_natCast]
        have hnpos : 0 < n := by
          have h := h1an
          rw [hn] at h
          exact_mod_cast h
        exact WithTop.coe_lt_coe.mpr (by exact_mod_cast hnpos)
  have hle := meromorphicOrderAt_weierstrassP_sub_le_two L hz a
  cases ho : meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z with
  | top => simp [ho] at hle
  | coe n =>
      have hnpos : 0 < n := by
        rw [ho] at hpos
        exact WithTop.coe_lt_coe.mp hpos
      have hnle : n ≤ 2 := by
        rw [ho] at hle
        exact WithTop.coe_le_coe.mp hle
      have hn : n = 1 ∨ n = 2 := by omega
      rcases hn with rfl | rfl
      · exact Or.inl (by simpa using ho)
      · exact Or.inr (by simpa using ho)

#print axioms not_three_le_analyticOrderAt_weierstrassP_sub
#print axioms meromorphicOrderAt_weierstrassP_sub_le_two
#print axioms meromorphicOrderAt_weierstrassP_sub_eq_one_of_deriv_ne_zero
#print axioms meromorphicOrderAt_weierstrassP_sub_eq_one_or_two

end
end ChernLattice.OrderBound
