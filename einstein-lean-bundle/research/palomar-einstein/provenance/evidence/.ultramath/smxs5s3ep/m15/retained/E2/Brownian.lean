import Mathlib.Probability.BrownianMotion.Basic

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Topology BigOperators

namespace EinsteinSteps.E2

noncomputable def displacement (D : ℝ) (B : ℝ≥0 → Ω → ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  Real.sqrt (2 * D) * B t ω

theorem preBrownian_variance {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {P : Measure Ω} (hB : IsPreBrownianReal B P) (t : ℝ≥0) :
    Var[B t; P] = (t : ℝ) := by
  rw [(hB.hasLaw_eval t).variance_eq, variance_id_gaussianReal]

theorem meanSquare_displacement {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {P : Measure Ω} (hB : IsPreBrownianReal B P)
    {D : ℝ} (hD : 0 ≤ D) (t : ℝ≥0) :
    P[fun ω => (displacement D B t ω) ^ 2] = 2 * D * (t : ℝ) := by
  have hmean : P[displacement D B t] = 0 := by
    simp only [displacement, integral_const_mul, hB.integral_eval, mul_zero]
  have hvar : Var[displacement D B t; P] = 2 * D * (t : ℝ) := by
    unfold displacement
    rw [variance_const_mul, preBrownian_variance hB]
    rw [Real.sq_sqrt (by linarith : 0 ≤ 2 * D)]
  have hmeas : AEMeasurable (displacement D B t) P :=
    (hB.aemeasurable t).const_mul (Real.sqrt (2 * D))
  rw [variance_of_integral_eq_zero hmeas hmean] at hvar
  exact hvar

/-- Einstein's §3 elimination of the force between the thermodynamic-equilibrium
and zero-total-flux equations. Nonzero density gradient and Stokes mobility are the
needed nondegeneracy hypotheses; without them the coefficient is underdetermined. -/
theorem diffusionCoefficient_of_equilibria {R T N K ν νx D k Pr : ℝ}
    (_hmobility : 6 * Real.pi * k * Pr ≠ 0) (hνx : νx ≠ 0)
    (hforce : K * ν = (R * T / N) * νx)
    (hflux : ν * K / (6 * Real.pi * k * Pr) = D * νx) :
    D = (R * T / N) * (1 / (6 * Real.pi * k * Pr)) := by
  rw [mul_comm ν K, hforce] at hflux
  apply mul_right_cancel₀ hνx
  rw [← hflux]
  field_simp [_hmobility]

theorem rms_displacement_elimination {R T N k Pr D t : ℝ}
    (hD : D = (R * T / N) * (1 / (6 * Real.pi * k * Pr)))
    (ht : 0 ≤ t) :
    Real.sqrt (2 * D * t) = Real.sqrt t *
      Real.sqrt ((R * T / N) * (1 / (3 * Real.pi * k * Pr))) := by
  rw [hD]
  have hfactor : 2 * ((R * T / N) * (1 / (6 * Real.pi * k * Pr))) * t =
      t * ((R * T / N) * (1 / (3 * Real.pi * k * Pr))) := by ring
  rw [hfactor, Real.sqrt_mul ht]

end EinsteinSteps.E2

#print axioms EinsteinSteps.E2.preBrownian_variance
#print axioms EinsteinSteps.E2.meanSquare_displacement
#print axioms EinsteinSteps.E2.diffusionCoefficient_of_equilibria
#print axioms EinsteinSteps.E2.rms_displacement_elimination
