import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
Counterexample to the unrestricted real-domain RMS statement in E2's
`Brownian.lean`.  The physical constants `N = k = P_r = 1` are positive,
`D = -1/(6π)` is nonzero, and the displayed hypotheses do not forbid
`R = -1`, `T = 1`, and `t = -1`.
-/

namespace EinsteinSteps.E15

noncomputable def badRmsD (p : ℝ) : ℝ := -1 / (6 * p)

/-- The counterexample works for every positive `p`, hence also for `p = π`. -/
theorem badRmsD_matches_diffusion_formula (p : ℝ) :
    badRmsD p = ((-1 : ℝ) * 1 / 1) * (1 / (6 * p * 1 * 1)) := by
  unfold badRmsD
  ring

theorem badRmsD_ne_zero {p : ℝ} (hp : 0 < p) : badRmsD p ≠ 0 := by
  unfold badRmsD
  positivity

/-- The square-root elimination formula is false in the unrestricted domain. -/
theorem rms_displacement_elimination_counterexample {p : ℝ} (hp : 0 < p) :
    ¬ (Real.sqrt (2 * badRmsD p * (-1 : ℝ)) =
      Real.sqrt (-1 : ℝ) *
        Real.sqrt (((-1 : ℝ) * 1 / 1) * (1 / (3 * p * 1 * 1)))) := by
  have hp0 : p ≠ 0 := ne_of_gt hp
  have hleft : 2 * badRmsD p * (-1 : ℝ) = 1 / (3 * p) := by
    unfold badRmsD
    field_simp [hp0] <;> ring
  have hright : ((-1 : ℝ) * 1 / 1) * (1 / (3 * p * 1 * 1)) =
      -(1 / (3 * p)) := by ring
  have hpdiv : 0 < 1 / (3 * p) := by positivity
  rw [hleft, Real.sqrt_eq_zero_of_nonpos (by norm_num : (-1 : ℝ) ≤ 0), hright,
    Real.sqrt_eq_zero_of_nonpos (neg_nonpos.mpr hpdiv.le), zero_mul]
  exact ne_of_gt (Real.sqrt_pos.2 hpdiv)

#print axioms badRmsD_matches_diffusion_formula
#print axioms badRmsD_ne_zero
#print axioms rms_displacement_elimination_counterexample

end EinsteinSteps.E15
