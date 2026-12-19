import Mathlib.Basic.Real.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
Counterexample to m7's `frameMetric_mul_dualMetric` as stated for arbitrary
finite index types `μ` and `a`.  The source's identity `Jᵀ H = 1` is only a
one-sided inverse identity when the frame matrices are rectangular.
-/

namespace EinsteinSteps.E15

open scoped BigOperators

/-- The covariant frame metric, exactly as in the audited artifact. -/
def frameMetric {μ a : Type*} [Fintype μ] [Fintype a] [DecidableEq μ]
    (J : Matrix μ a ℝ) : Matrix μ μ ℝ := J * J.transpose

/-- A 2-row, 1-column frame: `Jᵀ J = 1`, but `J Jᵀ` has rank one. -/
def overcompleteFrame : Matrix (Fin 2) (Fin 1) ℝ
  | 0, 0 => 1
  | _, _ => 0

theorem overcompleteFrame_dual_identity :
    overcompleteFrame.transpose * overcompleteFrame = 1 := by
  ext i j
  fin_cases i <;> fin_cases j
  norm_num [overcompleteFrame, Matrix.mul_apply, Fin.sum_univ_two]

theorem overcompleteFrame_metric_product_not_identity :
    frameMetric overcompleteFrame * frameMetric overcompleteFrame ≠ 1 := by
  intro h
  have hentry := congrFun (congrFun h (1 : Fin 2)) (1 : Fin 2)
  norm_num [frameMetric, overcompleteFrame, Matrix.mul_apply,
    Fin.sum_univ_two] at hentry

/-- The hypothesis and negated conclusion are simultaneously inhabited. -/
theorem rectangular_frame_counterexample :
    (overcompleteFrame.transpose * overcompleteFrame = 1) ∧
      (frameMetric overcompleteFrame * frameMetric overcompleteFrame ≠ 1) :=
  ⟨overcompleteFrame_dual_identity, overcompleteFrame_metric_product_not_identity⟩

#print axioms overcompleteFrame_dual_identity
#print axioms overcompleteFrame_metric_product_not_identity
#print axioms rectangular_frame_counterexample

end EinsteinSteps.E15
