import PalomarEinstein.E1.Velocity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Two-dimensional velocity formulas and source distinctions

The facsimile of the original 1905 p. 906 has `cos α` in the outer denominator.
The sine denominator formalized below is only the Wikisource transcription
variant. No error is attributed to Einstein's publication.
-/

namespace PalomarEinstein.E1

noncomputable section

/-- First component of Einstein's two-dimensional velocity transformation, p. 905. -/
def transformedVx (v w alpha : ℝ) : ℝ :=
  (v + w * Real.cos alpha) / (1 + v * (w * Real.cos alpha))

/-- Second component of Einstein's two-dimensional velocity transformation, p. 905. -/
def transformedVy (v w alpha : ℝ) : ℝ :=
  Real.sqrt (1 - v ^ 2) * (w * Real.sin alpha) /
    (1 + v * (w * Real.cos alpha))

/-- Numerator in the original facsimile's squared-speed expression. -/
def speedNumerator (v w alpha : ℝ) : ℝ :=
  v ^ 2 + w ^ 2 + 2 * v * w * Real.cos alpha - (v * w * Real.sin alpha) ^ 2

/-- Outer denominator before squaring; the original facsimile uses `cos alpha`. -/
def speedDenominator (v w alpha : ℝ) : ℝ := 1 + v * (w * Real.cos alpha)

/-- For longitudinal motion, the first component is precisely collinear addition. -/
theorem transformedVx_collinear (v w : ℝ) :
    transformedVx v w 0 = addVelocity v w := by
  simp [transformedVx, addVelocity]

/-- Its transverse component vanishes for longitudinal motion. -/
theorem transformedVy_collinear (v w : ℝ) : transformedVy v w 0 = 0 := by
  simp [transformedVy]

/-- Squared speed by direct substitution. The original facsimile's cosine
outer denominator agrees with this formula. -/
theorem transformed_speed_sq {v w alpha : ℝ} (hv : Admissible v)
    (_hd : speedDenominator v w alpha ≠ 0) :
    transformedVx v w alpha ^ 2 + transformedVy v w alpha ^ 2 =
      speedNumerator v w alpha / speedDenominator v w alpha ^ 2 := by
  have hsquare : Real.sqrt (1 - v ^ 2) ^ 2 = 1 - v ^ 2 :=
    Real.sq_sqrt (one_sub_sq_pos hv).le
  have htrig := Real.sin_sq_add_cos_sq alpha
  simp only [transformedVx, transformedVy, speedNumerator, speedDenominator, div_pow]
  rw [← add_div]
  congr 1
  linear_combination (w * Real.sin alpha) ^ 2 * hsquare + w ^ 2 * htrig

