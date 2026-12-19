import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace EinsteinSteps.E13

/-- Components of a (not necessarily positive-definite) metric at a curve point. -/
abbrev Metric2 := Fin 2 → Fin 2 → ℝ

/-- Connection components `Γ i j l = Γ^i_{j l}`. -/
abbrev Connection2 := Fin 2 → Fin 2 → Fin 2 → ℝ

abbrev Vector2 := Fin 2 → ℝ

/-- The metric inner product in two coordinate dimensions. -/
def inner2 (g : Metric2) (ξ η : Vector2) : ℝ :=
  ∑ i, ∑ j, g i j * ξ i * η j

/-- Product-rule expansion for the derivative of `inner2 g ξ η` along a curve.
The symbol `dg` contains the ordinary coordinate derivatives of the metric. -/
def innerDerivative2 (g dg : Metric2) (ξ dξ η dη : Vector2) : ℝ :=
  ∑ i, ∑ j,
    (dg i j * ξ i * η j + g i j * dξ i * η j + g i j * ξ i * dη j)

/-- Ordinary metric compatibility along a curve with velocity `u`:
`dg_ij = (g_mj Γ^m_{ki} + g_im Γ^m_{kj}) u^k`. -/
def MetricCompatibleAlong (g dg : Metric2) (Γ : Connection2) (u : Vector2) : Prop :=
  ∀ i j, dg i j =
    ∑ k, ((∑ m, g m j * Γ m k i) + (∑ m, g i m * Γ m k j)) * u k

/-- Component form of parallel transport, `dξ^i = -Γ^i_{jl} u^j ξ^l`. -/
def ParallelAlong (Γ : Connection2) (u ξ dξ : Vector2) : Prop :=
  ∀ i, dξ i = -(∑ j, ∑ l, Γ i j l * u j * ξ l)

/-- Levi-Civita's conservation calculation, in fully expanded finite dimension two.
No positive-definiteness or signature assumption is needed. This theorem is the
algebraic derivative coefficient check, not an existence/uniqueness proof for the ODE. -/
theorem innerDerivative2_eq_zero
    (g dg : Metric2) (Γ : Connection2) (u ξ dξ η dη : Vector2)
    (hg : MetricCompatibleAlong g dg Γ u)
    (hξ : ParallelAlong Γ u ξ dξ)
    (hη : ParallelAlong Γ u η dη) :
    innerDerivative2 g dg ξ dξ η dη = 0 := by
  simp only [MetricCompatibleAlong] at hg
  simp only [ParallelAlong] at hξ hη
  simp only [innerDerivative2, hg, hξ, hη, Fin.sum_univ_two]
  ring

#print axioms EinsteinSteps.E13.innerDerivative2_eq_zero

end EinsteinSteps.E13
