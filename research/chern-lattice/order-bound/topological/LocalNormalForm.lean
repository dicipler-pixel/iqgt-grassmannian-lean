import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.FieldTheory.Separable
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Local normal form at a finite-order analytic zero

No global valency assumption is made.  The main construction extracts an
analytic `n`-th root of the nonvanishing factor in the analytic-order API.
-/

namespace OrderBound

open Filter Function Set Topology Polynomial
open scoped Topology

noncomputable section

/-- The normalized nonvanishing factor has an analytic `n`-th root near `x`. -/
lemma exists_analytic_pow_eq_div {f : ℂ → ℂ} {x : ℂ} {n : ℕ}
    (hf : AnalyticAt ℂ f x) (hfx : f x ≠ 0) (hn : n ≠ 0) :
    ∃ r : ℂ → ℂ, AnalyticAt ℂ r x ∧ r x = 1 ∧
      ∀ᶠ z in 𝓝 x, r z ^ n = f z / f x := by
  let c := f x
  let r : ℂ → ℂ := fun z ↦ Complex.exp (Complex.log (f z / c) / n)
  have hc : c ≠ 0 := hfx
  have hdiv : AnalyticAt ℂ (fun z ↦ f z / c) x := hf.div_const
  have hval : f x / c = 1 := div_self hc
  have hr : AnalyticAt ℂ r x := by
    apply AnalyticAt.cexp
    apply AnalyticAt.div_const
    apply hdiv.clog
    rw [hval]
    exact Complex.one_mem_slitPlane
  refine ⟨r, hr, ?_, ?_⟩
  · simp [r, c, hval]
  · have hnz : ∀ᶠ z in 𝓝 x, f z ≠ 0 := hf.continuousAt.eventually_ne hfx
    filter_upwards [hnz] with z hz
    rw [← Complex.exp_nat_mul]
    have hneq : f z / c ≠ 0 := div_ne_zero hz hc
    rw [show (n : ℂ) * (Complex.log (f z / c) / (n : ℂ)) =
      Complex.log (f z / c) by field_simp]
    exact Complex.exp_log hneq

/-- An analytic zero of finite order `n > 0` has, locally, the form
`f z = c * Φ z ^ n` with `Φ x = 0`, `Φ' x = 1` and `Φ` analytic. -/
lemma exists_local_normal_form {f : ℂ → ℂ} {x : ℂ} {n : ℕ}
    (hf : AnalyticAt ℂ f x) (hn : n ≠ 0) (ho : analyticOrderAt f x = n) :
    ∃ Φ : ℂ → ℂ, ∃ c : ℂ,
      AnalyticAt ℂ Φ x ∧ c ≠ 0 ∧ Φ x = 0 ∧ deriv Φ x = 1 ∧
      ∀ᶠ z in 𝓝 x, f z = c * Φ z ^ n := by
  obtain ⟨g, hg, hgx, hfg⟩ := hf.analyticOrderAt_eq_natCast.mp ho
  obtain ⟨r, hr, hrx, hrpow⟩ := exists_analytic_pow_eq_div hg hgx hn
  let Φ : ℂ → ℂ := (fun z ↦ z - x) * r
  have hΦ : AnalyticAt ℂ Φ x := (analyticAt_id.sub analyticAt_const).mul hr
  have hΦx : Φ x = 0 := by simp [Φ]
  have hd : deriv Φ x = 1 := by
    have hdx : HasDerivAt (fun z : ℂ ↦ z - x) 1 x := by
      simpa using (hasDerivAt_id x).sub_const x
    have hmul := hdx.mul hr.differentiableAt.hasDerivAt
    simpa [Φ, hrx] using hmul.deriv
  refine ⟨Φ, g x, hΦ, hgx, hΦx, hd, ?_⟩
  filter_upwards [hfg, hrpow] with z hz hrz
  rw [hz]
  change (z - x) ^ n • g z = g x * ((z - x) * r z) ^ n
  rw [mul_pow, hrz]
  simp only [smul_eq_mul]
  field_simp

end
end OrderBound

#print axioms OrderBound.exists_analytic_pow_eq_div
#print axioms OrderBound.exists_local_normal_form

