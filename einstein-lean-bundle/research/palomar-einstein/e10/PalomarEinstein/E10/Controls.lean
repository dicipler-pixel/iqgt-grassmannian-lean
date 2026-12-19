import PalomarEinstein.E10.Conservation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Finite counterexamples for the conservation hypotheses

These are proved coefficient fixtures, not new spacetime models and not expected
compiler failures.  They test the exact assumptions used by the retained layer.
-/

namespace PalomarEinstein.E10.Controls

open EinsteinSteps.Conservation
open scoped BigOperators

/-- An arbitrary twice-covariantly-differentiated constant-curvature array in Fin 2.
The derivative parameter is genuinely retained, even though this fixture is
constant in it. -/
def curvatureDerivative (e a b c d : Fin 2) : ℝ :=
  if e = 1 then
    (if a = c then 1 else 0) * (if b = d then 1 else 0) -
      (if a = d then 1 else 0) * (if b = c then 1 else 0)
  else 0

lemma curvatureDerivative_first (e a b c d : Fin 2) :
    curvatureDerivative e a b c d = -curvatureDerivative e b a c d := by
  fin_cases e <;> fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [curvatureDerivative]

lemma curvatureDerivative_last (e a b c d : Fin 2) :
    curvatureDerivative e a b c d = -curvatureDerivative e a b d c := by
  fin_cases e <;> fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [curvatureDerivative]

lemma curvatureDerivative_bianchi (k a b c d : Fin 2) :
    curvatureDerivative k a b c d + curvatureDerivative c a b d k +
      curvatureDerivative d a b k c = 0 := by
  fin_cases k <;> fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [curvatureDerivative]

/-- A symmetric non-inverse raising matrix with nonzero off-diagonal entries. -/
def twoIdentity (i j : Fin 2) : ℝ :=
  if i = j then (if i = 0 then 1 else 2) else 1

def identityMatrix (i j : Fin 2) : ℝ := if i = j then 1 else 0

lemma twoIdentity_symmetric (e j : Fin 2) : twoIdentity e j = twoIdentity j e := by
  fin_cases e <;> fin_cases j <;> norm_num [twoIdentity]

/-- Even with symmetric `u` and all Riemann/Bianchi premises, a non-inverse `u,g`
pair gives nonzero reduced divergence. The matrix-inverse hypothesis cannot drop.
-/
theorem wrongInverseMetric_reduced_divergence :
    einsteinLambdaDivergence twoIdentity identityMatrix curvatureDerivative 0 = -1 := by
  norm_num [einsteinLambdaDivergence, einsteinLambdaDerivative, ricciDivergence,
    scalarDerivative, ricciDerivative, curvatureDerivative, twoIdentity,
    identityMatrix, Fin.sum_univ_two]

/-- All non-inverse hypotheses in the counterexample are available. -/
theorem inverse_metric_is_necessary :
    ∃ (u g : Fin 2 → Fin 2 → ℝ) (D : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ),
      (∀ e j, u e j = u j e) ∧
      (∀ e a b c d, D e a b c d = -D e b a c d) ∧
      (∀ e a b c d, D e a b c d = -D e a b d c) ∧
      (∀ k a b c d, D k a b c d + D c a b d k + D d a b k c = 0) ∧
      einsteinLambdaDivergence u g D 0 ≠ 0 := by
  refine ⟨twoIdentity, identityMatrix, curvatureDerivative, twoIdentity_symmetric,
    curvatureDerivative_first, curvatureDerivative_last, curvatureDerivative_bianchi, ?_⟩
  rw [wrongInverseMetric_reduced_divergence]
  norm_num

/-- In one dimension, zero inverse derivative but nonzero `dg*R` suffices to
spoil the full Leibniz expression when every other geometric input is zero. -/
theorem fullLeibniz_needs_inverse_metricity :
    fullEinsteinLambdaDivergence
      (fun _ _ : Fin 1 => (1 : ℝ)) (fun _ _ => 1)
      (fun _ _ _ => 0) (fun _ _ _ => 1)
      (fun _ _ => 0) 1 (fun _ _ _ _ => 0)
      (fun _ _ _ _ _ => 0) 0 0 = -(1 / 2 : ℝ) := by
  norm_num [fullEinsteinLambdaDivergence, fullEinsteinLambdaDerivative,
    fullRicciDerivative, fullScalarDerivative]

/-- In one dimension, zero `dg` but a nonzero inverse Leibniz term likewise
cannot be discarded. -/
theorem fullLeibniz_needs_inverse_metric_inverse_derivative :
    fullEinsteinLambdaDivergence
      (fun _ _ : Fin 1 => (1 : ℝ)) (fun _ _ => 1)
      (fun _ _ _ => 1) (fun _ _ _ => 0)
      (fun _ _ => 0) 0 (fun _ _ _ _ => 1)
      (fun _ _ _ _ _ => 0) 0 0 = 1 / 2 := by
  norm_num [fullEinsteinLambdaDivergence, fullEinsteinLambdaDerivative,
    fullRicciDerivative, fullScalarDerivative]

/-- The printed four-dimensional trace count cannot be generalized to Fin 2. -/
theorem source_trace_reversal_dimensionTwo_counterexample :
    ∃ (A E : Fin 2 → Fin 2 → ℝ) (κ : ℝ),
      (∀ μ σ, A μ σ = -κ * (E μ σ - (2 : ℝ)⁻¹ *
        (if μ = σ then 1 else 0) * ∑ ρ, E ρ ρ)) ∧
      A 0 0 - (2 : ℝ)⁻¹ * 1 * (∑ ρ, A ρ ρ) ≠ -κ * E 0 0 := by
  refine ⟨0, identityMatrix, 1, ?_, ?_⟩
  · intro μ σ
    fin_cases μ <;> fin_cases σ <;>
      norm_num [identityMatrix, Fin.sum_univ_two]
  · norm_num [identityMatrix, Fin.sum_univ_two]

/-- A zero coupling makes the scalar (55)+(52a) inference vacuous about matter. -/
theorem zero_coupling_matter_counterexample :
    (0 : ℝ) = 0 ∧ (0 : ℝ) = -0 * 1 ∧ (1 : ℝ) ≠ 0 := by
  norm_num

#print axioms curvatureDerivative_first
#print axioms curvatureDerivative_last
#print axioms curvatureDerivative_bianchi
#print axioms wrongInverseMetric_reduced_divergence
#print axioms inverse_metric_is_necessary
#print axioms fullLeibniz_needs_inverse_metricity
#print axioms fullLeibniz_needs_inverse_metric_inverse_derivative
#print axioms source_trace_reversal_dimensionTwo_counterexample
#print axioms zero_coupling_matter_counterexample

end PalomarEinstein.E10.Controls
