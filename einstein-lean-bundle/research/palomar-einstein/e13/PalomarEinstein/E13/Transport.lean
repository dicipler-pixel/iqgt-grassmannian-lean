import Historical.E13.ParallelTransport
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.MeanValue

open scoped BigOperators
open EinsteinSteps.E13

namespace PalomarEinstein.E13

/-- Value of `dg` prescribed by along-curve metric compatibility. -/
def metricDerivativeAlong (g : Metric2) (Γ : Connection2) (u : Vector2) : Metric2 :=
  fun i j => ∑ k, ((∑ m, g m j * Γ m k i) + (∑ m, g i m * Γ m k j)) * u k

/-- Value of `dξ` prescribed by parallel transport. -/
def parallelDerivativeAlong (Γ : Connection2) (u ξ : Vector2) : Vector2 :=
  fun i => -(∑ j, ∑ l, Γ i j l * u j * ξ l)

/-- Genuine ordinary differentiation of the two-dimensional inner product at one
parameter value. Pointwise `HasDerivAt` hypotheses supply the product rule; the
compatibility and transport equations determine all derivative values. -/
theorem hasDerivAt_inner2_zero
    (g : ℝ → Metric2) (Γ : ℝ → Connection2) (u : ℝ → Vector2)
    (ξ η : ℝ → Vector2) (s : ℝ)
    (hg : ∀ i j, HasDerivAt (fun r => g r i j)
      (metricDerivativeAlong (g s) (Γ s) (u s) i j) s)
    (hξ : ∀ i, HasDerivAt (fun r => ξ r i)
      (parallelDerivativeAlong (Γ s) (u s) (ξ s) i) s)
    (hη : ∀ i, HasDerivAt (fun r => η r i)
      (parallelDerivativeAlong (Γ s) (u s) (η s) i) s) :
    HasDerivAt (fun r => inner2 (g r) (ξ r) (η r)) 0 s := by
  have hterm (i j : Fin 2) : HasDerivAt
      (fun r => g r i j * ξ r i * η r j)
      (metricDerivativeAlong (g s) (Γ s) (u s) i j * ξ s i * η s j +
        g s i j * parallelDerivativeAlong (Γ s) (u s) (ξ s) i * η s j +
        g s i j * ξ s i * parallelDerivativeAlong (Γ s) (u s) (η s) j) s := by
    convert ((hg i j).mul (hξ i)).mul (hη j) using 1
    all_goals simp only [Pi.mul_apply]
    all_goals ring
  have hsum : HasDerivAt (fun r => ∑ i, ∑ j, g r i j * ξ r i * η r j)
      (∑ i, ∑ j,
        (metricDerivativeAlong (g s) (Γ s) (u s) i j * ξ s i * η s j +
          g s i j * parallelDerivativeAlong (Γ s) (u s) (ξ s) i * η s j +
          g s i j * ξ s i * parallelDerivativeAlong (Γ s) (u s) (η s) j)) s := by
    apply HasDerivAt.fun_sum
    intro i _
    apply HasDerivAt.fun_sum
    intro j _
    exact hterm i j
  have hz : innerDerivative2 (g s) (metricDerivativeAlong (g s) (Γ s) (u s))
      (ξ s) (parallelDerivativeAlong (Γ s) (u s) (ξ s))
      (η s) (parallelDerivativeAlong (Γ s) (u s) (η s)) = 0 := by
    apply innerDerivative2_eq_zero
    · intro i j
      rfl
    · intro i
      rfl
    · intro i
      rfl
  rw [← hz]
  exact hsum

/-- On the whole real parameter interval, genuinely differentiable parallel
transport conserves the metric inner product. This does not assert existence or
uniqueness of solutions to the component transport equations. -/
theorem inner2_constant_of_parallelTransport
    (g : ℝ → Metric2) (Γ : ℝ → Connection2) (u : ℝ → Vector2)
    (ξ η : ℝ → Vector2)
    (hg : ∀ t i j, HasDerivAt (fun r => g r i j)
      (metricDerivativeAlong (g t) (Γ t) (u t) i j) t)
    (hξ : ∀ t i, HasDerivAt (fun r => ξ r i)
      (parallelDerivativeAlong (Γ t) (u t) (ξ t) i) t)
    (hη : ∀ t i, HasDerivAt (fun r => η r i)
      (parallelDerivativeAlong (Γ t) (u t) (η t) i) t)
    (a b : ℝ) :
    inner2 (g a) (ξ a) (η a) = inner2 (g b) (ξ b) (η b) := by
  apply is_const_of_deriv_eq_zero
      (f := fun r => inner2 (g r) (ξ r) (η r)) _ _ a b
  · intro t
    exact (hasDerivAt_inner2_zero g Γ u ξ η t
      (fun i j => hg t i j) (fun i => hξ t i) (fun i => hη t i)).differentiableAt
  · intro t
    exact (hasDerivAt_inner2_zero g Γ u ξ η t
      (fun i j => hg t i j) (fun i => hξ t i) (fun i => hη t i)).deriv

/-- The squared transported norm is a special case, without a positivity or
nondegeneracy assertion. -/
theorem inner2_self_constant_of_parallelTransport
    (g : ℝ → Metric2) (Γ : ℝ → Connection2) (u : ℝ → Vector2)
    (ξ : ℝ → Vector2)
    (hg : ∀ t i j, HasDerivAt (fun r => g r i j)
      (metricDerivativeAlong (g t) (Γ t) (u t) i j) t)
    (hξ : ∀ t i, HasDerivAt (fun r => ξ r i)
      (parallelDerivativeAlong (Γ t) (u t) (ξ t) i) t)
    (a b : ℝ) :
    inner2 (g a) (ξ a) (ξ a) = inner2 (g b) (ξ b) (ξ b) := by
  exact inner2_constant_of_parallelTransport g Γ u ξ ξ hg hξ hξ a b

#print axioms EinsteinSteps.E13.innerDerivative2_eq_zero
#print axioms PalomarEinstein.E13.hasDerivAt_inner2_zero
#print axioms PalomarEinstein.E13.inner2_constant_of_parallelTransport
#print axioms PalomarEinstein.E13.inner2_self_constant_of_parallelTransport

end PalomarEinstein.E13
