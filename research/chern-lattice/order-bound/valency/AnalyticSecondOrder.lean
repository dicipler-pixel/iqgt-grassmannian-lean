import Mathlib.Analysis.ODE.ExistUnique
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Positivity

/-!
# Uniqueness for analytic second-order scalar equations

The ODE library uses real time.  We apply it to the real restrictions of the
complex-analytic trajectories, and then use the isolated-zero theorem to pass
from equality on a real sequence to equality on a complex neighborhood.
-/

namespace ChernLattice.OrderBound

open Filter Function Set Topology
open scoped Topology

noncomputable section

/-- Two analytic solutions of `f'' = 6 f² + c` with the same value and first
derivative at zero agree on a complex neighborhood of zero. -/
theorem eventuallyEq_of_secondOrder_of_analyticAt
    {f g : ℂ → ℂ} (c : ℂ)
    (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0)
    (h0 : f 0 = g 0) (h1 : deriv f 0 = deriv g 0)
    (hf2 : ∀ᶠ z in 𝓝 (0 : ℂ), iteratedDeriv 2 f z = 6 * f z ^ 2 + c)
    (hg2 : ∀ᶠ z in 𝓝 (0 : ℂ), iteratedDeriv 2 g z = 6 * g z ^ 2 + c) :
    f =ᶠ[𝓝 (0 : ℂ)] g := by
  let V : ℝ → (ℂ × ℂ) → (ℂ × ℂ) := fun _ p ↦ (p.2, 6 * p.1 ^ 2 + c)
  let Tj : (ℂ → ℂ) → ℝ → (ℂ × ℂ) := fun f t ↦ (f (t : ℂ), deriv f (t : ℂ))
  have hV : ContDiffAt ℝ 1 (V 0) (f 0, deriv f 0) := by
    dsimp [V]
    fun_prop
  obtain ⟨K, T, hT, hKT⟩ := hV.exists_lipschitzOnWith
  have htime : ∀ᶠ t : ℝ in 𝓝 0, LipschitzOnWith K (V t) T :=
    Filter.Eventually.of_forall (fun t ↦ by simpa [V] using hKT)
  have hrealOfReal : ContinuousAt (fun t : ℝ ↦ (t : ℂ)) 0 := by
    simpa using Complex.continuous_ofReal.continuousAt (x := (0 : ℝ))
  have htraj (f : ℂ → ℂ) (hf : AnalyticAt ℂ f 0)
      (hf2 : ∀ᶠ z in 𝓝 (0 : ℂ), iteratedDeriv 2 f z = 6 * f z ^ 2 + c) :
      ∀ᶠ t : ℝ in 𝓝 0, HasDerivAt (Tj f) (V t (Tj f t)) t := by
    have ha : ∀ᶠ t : ℝ in 𝓝 0, AnalyticAt ℂ f (t : ℂ) := by
      simpa using hrealOfReal.eventually hf.eventually_analyticAt
    have ho : ∀ᶠ t : ℝ in 𝓝 0, iteratedDeriv 2 f (t : ℂ) = 6 * f (t : ℂ) ^ 2 + c := by
      simpa using hrealOfReal.eventually hf2
    filter_upwards [ha, ho] with t hft hot
    have hd1 : HasDerivAt (fun y : ℝ ↦ f (y : ℂ)) (deriv f (t : ℂ)) t :=
      hft.differentiableAt.hasDerivAt.comp_ofReal
    have hd2 : HasDerivAt (fun y : ℝ ↦ deriv f (y : ℂ))
        (iteratedDeriv 2 f (t : ℂ)) t := by
      simpa [iteratedDeriv_succ] using hft.deriv.differentiableAt.hasDerivAt.comp_ofReal
    simpa only [Tj, V, hot] using hd1.prodMk hd2
  have hFmem : ∀ᶠ t : ℝ in 𝓝 0, Tj f t ∈ T := by
    have hcf : ContinuousAt (fun t : ℝ ↦ f (t : ℂ)) 0 := by
      simpa [Function.comp_def] using hf.continuousAt.comp_of_eq hrealOfReal (by simp)
    have hcdf : ContinuousAt (fun t : ℝ ↦ deriv f (t : ℂ)) 0 := by
      simpa [Function.comp_def] using hf.deriv.continuousAt.comp_of_eq hrealOfReal (by simp)
    have hc : ContinuousAt (Tj f) 0 := hcf.prodMk hcdf
    apply hc.eventually
    have hcenter : Tj f 0 = (f 0, deriv f 0) := by simp [Tj]
    rw [hcenter]
    exact hT
  have hF : ∀ᶠ t : ℝ in 𝓝 0,
      HasDerivAt (Tj f) (V t (Tj f t)) t ∧ Tj f t ∈ T :=
    (htraj f hf hf2).and hFmem
  have hG : ∀ᶠ t : ℝ in 𝓝 0,
      HasDerivAt (Tj g) (V t (Tj g t)) t ∧ Tj g t ∈ T := by
    apply (htraj g hg hg2).and
    have hcg : ContinuousAt (fun t : ℝ ↦ g (t : ℂ)) 0 := by
      simpa [Function.comp_def] using hg.continuousAt.comp_of_eq hrealOfReal (by simp)
    have hcdg : ContinuousAt (fun t : ℝ ↦ deriv g (t : ℂ)) 0 := by
      simpa [Function.comp_def] using hg.deriv.continuousAt.comp_of_eq hrealOfReal (by simp)
    have hc : ContinuousAt (Tj g) 0 := hcg.prodMk hcdg
    apply hc.eventually
    have hcenter : Tj g 0 = (f 0, deriv f 0) := by simp [Tj, h0, h1]
    rw [hcenter]
    exact hT
  have hFG : Tj f 0 = Tj g 0 := by
    simp only [Tj, Complex.ofReal_zero, h0, h1]
  have heq := ODE_solution_unique_of_eventually htime hF hG hFG
  have heq1 : ∀ᶠ t : ℝ in 𝓝 0, f (t : ℂ) = g (t : ℂ) :=
    heq.mono (fun _ ht ↦ congrArg Prod.fst ht)
  let u : ℕ → ℝ := fun n ↦ 1 / ((n : ℝ) + 1)
  have hu : Tendsto u atTop (𝓝 0) := by
    simpa [u] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have huC : Tendsto (fun n ↦ (u n : ℂ)) atTop (𝓝 0) :=
    Complex.continuous_ofReal.continuousAt.tendsto.comp hu
  have huNE : Tendsto (fun n ↦ (u n : ℂ)) atTop (𝓝[≠] (0 : ℂ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨huC, Filter.Eventually.of_forall (fun n ↦ ?_)⟩
    simp only [Set.mem_compl_iff, Set.mem_singleton_iff, Complex.ofReal_eq_zero]
    exact ne_of_gt (by positivity : 0 < u n)
  have heqSeq : ∀ᶠ n in atTop, f (u n : ℂ) = g (u n : ℂ) := hu.eventually heq1
  have hfreq : ∃ᶠ z in 𝓝[≠] (0 : ℂ), f z = g z :=
    huNE.frequently heqSeq.frequently
  exact (hf.frequently_eq_iff_eventually_eq hg).mp hfreq

#print axioms eventuallyEq_of_secondOrder_of_analyticAt

end
end ChernLattice.OrderBound
