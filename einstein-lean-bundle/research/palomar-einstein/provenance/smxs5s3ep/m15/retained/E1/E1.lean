import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Einstein 1905, special-relativity kinematics

Coordinates `(t,x,y,z)` use `t = V * time`, so the light speed is one and
`v` below denotes ordinary velocity divided by `V`.  The signature is `(+---)`.
This is a modern four-component formulation of the kinematics in §§1--5 of
Einstein's 1905 paper; Einstein himself only displays the spherical light-wave
invariance on p. 901, not the general bilinear Minkowski invariant proved here.
-/

namespace EinsteinSteps.E1

noncomputable section

/-- Four real event coordinates, with the time coordinate already scaled by `V`. -/
@[ext] structure Vec4 where
  t : ℝ
  x : ℝ
  y : ℝ
  z : ℝ

/-- The time-positive Minkowski bilinear form, of signature `(+---)`. -/
def minkowski (a b : Vec4) : ℝ :=
  a.t * b.t - a.x * b.x - a.y * b.y - a.z * b.z

/-- Einstein's `β(v/V)` in units `V = 1`. -/
def lorentzGamma (v : ℝ) : ℝ := 1 / Real.sqrt (1 - v ^ 2)

/-- The physical sublight range in normalized units. -/
def Admissible (v : ℝ) : Prop := |v| < 1

lemma one_sub_sq_pos {v : ℝ} (hv : Admissible v) : 0 < 1 - v ^ 2 := by
  rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
  have hp : 0 < (1 + v) * (1 - v) := mul_pos (by linarith) (by linarith)
  nlinarith

lemma sqrt_one_sub_sq_ne_zero {v : ℝ} (hv : Admissible v) :
    Real.sqrt (1 - v ^ 2) ≠ 0 :=
  ne_of_gt (Real.sqrt_pos.2 (one_sub_sq_pos hv))

lemma lorentzGamma_ne_zero {v : ℝ} (hv : Admissible v) : lorentzGamma v ≠ 0 := by
  simp [lorentzGamma, sqrt_one_sub_sq_ne_zero hv]

/-- Correct normalization: `γ²(1-v²) = 1` when `|v| < 1`.
The seed's `(sqrt * γ)² = 1-v²` is false and is refuted below. -/
lemma gamma_sq_mul {v : ℝ} (hv : Admissible v) :
    (lorentzGamma v) ^ 2 * (1 - v ^ 2) = 1 := by
  have hs : 0 ≤ 1 - v ^ 2 := (one_sub_sq_pos hv).le
  have hsquare : (Real.sqrt (1 - v ^ 2)) ^ 2 = 1 - v ^ 2 := Real.sq_sqrt hs
  have hsqrt := sqrt_one_sub_sq_ne_zero hv
  simp only [lorentzGamma]
  field_simp [hsqrt] ; nlinarith [hsquare]

/-- The seed identity cannot hold for any nonzero admissible velocity. -/
theorem seed_gamma_identity_refuted {v : ℝ} (hv : Admissible v) (hv0 : v ≠ 0) :
    ¬ ((Real.sqrt (1 - v ^ 2) * lorentzGamma v) ^ 2 = 1 - v ^ 2) := by
  intro hfalse
  have hprod : Real.sqrt (1 - v ^ 2) * lorentzGamma v = 1 := by
    simp [lorentzGamma, sqrt_one_sub_sq_ne_zero hv]
  rw [hprod] at hfalse
  have hvsq : v ^ 2 = 0 := by nlinarith
  exact hv0 (sq_eq_zero_iff.mp hvsq)

@[simp] lemma lorentzGamma_neg (v : ℝ) : lorentzGamma (-v) = lorentzGamma v := by
  simp only [lorentzGamma]
  congr 2
  ring

/-- A boost with an initially arbitrary scale `g`; `g = γ(v)` is supplied below. -/
def boostWith (g v : ℝ) (a : Vec4) : Vec4 where
  t := g * (a.t - v * a.x)
  x := g * (a.x - v * a.t)
  y := a.y
  z := a.z

/-- Einstein's final transformation on p. 902, normalized to `V = 1`. -/
def boostX (v : ℝ) (a : Vec4) : Vec4 := boostWith (lorentzGamma v) v a

/-- The exact algebraic content of boost invariance, before substituting `γ`. -/
theorem boostWith_minkowski {g v : ℝ} (hg : g ^ 2 * (1 - v ^ 2) = 1)
    (a b : Vec4) :
    minkowski (boostWith g v a) (boostWith g v b) = minkowski a b := by
  simp only [minkowski, boostWith]
  linear_combination (a.t * b.t - a.x * b.x) * hg

/-- The Lorentz boost preserves the complete bilinear `(+---)` invariant. -/
theorem boostX_minkowski {v : ℝ} (hv : Admissible v) (a b : Vec4) :
    minkowski (boostX v a) (boostX v b) = minkowski a b :=
  boostWith_minkowski (gamma_sq_mul hv) a b