namespace OrderBound

open Filter Function Set Topology Polynomial
open scoped Topology

noncomputable section

/-- All solutions of `z ^ n = a` tend uniformly to zero as `a` tends to zero. -/
lemma eventually_forall_pow_mem_nhds {n : ℕ} (hn : n ≠ 0) {V : Set ℂ}
    (hV : V ∈ 𝓝 0) : ∀ᶠ a in 𝓝 0, ∀ z : ℂ, z ^ n = a → z ∈ V := by
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.mp hV
  let r : ℝ := min (ε / 2) 1
  have hr : 0 < r := lt_min (by positivity) zero_lt_one
  have hrε : r < ε := by
    calc r ≤ ε / 2 := min_le_left _ _
      _ < ε := by linarith
  have hr1 : r ≤ 1 := min_le_right _ _
  have hrpow : 0 < r ^ n := pow_pos hr n
  filter_upwards [Metric.ball_mem_nhds (0 : ℂ) hrpow] with a ha z hz
  apply hεV
  rw [Metric.mem_ball, dist_zero_right] at ha ⊢
  by_contra! hzr
  have hrz : r ≤ ‖z‖ := (le_of_lt hrε).trans hzr
  have hp : r ^ n ≤ ‖z‖ ^ n := by gcongr
  have hnz : ‖a‖ < r ^ n := ha
  rw [← hz, norm_pow] at hnz
  exact (not_lt_of_ge hp) hnz

/-- Over `ℂ`, the set of nonzero `n`-th roots has exactly `n` elements. -/
lemma card_nthRootsFinset_of_ne_zero {n : ℕ} (hn : n ≠ 0) {a : ℂ} (ha : a ≠ 0) :
    (nthRootsFinset n a).card = n := by
  classical
  have hnc : (n : ℂ) ≠ 0 := by exact_mod_cast hn
  have hsep : (X ^ n - C a : ℂ[X]).Separable := separable_X_pow_sub_C a hnc ha
  rw [nthRootsFinset_def, nthRoots, Multiset.toFinset_card_of_nodup (nodup_roots hsep)]
  conv_rhs => rw [← natDegree_X_pow_sub_C (R := ℂ) (n := n) (r := a)]
  exact (IsAlgClosed.splits (k := ℂ) (X ^ n - C a : ℂ[X])).natDegree_eq_card_roots.symm

end
end OrderBound

#print axioms OrderBound.eventually_forall_pow_mem_nhds
#print axioms OrderBound.card_nthRootsFinset_of_ne_zero

namespace OrderBound

open Filter Function Set Topology Polynomial
open scoped Topology

noncomputable section

