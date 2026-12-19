import PalomarEinstein.E1.Minkowski
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Einstein 1905: normalized kinematics

Coordinates `(t,x,y,z)` use `t = V * time`; consequently all velocities below
are divided by `V`, and the signed sublight domain is `|v| < 1`. The signature
is `(+---)`. This is a modern finite-coordinate rendering of the kinematics in
§§1--5 of the 1905 paper, not a claim that Einstein used Minkowski's later
geometric formulation. Full bilinear invariance is a proof strengthening of the
printed spherical-light-wave calculation.
-/

namespace PalomarEinstein.E1

noncomputable section

/-- Four real event coordinates, with time already multiplied by light speed. -/
@[ext] structure Vec4 where
  t : ℝ
  x : ℝ
  y : ℝ
  z : ℝ

/-- Embed the historical four coordinates into the reusable two-transverse block. -/
def toEvent (a : Vec4) : Minkowski.Event 2 := ⟨a.t, a.x, ![a.y, a.z]⟩

/-- The time-positive Minkowski bilinear form, of signature `(+---)`. -/
def minkowski (a b : Vec4) : ℝ :=
  a.t * b.t - a.x * b.x - a.y * b.y - a.z * b.z

@[simp] lemma form_toEvent (a b : Vec4) :
    Minkowski.form (toEvent a) (toEvent b) = minkowski a b := by
  simp [toEvent, Minkowski.form, minkowski, Fin.sum_univ_two]
  ring

/-- Einstein's `β(v/V)` in normalized units. -/
def lorentzGamma (v : ℝ) : ℝ := 1 / Real.sqrt (1 - v ^ 2)

/-- The signed physical sublight range in normalized units. -/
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

lemma lorentzGamma_pos {v : ℝ} (hv : Admissible v) : 0 < lorentzGamma v := by
  exact one_div_pos.mpr (Real.sqrt_pos.2 (one_sub_sq_pos hv))

/-- Correct normalization: `γ²(1-v²) = 1` on the signed sublight interval. -/
lemma gamma_sq_mul {v : ℝ} (hv : Admissible v) :
    lorentzGamma v ^ 2 * (1 - v ^ 2) = 1 := by
  have hs : 0 ≤ 1 - v ^ 2 := (one_sub_sq_pos hv).le
  have hsquare : Real.sqrt (1 - v ^ 2) ^ 2 = 1 - v ^ 2 := Real.sq_sqrt hs
  have hsqrt := sqrt_one_sub_sq_ne_zero hv
  simp only [lorentzGamma]
  field_simp [hsqrt]
  nlinarith [hsquare]

/-- The initial seed identity is false at every nonzero admissible velocity. -/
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

@[simp] lemma boostWith_toEvent (g v : ℝ) (a : Vec4) :
    Minkowski.boostWith g v (toEvent a) = toEvent (boostWith g v a) := rfl

/-- Einstein's final transformation on p. 902, normalized to `V = 1`. -/
def boostX (v : ℝ) (a : Vec4) : Vec4 := boostWith (lorentzGamma v) v a

/-- The historical wrapper actually reuses the arbitrary-transverse foundation theorem. -/
theorem boostWith_minkowski {g v : ℝ} (hg : g ^ 2 * (1 - v ^ 2) = 1)
    (a b : Vec4) :
    minkowski (boostWith g v a) (boostWith g v b) = minkowski a b := by
  have h := Minkowski.boostWith_form hg (toEvent a) (toEvent b)
  simpa only [boostWith_toEvent, form_toEvent] using h

/- No null-cone claim is made for an arbitrary `g`: with fixed transverse
coordinates the normalization hypothesis in `boostWith_minkowski` is essential. -/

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

/-- Nonzero boosts destroy simultaneity along a spatially separated boost direction. -/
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
  have hsquare : Real.sqrt (1 - v ^ 2) ^ 2 = 1 - v ^ 2 :=
    Real.sq_sqrt (one_sub_sq_pos hv).le
  have hsqrt := sqrt_one_sub_sq_ne_zero hv
  change (1 / Real.sqrt (1 - v ^ 2)) * (t - v * (v * t)) =
    t * Real.sqrt (1 - v ^ 2)
  field_simp [hsqrt]
  linear_combination (-t) * hsquare

end
end PalomarEinstein.E1