/-- In particular the quadratic spacetime interval is preserved. -/
theorem boostX_interval {v : ℝ} (hv : Admissible v) (a : Vec4) :
    minkowski (boostX v a) (boostX v a) = minkowski a a :=
  boostX_minkowski hv a a

/-- Einstein's spherical-wave statement (p. 901), in null-cone form. -/
theorem boostX_lightCone_iff {v : ℝ} (hv : Admissible v) (a : Vec4) :
    minkowski (boostX v a) (boostX v a) = 0 ↔ minkowski a a = 0 := by
  rw [boostX_interval hv]

/-- Time coordinates after a boost have the exact linear difference formula. -/
theorem boost_time_difference (v : ℝ) (a b : Vec4) :
    (boostX v a).t - (boostX v b).t =
      lorentzGamma v * ((a.t - b.t) - v * (a.x - b.x)) := by
  simp only [boostX, boostWith]
  ring

/-- Two events simultaneous in one frame, spatially separated along the boost,
are not simultaneous in a nontrivially boosted frame. -/
theorem boost_changes_simultaneity {v : ℝ} (hv : Admissible v) (hv0 : v ≠ 0)
    {a b : Vec4} (ht : a.t = b.t) (hx : a.x ≠ b.x) (hboost :
      (boostX v a).t = (boostX v b).t) : False := by
  change lorentzGamma v * (a.t - v * a.x) =
    lorentzGamma v * (b.t - v * b.x) at hboost
  have harg : a.t - v * a.x = b.t - v * b.x :=
    mul_left_cancel₀ (lorentzGamma_ne_zero hv) hboost
  have hvdiff : v * (a.x - b.x) = 0 := by
    rw [ht] at harg
    nlinarith
  exact hx (sub_eq_zero.mp ((mul_eq_zero.mp hvdiff).resolve_left hv0))

lemma boost_inverse_t {v : ℝ} (hv : Admissible v) (a : Vec4) :
    (boostX (-v) (boostX v a)).t = a.t := by
  simp only [boostX, boostWith, lorentzGamma_neg]
  linear_combination a.t * gamma_sq_mul hv

lemma boost_inverse_x {v : ℝ} (hv : Admissible v) (a : Vec4) :
    (boostX (-v) (boostX v a)).x = a.x := by
  simp only [boostX, boostWith, lorentzGamma_neg]
  linear_combination a.x * gamma_sq_mul hv

/-- A boost with `-v` is the inverse of the boost with `v`. -/
theorem boostX_inverse {v : ℝ} (hv : Admissible v) (a : Vec4) :
    boostX (-v) (boostX v a) = a := by
  apply Vec4.ext
  · exact boost_inverse_t hv a
  · exact boost_inverse_x hv a
  · rfl
  · rfl

/-- The p. 904 clock-rate relation at the moving origin `x = vt`. -/
theorem boost_moving_clock_time {v : ℝ} (hv : Admissible v) (t : ℝ) :
    (boostX v ⟨t, v * t, 0, 0⟩).t = t * Real.sqrt (1 - v ^ 2) := by
  have hsquare : (Real.sqrt (1 - v ^ 2)) ^ 2 = 1 - v ^ 2 :=
    Real.sq_sqrt (one_sub_sq_pos hv).le
  have hsqrt := sqrt_one_sub_sq_ne_zero hv
  change (1 / Real.sqrt (1 - v ^ 2)) * (t - v * (v * t)) =
    t * Real.sqrt (1 - v ^ 2)
  field_simp [hsqrt]
  linear_combination (-t) * hsquare

/-- Collinear velocity composition in normalized units. -/
def addVelocity (v w : ℝ) : ℝ := (v + w) / (1 + v * w)