/-- The unsigned square-root statement needs positivity of the denominator and
nonnegativity of the numerator, not merely a nonzero denominator. -/
theorem transformed_speed_sqrt {v w alpha : ℝ} (hv : Admissible v)
    (hD : 0 < speedDenominator v w alpha) (hN : 0 ≤ speedNumerator v w alpha) :
    Real.sqrt (transformedVx v w alpha ^ 2 + transformedVy v w alpha ^ 2) =
      Real.sqrt (speedNumerator v w alpha) / speedDenominator v w alpha := by
  rw [transformed_speed_sq hv hD.ne']
  rw [Real.sqrt_div hN, Real.sqrt_sq hD.le]

lemma abs_velocity_mul_lt_one {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    |v * w| < 1 := by
  rw [abs_lt]
  exact admissible_mul_bounds hv hw

/-- Two sublight inputs make the exact cosine denominator strictly positive. -/
theorem speedDenominator_pos {v w : ℝ} (hv : Admissible v) (hw : Admissible w)
    (alpha : ℝ) : 0 < speedDenominator v w alpha := by
  have hvw := abs_velocity_mul_lt_one hv hw
  have hprod : |v * (w * Real.cos alpha)| < 1 := by
    calc
      |v * (w * Real.cos alpha)| = |v * w| * |Real.cos alpha| := by
        simp only [abs_mul, mul_assoc]
      _ ≤ |v * w| * 1 :=
        mul_le_mul_of_nonneg_left (Real.abs_cos_le_one alpha) (abs_nonneg _)
      _ < 1 := by simpa using hvw
  have hlo := (abs_lt.mp hprod).1
  simp only [speedDenominator]
  linarith

/-- The squared-speed identity itself proves numerator nonnegativity on the
physical signed sublight domain; it is not an undocumented extra assumption. -/
theorem speedNumerator_nonneg {v w : ℝ} (hv : Admissible v) (hw : Admissible w)
    (alpha : ℝ) : 0 ≤ speedNumerator v w alpha := by
  have hD := speedDenominator_pos hv hw alpha
  have hsq := transformed_speed_sq hv hD.ne' (v := v) (w := w) (alpha := alpha)
  have hmul : (transformedVx v w alpha ^ 2 + transformedVy v w alpha ^ 2) *
      speedDenominator v w alpha ^ 2 = speedNumerator v w alpha :=
    (eq_div_iff (pow_ne_zero 2 hD.ne')).mp hsq
  rw [← hmul]
  positivity

/-- Exact unsigned speed on the physical signed sublight domain. -/
theorem transformed_speed_sqrt_sublight {v w : ℝ} (hv : Admissible v)
    (hw : Admissible w) (alpha : ℝ) :
    Real.sqrt (transformedVx v w alpha ^ 2 + transformedVy v w alpha ^ 2) =
      Real.sqrt (speedNumerator v w alpha) / speedDenominator v w alpha :=
  transformed_speed_sqrt hv (speedDenominator_pos hv hw alpha)
    (speedNumerator_nonneg hv hw alpha)

/-- The complementary square gives the exact sublight bound for arbitrary angle. -/
lemma speedDenominator_sq_sub_numerator (v w alpha : ℝ) :
    speedDenominator v w alpha ^ 2 - speedNumerator v w alpha =
      (1 - v ^ 2) * (1 - w ^ 2) := by
  have htrig := Real.sin_sq_add_cos_sq alpha
  simp only [speedDenominator, speedNumerator]
  linear_combination (v ^ 2 * w ^ 2) * htrig

/-- Two-dimensional transformed speed is strictly sublight whenever both inputs are. -/
theorem transformed_speed_sqrt_lt_one {v w : ℝ} (hv : Admissible v)
    (hw : Admissible w) (alpha : ℝ) :
    Real.sqrt (transformedVx v w alpha ^ 2 + transformedVy v w alpha ^ 2) < 1 := by
  have hD := speedDenominator_pos hv hw alpha
  have hN := speedNumerator_nonneg hv hw alpha
  have hdiff := speedDenominator_sq_sub_numerator v w alpha
  have hpos : 0 < (1 - v ^ 2) * (1 - w ^ 2) :=
    mul_pos (one_sub_sq_pos hv) (one_sub_sq_pos hw)
  have hlt : speedNumerator v w alpha < speedDenominator v w alpha ^ 2 := by
    nlinarith
  rw [transformed_speed_sqrt_sublight hv hw alpha]
  apply (div_lt_iff₀ hD).2
  have hs := Real.sqrt_lt_sqrt hN hlt
  rw [Real.sqrt_sq hD.le] at hs
  simpa using hs

/-- The scale equations `p*m=1` and `p=m` determine only `p=±1`.
Choosing the positive value is a separate normalization/orientation step. -/
theorem scale_sign_disjunction {p m : ℝ} (hpm : p * m = 1) (heq : p = m) :
    p = 1 ∨ p = -1 := by
  subst m
  have hp : p ^ 2 = 1 := by nlinarith
  have hfac : (p - 1) * (p + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp hfac with h | h
  · left
    linarith
  · right
    linarith

/-- Square of the sine-denominator Wikisource transcription variant, retained only
as a counterexample target, not as Einstein's published formula. -/
def transcriptionGeneralSpeedSq (v w alpha : ℝ) : ℝ :=
  ((v ^ 2 + w ^ 2 + 2 * v * w * Real.cos alpha) -
    (v * w * Real.sin alpha) ^ 2) / (1 + v * w * Real.sin alpha) ^ 2

/-- At `v=w=1/2`, `alpha=π/2`, direct transformation and the facsimile give
squared speed `7/16`; the transcription-only sine formula gives `7/25`. -/
theorem transcription_p906_counterexample :
    transformedVx (1 / 2) (1 / 2) (Real.pi / 2) ^ 2 +
        transformedVy (1 / 2) (1 / 2) (Real.pi / 2) ^ 2 = 7 / 16 ∧
      transcriptionGeneralSpeedSq (1 / 2) (1 / 2) (Real.pi / 2) = 7 / 25 := by
  have hv : Admissible (1 / 2 : ℝ) := by norm_num [Admissible]
  have hd : speedDenominator (1 / 2) (1 / 2) (Real.pi / 2) ≠ 0 := by
    norm_num [speedDenominator, Real.cos_pi_div_two]
  constructor
  · rw [transformed_speed_sq hv hd]
    norm_num [speedNumerator, speedDenominator, Real.cos_pi_div_two, Real.sin_pi_div_two]
  · norm_num [transcriptionGeneralSpeedSq, Real.cos_pi_div_two, Real.sin_pi_div_two]

end
end PalomarEinstein.E1
