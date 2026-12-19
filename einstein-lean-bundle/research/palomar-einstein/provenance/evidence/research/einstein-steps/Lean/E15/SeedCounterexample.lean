import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.NormNum

/-!
Adversarial check of `research/einstein-steps/Lean/Electrodynamics.lean`.
The seed lemma `gamma_sq_mul_sub` is false already at `v = 1/2`.
This file repeats only its gamma expression, so it does not import the broken seed.
-/

namespace EinsteinSteps.E15

/-- Exactly the seed's definition of `lorentzGamma`. -/
noncomputable def seedLorentzGamma (v : ℝ) : ℝ := 1 / Real.sqrt (1 - v ^ 2)

/-- The left-hand side of the seed identity is constantly one when `|v| < 1`. -/
lemma sqrt_mul_seedGamma_sq (v : ℝ) (hv : |v| < 1) :
    (Real.sqrt (1 - v ^ 2) * seedLorentzGamma v) ^ 2 = 1 := by
  have hq : 0 < 1 - v ^ 2 := by
    have habs : v ^ 2 < 1 := (sq_lt_one_iff_abs_lt_one v).2 hv
    linarith
  have hs : Real.sqrt (1 - v ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hq)
  simp [seedLorentzGamma, hs]

/-- A direct counterexample to the seed's asserted right-hand side `1 - v²`. -/
theorem seed_gamma_sq_mul_sub_false :
    ¬ ((Real.sqrt (1 - (1 / 2 : ℝ) ^ 2) * seedLorentzGamma (1 / 2 : ℝ)) ^ 2 =
      1 - (1 / 2 : ℝ) ^ 2) := by
  have hq : 0 < 1 - (1 / 2 : ℝ) ^ 2 := by norm_num
  have hs : Real.sqrt (1 - (1 / 2 : ℝ) ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.2 hq)
  have hprod : Real.sqrt (1 - (1 / 2 : ℝ) ^ 2) *
      seedLorentzGamma (1 / 2 : ℝ) = 1 := by
    unfold seedLorentzGamma
    rw [one_div (Real.sqrt (1 - (1 / 2 : ℝ) ^ 2))]
    exact mul_inv_cancel₀ hs
  intro hfalse
  rw [hprod, one_pow] at hfalse
  norm_num at hfalse

#print axioms sqrt_mul_seedGamma_sq
#print axioms seed_gamma_sq_mul_sub_false

end EinsteinSteps.E15