lemma admissible_mul_bounds {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    -1 < v * w ∧ v * w < 1 := by
  rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
  rcases abs_lt.mp hw with ⟨hwlo, hwhi⟩
  have hpp : 0 < (1 + v) * (1 + w) := mul_pos (by linarith) (by linarith)
  have hpm : 0 < (1 + v) * (1 - w) := mul_pos (by linarith) (by linarith)
  have hmp : 0 < (1 - v) * (1 + w) := mul_pos (by linarith) (by linarith)
  have hmm : 0 < (1 - v) * (1 - w) := mul_pos (by linarith) (by linarith)
  constructor <;> nlinarith

lemma addVelocity_denom_pos {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    0 < 1 + v * w := by
  have h := admissible_mul_bounds hv hw
  linarith [h.1]

@[simp] theorem addVelocity_comm (v w : ℝ) :
    addVelocity v w = addVelocity w v := by
  simp only [addVelocity]
  ring

/-- Two admissible collinear velocities compose to an admissible velocity. -/
theorem addVelocity_admissible {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    Admissible (addVelocity v w) := by
  have hd := addVelocity_denom_pos hv hw
  have hpp : 0 < (1 + v) * (1 + w) := by
    rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
    rcases abs_lt.mp hw with ⟨hwlo, hwhi⟩
    exact mul_pos (by linarith) (by linarith)
  have hmm : 0 < (1 - v) * (1 - w) := by
    rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
    rcases abs_lt.mp hw with ⟨hwlo, hwhi⟩
    exact mul_pos (by linarith) (by linarith)
  apply abs_lt.mpr
  constructor
  · apply (lt_div_iff₀ hd).2
    nlinarith
  · apply (div_lt_iff₀ hd).2
    nlinarith

/-- Composition with normalized light speed on the left leaves light speed fixed. -/
theorem addVelocity_light_left {w : ℝ} (hd : 1 + w ≠ 0) :
    addVelocity 1 w = 1 := by
  simp only [addVelocity]
  field_simp [hd]

@[simp] theorem addVelocity_zero_left (w : ℝ) : addVelocity 0 w = w := by
  simp [addVelocity]

/-- First component of Einstein's two-dimensional velocity transformation, p. 905. -/
def transformedVx (v w alpha : ℝ) : ℝ :=
  (v + w * Real.cos alpha) / (1 + v * (w * Real.cos alpha))

/-- Second component of Einstein's two-dimensional velocity transformation, p. 905. -/
def transformedVy (v w alpha : ℝ) : ℝ :=
  Real.sqrt (1 - v ^ 2) * (w * Real.sin alpha) /
    (1 + v * (w * Real.cos alpha))

/-- For longitudinal motion, the first component is precisely collinear addition. -/
theorem transformedVx_collinear (v w : ℝ) :
    transformedVx v w 0 = addVelocity v w := by
  simp [transformedVx, addVelocity]

/-- Its transverse component vanishes for longitudinal motion. -/
theorem transformedVy_collinear (v w : ℝ) : transformedVy v w 0 = 0 := by
  simp [transformedVy]

/-- Squared-speed formula obtained by direct substitution into Einstein's p. 905
motion equations. Its denominator uses `cos α`, exactly as in the original
facsimile (PDF p. 16, printed p. 906). The Wikisource transcription instead
has `sin α` there; that transcription defect is isolated below. -/
theorem transformed_speed_sq {v w alpha : ℝ} (hv : Admissible v)
    (_hd : 1 + v * (w * Real.cos alpha) ≠ 0) :
    (transformedVx v w alpha) ^ 2 + (transformedVy v w alpha) ^ 2 =
      ((v ^ 2 + w ^ 2 + 2 * v * w * Real.cos alpha) -
        (v * w * Real.sin alpha) ^ 2) /
        (1 + v * (w * Real.cos alpha)) ^ 2 := by
  have hsquare : (Real.sqrt (1 - v ^ 2)) ^ 2 = 1 - v ^ 2 :=
    Real.sq_sqrt (one_sub_sq_pos hv).le
  have htrig := Real.sin_sq_add_cos_sq alpha
  simp only [transformedVx, transformedVy, div_pow]
  rw [← add_div]
  congr 1
  linear_combination (w * Real.sin alpha) ^ 2 * hsquare + w ^ 2 * htrig

/-- Square of the general speed formula in the Wikisource transcription of
p. 906, where the outer denominator incorrectly uses `sin α`. The original
facsimile correctly uses `cos α` and agrees with `transformed_speed_sq`.
This transcription-only version is retained solely to refute the transcription,
not to attribute an error to Einstein or to the 1905 publication. -/
def transcriptionGeneralSpeedSq (v w alpha : ℝ) : ℝ :=
  ((v ^ 2 + w ^ 2 + 2 * v * w * Real.cos alpha) -
    (v * w * Real.sin alpha) ^ 2) / (1 + v * w * Real.sin alpha) ^ 2

/-- At `v = w = 1/2` and `alpha = pi/2`, direct transformation and the original
facsimile give squared speed `7/16` (speed `√7/4`). The Wikisource-transcription
formula alone gives `7/25` (speed `√7/5`). -/
theorem transcription_p906_counterexample :
    (transformedVx (1 / 2) (1 / 2) (Real.pi / 2)) ^ 2 +
        (transformedVy (1 / 2) (1 / 2) (Real.pi / 2)) ^ 2 = 7 / 16 ∧
      transcriptionGeneralSpeedSq (1 / 2) (1 / 2) (Real.pi / 2) = 7 / 25 := by
  have hv : Admissible (1 / 2 : ℝ) := by norm_num [Admissible]
  have hd : 1 + (1 / 2 : ℝ) * ((1 / 2 : ℝ) * Real.cos (Real.pi / 2)) ≠ 0 := by
    norm_num [Real.cos_pi_div_two]
  constructor
  · rw [transformed_speed_sq hv hd]
    norm_num [Real.cos_pi_div_two, Real.sin_pi_div_two]
  · norm_num [transcriptionGeneralSpeedSq, Real.cos_pi_div_two, Real.sin_pi_div_two]

#print axioms gamma_sq_mul
#print axioms seed_gamma_identity_refuted
#print axioms boostX_minkowski
#print axioms boost_changes_simultaneity
#print axioms boostX_inverse
#print axioms boost_moving_clock_time
#print axioms addVelocity_admissible
#print axioms transformed_speed_sq
#print axioms transcription_p906_counterexample

end
end EinsteinSteps.E1
