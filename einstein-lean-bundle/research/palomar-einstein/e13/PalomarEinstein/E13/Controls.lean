import PalomarEinstein.E13.Transport
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators
open EinsteinSteps.E13

namespace PalomarEinstein.E13

/-- The deliberately wrong compatibility ordering used as a negative control. -/
def WrongMetricCompatibleAlong (g dg : Metric2) (Γ : Connection2) (u : Vector2) : Prop :=
  ∀ i j, dg i j =
    ∑ k, ((∑ m, g m j * Γ m i k) + (∑ m, g i m * Γ m j k)) * u k

/-- A simple exact integer model exposing the curve-index transposition. -/
def wrongMetric : Metric2 := fun i j => if i = j then 1 else 0

/-- Only `Γ^0_{01} = 1` is nonzero. -/
def wrongConnection : Connection2 := fun m j l =>
  if m = 0 ∧ j = 0 ∧ l = 1 then 1 else 0

def wrongVelocity : Vector2 := ![1, 0]
def wrongXi : Vector2 := ![1, 0]
def wrongEta : Vector2 := ![0, 1]
def wrongDEta : Vector2 := ![-1, 0]

/-- With the wrong compatibility ordering the displayed fixture has constant
metric coefficients, even though parallel transport changes the inner product. -/
theorem wrongMetric_compatible_with_transposed_indices :
    WrongMetricCompatibleAlong wrongMetric 0 wrongConnection wrongVelocity := by
  intro i j
  fin_cases i <;> fin_cases j <;>
    norm_num [WrongMetricCompatibleAlong, wrongMetric, wrongConnection,
      wrongVelocity, Fin.sum_univ_two]

theorem wrongMetric_not_compatible_with_correct_indices :
    ¬ MetricCompatibleAlong wrongMetric 0 wrongConnection wrongVelocity := by
  intro h
  have h01 := h 0 1
  norm_num [MetricCompatibleAlong, wrongMetric, wrongConnection,
    wrongVelocity, Fin.sum_univ_two] at h01

theorem wrongXi_parallel : ParallelAlong wrongConnection wrongVelocity wrongXi 0 := by
  intro i
  fin_cases i <;>
    norm_num [ParallelAlong, wrongConnection, wrongVelocity, wrongXi,
      Fin.sum_univ_two]

theorem wrongEta_parallel :
    ParallelAlong wrongConnection wrongVelocity wrongEta wrongDEta := by
  intro i
  fin_cases i <;>
    norm_num [ParallelAlong, wrongConnection, wrongVelocity, wrongEta, wrongDEta,
      Fin.sum_univ_two]

/-- The same fixture gives derivative `-1`, not zero. No sign or factor-two
normalization can repair the use of the transposed curve index. -/
theorem wrongMetric_innerDerivative_eq_neg_one :
    innerDerivative2 wrongMetric 0 wrongXi 0 wrongEta wrongDEta = -1 := by
  norm_num [innerDerivative2, wrongMetric, wrongXi, wrongEta, wrongDEta,
    Fin.sum_univ_two]

/-- A nonconstant exact fixture. Its transported first component is `exp (-s)`. -/
noncomputable def fixtureMetric (s : ℝ) : Metric2 := fun i j =>
  if i = 0 ∧ j = 0 then Real.exp (2 * s) else if i = 1 ∧ j = 1 then 1 else 0

/-- Only `Γ^0_{00} = 1` is nonzero. -/
def fixtureConnection : Connection2 := fun m j l =>
  if m = 0 ∧ j = 0 ∧ l = 0 then 1 else 0

def fixtureVelocity : Vector2 := ![1, 0]
noncomputable def fixtureVector (c s : ℝ) : Vector2 := ![Real.exp (-s), c]

lemma fixtureMetric_hasDerivAt (s : ℝ) (i j : Fin 2) :
    HasDerivAt (fun r => fixtureMetric r i j)
      (metricDerivativeAlong (fixtureMetric s) fixtureConnection fixtureVelocity i j) s := by
  fin_cases i <;> fin_cases j
  · convert ((hasDerivAt_id s).const_mul (2 : ℝ)).exp using 1
    all_goals norm_num [fixtureMetric, metricDerivativeAlong, fixtureConnection,
      fixtureVelocity, Fin.sum_univ_two]
    all_goals ring
  all_goals
    norm_num [fixtureMetric, metricDerivativeAlong, fixtureConnection,
      fixtureVelocity, Fin.sum_univ_two]
  all_goals
    exact hasDerivAt_const s _

lemma fixtureVector_hasDerivAt (c s : ℝ) (i : Fin 2) :
    HasDerivAt (fun r => fixtureVector c r i)
      (parallelDerivativeAlong fixtureConnection fixtureVelocity (fixtureVector c s) i) s := by
  fin_cases i
  · convert (hasDerivAt_neg s).exp using 1
    all_goals norm_num [fixtureVector, parallelDerivativeAlong, fixtureConnection,
      fixtureVelocity, Fin.sum_univ_two]
  · norm_num [fixtureVector, parallelDerivativeAlong, fixtureConnection,
      fixtureVelocity, Fin.sum_univ_two]
    exact hasDerivAt_const s c

/-- Evaluating the analytic theorem on the exact fixture conserves `1 + c*d`. -/
theorem fixture_inner_constant (c d a b : ℝ) :
    inner2 (fixtureMetric a) (fixtureVector c a) (fixtureVector d a) =
      inner2 (fixtureMetric b) (fixtureVector c b) (fixtureVector d b) := by
  exact inner2_constant_of_parallelTransport fixtureMetric
    (fun _ => fixtureConnection) (fun _ => fixtureVelocity)
    (fixtureVector c) (fixtureVector d)
    (fun s i j => fixtureMetric_hasDerivAt s i j)
    (fun s i => fixtureVector_hasDerivAt c s i)
    (fun s i => fixtureVector_hasDerivAt d s i) a b

/-- An independent direct value check for the same nonconstant fixture. -/
theorem fixture_inner_value (c d s : ℝ) :
    inner2 (fixtureMetric s) (fixtureVector c s) (fixtureVector d s) = 1 + c * d := by
  simp only [inner2, fixtureMetric, fixtureVector, Fin.sum_univ_two]
  norm_num
  have hexp : Real.exp (2 * s) * Real.exp (-s) * Real.exp (-s) = 1 := by
    rw [← Real.exp_add, ← Real.exp_add,
      show 2 * s + -s + -s = 0 by ring, Real.exp_zero]
  rw [hexp]

#print axioms PalomarEinstein.E13.wrongMetric_compatible_with_transposed_indices
#print axioms PalomarEinstein.E13.wrongMetric_not_compatible_with_correct_indices
#print axioms PalomarEinstein.E13.wrongXi_parallel
#print axioms PalomarEinstein.E13.wrongEta_parallel
#print axioms PalomarEinstein.E13.wrongMetric_innerDerivative_eq_neg_one
#print axioms PalomarEinstein.E13.fixtureMetric_hasDerivAt
#print axioms PalomarEinstein.E13.fixtureVector_hasDerivAt
#print axioms PalomarEinstein.E13.fixture_inner_constant
#print axioms PalomarEinstein.E13.fixture_inner_value

end PalomarEinstein.E13
