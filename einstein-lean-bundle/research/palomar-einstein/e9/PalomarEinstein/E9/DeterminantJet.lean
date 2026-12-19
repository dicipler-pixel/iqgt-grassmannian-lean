import PalomarEinstein.E9.MetricJet
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# Analytic logarithmic-determinant data for the explicit fixture

The fixture has `det g = 1 + x₀² > 0`, so
`log √(det g) = (1/2) * log (1+x₀²)`.  This module computes its first two
coordinate derivatives at the origin and identifies them with the retained
`toyL`, `toyQ` coefficient tables.  No assertion is made for a degenerate or
Lorentzian determinant without its appropriate domain/sign hypotheses.
-/

namespace PalomarEinstein.E9

open PalomarEinstein.E9.Historical

noncomputable section

/-- `log √det` for the positive-determinant polynomial toy metric. -/
def toyLogSqrtDet (x : ToyCoords) : ℝ := (1 / 2 : ℝ) * Real.log (toyScalar x)

/-- The toy determinant is everywhere strictly positive. -/
theorem toyScalar_pos (x : ToyCoords) : 0 < toyScalar x := by
  unfold toyScalar
  positivity

/-- Fréchet derivative of the toy logarithmic square-root determinant. -/
theorem hasFDerivAt_toyLogSqrtDet (x : ToyCoords) :
    HasFDerivAt toyLogSqrtDet
      ((x 0 / toyScalar x) •
        (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) 0)) x := by
  have hlog := (hasFDerivAt_toyScalar x).log (ne_of_gt (toyScalar_pos x))
  have h := hlog.const_mul (1 / 2 : ℝ)
  convert h using 1
  · rfl
  · ext v
    simp only [FunLike.coe_smul, Pi.smul_apply, smul_eq_mul,
      ContinuousLinearMap.proj_apply]
    field_simp [ne_of_gt (toyScalar_pos x)]

/-- First coordinate derivatives of `log √det`. -/
theorem coordDeriv_toyLogSqrtDet (x : ToyCoords) (a : Fin 2) :
    coordDeriv toyLogSqrtDet x a = if a = 0 then x 0 / toyScalar x else 0 := by
  rw [coordDeriv, (hasFDerivAt_toyLogSqrtDet x).fderiv]
  fin_cases a <;> norm_num [coordBasis]

/-- At the origin, the derivative of the inverse toy determinant vanishes. -/
theorem hasFDerivAt_toyScalar_inv_zero :
    HasFDerivAt (fun x : ToyCoords => (toyScalar x)⁻¹) (0 : ToyCoords →L[ℝ] ℝ) 0 := by
  have hs := hasFDerivAt_toyScalar (0 : ToyCoords)
  have hi := (hasFDerivAt_inv (𝕜 := ℝ) (ne_of_gt (toyScalar_pos (0 : ToyCoords)))).comp 0 hs
  convert hi using 1
  · rfl
  · norm_num [toyScalar]

/-- The derivative of `x₀ / (1+x₀²)` at the origin is the coordinate
projection, hence evaluates to one in the zeroth direction. -/
theorem hasFDerivAt_toyLogRatio_zero :
    HasFDerivAt (fun x : ToyCoords => x 0 / toyScalar x)
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) 0) 0 := by
  have hu := hasFDerivAt_apply (𝕜 := ℝ) 0 (0 : ToyCoords)
  have hp := hu.mul (hasFDerivAt_toyScalar_inv_zero)
  convert hp using 1
  · funext x
    simp [div_eq_mul_inv]
  · ext v
    norm_num [toyScalar]

/-- Second coordinate derivatives of the toy `log √det` at the origin. -/
theorem secondCoordDeriv_toyLogSqrtDet (a b : Fin 2) :
    coordDeriv (fun y => coordDeriv toyLogSqrtDet y a) 0 b =
      if a = 0 ∧ b = 0 then 1 else 0 := by
  have hfun (a : Fin 2) : (fun y => coordDeriv toyLogSqrtDet y a) =
      (fun y => if a = 0 then y 0 / toyScalar y else 0) := by
    funext y
    exact coordDeriv_toyLogSqrtDet y a
  rw [hfun]
  fin_cases a
  · simp only [Fin.isValue, Fin.zero_eta, ↓reduceIte]
    rw [coordDeriv, hasFDerivAt_toyLogRatio_zero.fderiv]
    fin_cases b <;> norm_num [coordBasis]
  · simp only [Fin.isValue, Fin.mk_one]
    exact coordDeriv_const 0 0 b

/-- The retained first logarithmic derivatives are genuinely computed. -/
theorem toyL_eq_analytic (a : Fin 2) : toyL a = coordDeriv toyLogSqrtDet 0 a := by
  rw [coordDeriv_toyLogSqrtDet]
  fin_cases a <;> norm_num [toyL, toyScalar]

/-- The retained second logarithmic derivatives are genuinely computed. -/
theorem toyQ_eq_analytic (a b : Fin 2) :
    toyQ a b = coordDeriv (fun y => coordDeriv toyLogSqrtDet y a) 0 b := by
  rw [secondCoordDeriv_toyLogSqrtDet]
  fin_cases a <;> fin_cases b <;> norm_num [toyQ]

/-- The full `(0,0)` (44) check, now with analytic first and second derivatives
of the explicitly defined logarithmic determinant. -/
theorem analytic_toy_eq44_00 :
    contract43 toyGamma toyDGamma 0 0 =
      einsteinR toyGamma toyDGamma 0 0 +
        einsteinS toyGamma (fun a => coordDeriv toyLogSqrtDet 0 a)
          (fun a b => coordDeriv (fun y => coordDeriv toyLogSqrtDet y a) 0 b) 0 0 := by
  simp only [← toyL_eq_analytic, ← toyQ_eq_analytic]
  exact toy_eq44_00

/-- In particular, the analytic determinant contribution is nonzero and equals
one, so this check is not hidden behind unimodular coordinates. -/
theorem analytic_toy_einsteinS_00 :
    einsteinS toyGamma (fun a => coordDeriv toyLogSqrtDet 0 a)
      (fun a b => coordDeriv (fun y => coordDeriv toyLogSqrtDet y a) 0 b) 0 0 = 1 := by
  simp only [← toyL_eq_analytic, ← toyQ_eq_analytic]
  norm_num [einsteinS, toyGamma, toyL, toyQ, Fin.sum_univ_two]

end
end PalomarEinstein.E9
