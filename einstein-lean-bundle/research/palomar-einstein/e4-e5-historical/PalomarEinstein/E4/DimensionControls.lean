import PalomarEinstein.E4.TraceReversal
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-! # A focused dimension/sign control for trace reversal

Replacing four by two invalidates the source-to-modern implication even with
identity inverse metric, identity matter matrix, and unit coupling.  This is a
proof of a counterexample, not an expected-to-fail compiler test.
-/

namespace PalomarEinstein.E4

open scoped BigOperators Matrix
open Matrix

noncomputable section

abbrev Tensor2 := Matrix (Fin 2) (Fin 2) ℝ

/-- In dimension two the unit source matrix has zero trace-adjusted source. -/
theorem dimensionTwo_traceAdjustedSource_identity :
    traceAdjustedSource (1 : Tensor2) 1 1 = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [traceAdjustedSource, contract, Matrix.trace,
      Fin.sum_univ_two, Matrix.mul_apply]

/-- Consequently the November-form equation holds with `B = 0`, `T = 1`,
while the proposed modern trace-reversed equation would say `0 = -1`. -/
theorem trace_reversal_dimensionTwo_counterexample :
    ∃ (h g B T : Tensor2) (kappa : ℝ), h * g = 1 ∧
      B = -kappa • traceAdjustedSource h g T ∧
      traceReversed h g B ≠ -kappa • T := by
  refine ⟨1, 1, 0, 1, 1, by simp, ?_, ?_⟩
  · rw [dimensionTwo_traceAdjustedSource_identity]
    simp
  · intro heq
    have entry := congrFun (congrFun heq (0 : Fin 2)) (0 : Fin 2)
    norm_num [traceReversed, contract] at entry

/-- Nonsymmetric arrays isolating contraction index order. -/
def upperOffDiagonal2 : Tensor2 := fun i j =>
  if i = 0 ∧ j = 1 then 1 else 0

def lowerOffDiagonal2 : Tensor2 := fun i j =>
  if i = 0 ∧ j = 1 then 0 else if i = 1 ∧ j = 0 then 1 else 0

/-- With only `h₀₁=A₁₀=1`, trace-order contraction `hⁱʲAⱼᵢ` is one,
while literal same-order contraction `hⁱʲAᵢⱼ` is zero.  Inverse-metric
symmetry is therefore essential to identify their source meanings. -/
theorem contraction_order_needs_inverse_symmetry_control :
    contract upperOffDiagonal2 lowerOffDiagonal2 ≠
      componentContraction upperOffDiagonal2 lowerOffDiagonal2 := by
  norm_num [contract, componentContraction, Matrix.trace, Matrix.mul_apply,
    upperOffDiagonal2, lowerOffDiagonal2, Fin.sum_univ_two]

#print axioms PalomarEinstein.E4.dimensionTwo_traceAdjustedSource_identity
#print axioms PalomarEinstein.E4.trace_reversal_dimensionTwo_counterexample
#print axioms PalomarEinstein.E4.contraction_order_needs_inverse_symmetry_control

end
end PalomarEinstein.E4