/-- Exact local root count at an analytic zero of order `n > 0`: after fixing
an adequate source neighborhood, all sufficiently small nonzero target values
have precisely `n` roots there, all accounted for by the displayed finite set. -/
lemma exists_eventually_exact_pow_preimages_within {f : ℂ → ℂ} {x : ℂ} {n : ℕ}
    (hf : AnalyticAt ℂ f x) (hn : n ≠ 0) (ho : analyticOrderAt f x = n)
    {T : Set ℂ} (hT : T ∈ 𝓝 x) :
    ∃ S : Set ℂ, S ∈ 𝓝 x ∧ S ⊆ T ∧
      ∀ᶠ b in 𝓝[≠] (0 : ℂ), ∃ R : Finset ℂ, R.card = n ∧
        (∀ z ∈ R, z ∈ S ∧ f z = b) ∧
        (∀ z, z ∈ S → f z = b → z ∈ R) := by
  classical
  obtain ⟨Φ, c, hΦ, hc, hΦx, hd, hfn⟩ := exists_local_normal_form hf hn ho
  have hΦd : HasStrictDerivAt Φ 1 x := by
    rw [← hd]
    exact hΦ.hasStrictDerivAt
  let ψ : ℂ → ℂ := hΦd.localInverse Φ 1 x one_ne_zero
  have hleft : ∀ᶠ z in 𝓝 x, ψ (Φ z) = z :=
    HasStrictDerivAt.eventually_left_inverse ..
  have hr0 : ∀ᶠ y in 𝓝 (0 : ℂ), Φ (ψ y) = y := by
    rw [← hΦx]
    exact HasStrictDerivAt.eventually_right_inverse ..
  have hψx : ψ 0 = x := by
    rw [← hΦx]
    exact HasStrictFDerivAt.localInverse_apply_image ..
  have hψcont : ContinuousAt ψ 0 := by
    rw [← hΦx]
    exact (hΦd.hasStrictFDerivAt_equiv one_ne_zero).localInverse_continuousAt
  let S : Set ℂ := {z | f z = c * Φ z ^ n ∧ ψ (Φ z) = z} ∩ T
  have hS : S ∈ 𝓝 x := inter_mem (hfn.and hleft) hT
  let V : Set ℂ := {y | Φ (ψ y) = y ∧ ψ y ∈ S}
  have hSψ : S ∈ 𝓝 (ψ 0) := hψx.symm ▸ hS
  have hV : V ∈ 𝓝 (0 : ℂ) := hr0.and (hψcont.eventually hSψ)
  have hnorm : Tendsto (fun b : ℂ ↦ b / c) (𝓝[≠] (0 : ℂ)) (𝓝 0) := by
    have hcont : ContinuousAt (fun b : ℂ ↦ b / c) 0 := continuousAt_id.div_const c
    simpa using hcont.tendsto.mono_left nhdsWithin_le_nhds
  have hnear := hnorm.eventually (eventually_forall_pow_mem_nhds hn hV)
  refine ⟨S, hS, inter_subset_right, ?_⟩
  filter_upwards [hnear, self_mem_nhdsWithin] with b hbroot hb
  have hb0 : b ≠ 0 := by simpa using hb
  have hbc : b / c ≠ 0 := div_ne_zero hb0 hc
  let Q : Finset ℂ := nthRootsFinset n (b / c)
  let R : Finset ℂ := Q.image ψ
  have hnpos : 0 < n := Nat.pos_of_ne_zero hn
  have hpow {u : ℂ} (hu : u ∈ Q) : u ^ n = b / c :=
    (mem_nthRootsFinset hnpos (b / c)).mp hu
  have hψinj : Set.InjOn ψ Q := by
    intro u hu v hv huv
    have huV := hbroot u (hpow hu)
    have hvV := hbroot v (hpow hv)
    rw [← huV.1, ← hvV.1, huv]
  have hcard : R.card = n := by
    change (Q.image ψ).card = n
    rw [Finset.card_image_iff.mpr hψinj]
    exact card_nthRootsFinset_of_ne_zero hn hbc
  refine ⟨R, hcard, ?_, ?_⟩
  · intro z hz
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hz
    have huV := hbroot u (hpow hu)
    refine ⟨huV.2, ?_⟩
    rw [huV.2.1.1, huV.1, hpow hu]
    field_simp
  · intro z hzS hfz
    have hΦpow : Φ z ^ n = b / c := by
      apply (eq_div_iff hc).2
      rw [mul_comm, ← hzS.1.1, hfz]
    apply Finset.mem_image.mpr
    exact ⟨Φ z, (mem_nthRootsFinset hnpos (b / c)).2 hΦpow, hzS.1.2⟩

/-- The unrestricted-source form of the exact local root count. -/
lemma exists_eventually_exact_pow_preimages {f : ℂ → ℂ} {x : ℂ} {n : ℕ}
    (hf : AnalyticAt ℂ f x) (hn : n ≠ 0) (ho : analyticOrderAt f x = n) :
    ∃ S : Set ℂ, S ∈ 𝓝 x ∧
      ∀ᶠ b in 𝓝[≠] (0 : ℂ), ∃ R : Finset ℂ, R.card = n ∧
        (∀ z ∈ R, z ∈ S ∧ f z = b) ∧
        (∀ z, z ∈ S → f z = b → z ∈ R) := by
  obtain ⟨S, hS, _, h⟩ :=
    exists_eventually_exact_pow_preimages_within hf hn ho (T := Set.univ) univ_mem
  exact ⟨S, hS, h⟩

end
end OrderBound

#print axioms OrderBound.exists_eventually_exact_pow_preimages_within
#print axioms OrderBound.exists_eventually_exact_pow_preimages
