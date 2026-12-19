/-
E11 negative regression controls.  These are countermodels and nonzero
component computations, not expected-compiler-failure tests.
-/
import PalomarEinstein.E11.Historical.Geodesics

open scoped BigOperators Matrix

namespace PalomarEinstein.E11.Controls

open EinsteinSteps.Geodesics

noncomputable section

/-- Degenerate one-dimensional data: covariant and contravariant residuals are
not interchangeable without inverse-metric hypotheses. -/
def zeroMetric1 : Metric (Fin 1) := fun _ _ => 0
def zeroDerivative1 : MetricDerivative (Fin 1) := fun _ _ _ => 0
def unitVector1 : Vector (Fin 1) := fun _ => 1
def zeroVector1 : Vector (Fin 1) := fun _ => 0

theorem degenerate_covariant_residual_zero :
    sourceCovariantResidual zeroMetric1 zeroDerivative1 unitVector1 zeroVector1 = 0 := by
  funext σ
  simp [sourceCovariantResidual, quadratic, zeroMetric1, unitVector1, zeroVector1]

theorem degenerate_affine_residual_nonzero :
    affineResidual zeroMetric1 zeroDerivative1 unitVector1 zeroVector1 ≠ 0 := by
  intro h
  have hc := congrFun h 0
  norm_num [affineResidual, quadratic, upper, lower, zeroMetric1,
    zeroDerivative1, unitVector1, zeroVector1, Fin.sum_univ_one] at hc

/-- An asymmetric two-dimensional matrix.  Its (0,1) entry alone is one. -/
def asymmetricMetric2 : Metric (Fin 2) := fun μ ν =>
  if μ = 0 ∧ ν = 1 then 1 else 0

def zeroDerivative2 : MetricDerivative (Fin 2) := fun _ _ _ => 0
def testAcceleration2 : Vector (Fin 2) := fun μ => if μ = 0 then 1 else 0
def testVelocity2 : Vector (Fin 2) := fun _ => 1

theorem asymmetricMetric2_not_symmetric :
    asymmetricMetric2 0 1 ≠ asymmetricMetric2 1 0 := by
  norm_num [asymmetricMetric2]

/-- The matrix-form covariant residual can vanish for asymmetric data. -/
theorem asymmetric_covariant_residual_zero :
    covariantEL asymmetricMetric2 zeroDerivative2 testAcceleration2 testVelocity2 = 0 := by
  funext τ
  fin_cases τ <;>
    norm_num [covariantEL, Matrix.mulVec, dotProduct, quadratic, lower,
      asymmetricMetric2, zeroDerivative2, testAcceleration2, testVelocity2,
      Fin.sum_univ_two]

/-- But the literal (20d) residual, with g α σ a α, does not vanish. -/
theorem asymmetric_literal_residual_nonzero :
    sourceCovariantResidual asymmetricMetric2 zeroDerivative2
      testAcceleration2 testVelocity2 ≠ 0 := by
  intro h
  have hc := congrFun h 1
  norm_num [sourceCovariantResidual, quadratic, lower, asymmetricMetric2,
    zeroDerivative2, testAcceleration2, testVelocity2, Fin.sum_univ_two] at hc

/-- Nor does the actual speed derivative vanish: metric symmetry in the speed
conservation theorem is essential, not a presentational convenience. -/
theorem asymmetric_speedDerivative_nonzero :
    speedDerivative asymmetricMetric2 zeroDerivative2 testAcceleration2 testVelocity2 ≠ 0 := by
  norm_num [speedDerivative, cubic, bilinear, Matrix.mulVec, dotProduct,
    asymmetricMetric2, zeroDerivative2, testAcceleration2, testVelocity2,
    Fin.sum_univ_two]

/-- Equation (67)'s minus sign cannot be changed while retaining the same
(-,-,-,+) fixture and quasistatic derivative. -/
theorem wrong_sign_truncation_rejected :
    einsteinConnection weakInverse4 (weakDerivative4 1) 3 3 0 ≠ (1 / 2 : ℝ) := by
  rw [newtonian_four_dimensional_example]
  norm_num

/-- Nor can the coefficient one-half be replaced by one. -/
theorem wrong_factor_truncation_rejected :
    einsteinConnection weakInverse4 (weakDerivative4 1) 3 3 0 ≠ (-1 : ℝ) := by
  rw [newtonian_four_dimensional_example]
  norm_num

/-- Fixed endpoints are essential for vanishing of the integrated flat-action
cross term.  This nonzero example satisfies all algebraic definitions but does
not assume either endpoint condition. -/
theorem non_fixed_endpoint_actionCross_nonzero :
    (∫ _t in (0 : ℝ)..1,
      actionCross (fun (_ _ : Fin 1) => (1 : ℝ)) unitVector1 unitVector1) ≠ 0 := by
  norm_num [actionCross, unitVector1, Fin.sum_univ_one]

#print axioms degenerate_covariant_residual_zero
#print axioms degenerate_affine_residual_nonzero
#print axioms asymmetricMetric2_not_symmetric
#print axioms asymmetric_covariant_residual_zero
#print axioms asymmetric_literal_residual_nonzero
#print axioms asymmetric_speedDerivative_nonzero
#print axioms wrong_sign_truncation_rejected
#print axioms wrong_factor_truncation_rejected
#print axioms non_fixed_endpoint_actionCross_nonzero

end
end PalomarEinstein.E11.Controls
