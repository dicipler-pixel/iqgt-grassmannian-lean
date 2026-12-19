import PalomarEinstein.HistoricalSeed
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Focused negative regression controls

These are counterexamples to earlier *incorrect statements*, not counterexamples
to Einstein's formulas after their domains and normalization are corrected.
The gamma control consumes the actual retained seed declaration.  The frame and
RMS controls are self-contained so that they cannot inherit the repaired
hypotheses whose omission they test.
-/

namespace PalomarEinstein.E12.Controls

open scoped BigOperators

noncomputable section

/-! ## Lorentz-factor normalization -/

/-- In the sublight regime, multiplying by the square root before squaring
cancels the Lorentz factor completely. -/
theorem sqrt_mul_seedGamma_sq (v : ℝ) (hv : |v| < 1) :
    (Real.sqrt (1 - v ^ 2) * EinsteinSteps.lorentzGamma v) ^ 2 = 1 := by
  have hq : 0 < 1 - v ^ 2 := by
    have habs : v ^ 2 < 1 := (sq_lt_one_iff_abs_lt_one v).2 hv
    linarith
  have hs : Real.sqrt (1 - v ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hq)
  simp [EinsteinSteps.lorentzGamma, hs]

/-- The false seed right-hand side fails for every nonzero sublight speed. -/
theorem false_gamma_identity_refuted {v : ℝ} (hv : |v| < 1) (hv0 : v ≠ 0) :
    ¬ ((Real.sqrt (1 - v ^ 2) * EinsteinSteps.lorentzGamma v) ^ 2 =
      1 - v ^ 2) := by
  intro hfalse
  rw [sqrt_mul_seedGamma_sq v hv] at hfalse
  have hvsq : v ^ 2 = 0 := by linarith
  exact hv0 (sq_eq_zero_iff.mp hvsq)

/-- Explicit inexpensive regression instance: at `v=1/2`, the false identity
would assert `1=3/4`. -/
theorem false_gamma_identity_at_half :
    ¬ ((Real.sqrt (1 - (1 / 2 : ℝ) ^ 2) *
        EinsteinSteps.lorentzGamma (1 / 2 : ℝ)) ^ 2 =
      1 - (1 / 2 : ℝ) ^ 2) :=
  false_gamma_identity_refuted (by norm_num [abs_of_nonneg]) (by norm_num)

/-! ## One-sided rectangular-frame inverse -/

/-- A `2 × 1` frame with a single unit entry. -/
def slenderFrame : Matrix (Fin 2) (Fin 1) ℝ
  | 0, 0 => 1
  | _, _ => 0

/-- Both rectangular matrices in the counterexample, kept separate to mirror
the two roles `J` and `H` in the incorrect implication. -/
def slenderJ : Matrix (Fin 2) (Fin 1) ℝ := slenderFrame
def slenderH : Matrix (Fin 2) (Fin 1) ℝ := slenderFrame

theorem slender_oneSided_inverse :
    slenderJ.transpose * slenderH = 1 := by
  ext i j
  fin_cases i; fin_cases j
  norm_num [slenderJ, slenderH, slenderFrame, Matrix.mul_apply,
    Fin.sum_univ_two]

theorem slender_metric_product_not_identity :
    (slenderH * slenderH.transpose) * (slenderJ * slenderJ.transpose) ≠ 1 := by
  intro h
  have hentry := congrFun (congrFun h (1 : Fin 2)) (1 : Fin 2)
  norm_num [slenderJ, slenderH, slenderFrame, Matrix.mul_apply,
    Fin.sum_univ_two] at hentry

/--
The one-sided identity alone does not imply the inverse-metric identity.  The
conclusion is exactly `(HHᵀ)(JJᵀ) ≠ I₂`, not merely a scalar simplification.
-/
theorem rectangular_frame_counterexample :
    ∃ J H : Matrix (Fin 2) (Fin 1) ℝ,
      J.transpose * H = 1 ∧ (H * H.transpose) * (J * J.transpose) ≠ 1 :=
  ⟨slenderJ, slenderH, slender_oneSided_inverse,
    slender_metric_product_not_identity⟩

/-! ## Brownian RMS domain -/

/-- `D = -1/(6p)`, the value used in the unrestricted-domain counterexample. -/
noncomputable def badRmsD (p : ℝ) : ℝ := -1 / (6 * p)

/-- The displayed diffusion relation holds with `R=-1`, `T=N=k=P_r=1`
and `p` in place of `π`; no algebra failure is involved. -/
theorem badRmsD_matches_diffusion_formula (p : ℝ) :
    badRmsD p = ((-1 : ℝ) * 1 / 1) * (1 / (6 * p * 1 * 1)) := by
  unfold badRmsD
  ring

theorem badRmsD_ne_zero {p : ℝ} (hp : 0 < p) : badRmsD p ≠ 0 := by
  unfold badRmsD
  positivity

/--
Without the repaired hypothesis `0 ≤ t`, the real square-root elimination
formula is false.  At `t=-1`, the left radicand is `1/(3p)>0`, while both
right-hand real square roots have nonpositive radicands and hence vanish.
-/
theorem unrestricted_rms_counterexample {p : ℝ} (hp : 0 < p) :
    ¬ (Real.sqrt (2 * badRmsD p * (-1 : ℝ)) =
      Real.sqrt (-1 : ℝ) *
        Real.sqrt (((-1 : ℝ) * 1 / 1) * (1 / (3 * p * 1 * 1)))) := by
  have hp0 : p ≠ 0 := ne_of_gt hp
  have hleft : 2 * badRmsD p * (-1 : ℝ) = 1 / (3 * p) := by
    unfold badRmsD
    field_simp [hp0]; ring
  have hright : ((-1 : ℝ) * 1 / 1) * (1 / (3 * p * 1 * 1)) =
      -(1 / (3 * p)) := by ring
  have hpdiv : 0 < 1 / (3 * p) := by positivity
  rw [hleft, Real.sqrt_eq_zero_of_nonpos (by norm_num : (-1 : ℝ) ≤ 0), hright,
    Real.sqrt_eq_zero_of_nonpos (neg_nonpos.mpr hpdiv.le), zero_mul]
  exact ne_of_gt (Real.sqrt_pos.2 hpdiv)

#print axioms sqrt_mul_seedGamma_sq
#print axioms false_gamma_identity_refuted
#print axioms false_gamma_identity_at_half
#print axioms slender_oneSided_inverse
#print axioms slender_metric_product_not_identity
#print axioms rectangular_frame_counterexample
#print axioms badRmsD_matches_diffusion_formula
#print axioms badRmsD_ne_zero
#print axioms unrestricted_rms_counterexample

end
end PalomarEinstein.E12.Controls
