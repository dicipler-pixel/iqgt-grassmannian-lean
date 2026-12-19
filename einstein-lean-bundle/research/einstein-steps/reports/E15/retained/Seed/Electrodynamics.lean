import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
First formal step of the 1905 special-relativity sequence: invariance of the
Minkowski quadratic form under the x-directed Lorentz boost (|v| < 1).
Lean 4.35.0, no added axioms and no `sorry`.
-/

namespace EinsteinSteps

structure Vec4 where
  t : ℝ
  x : ℝ
  y : ℝ
  z : ℝ

/-- Minkowski inner product with time-positive signature (+---). -/
def minkowski (a b : Vec4) : ℝ :=
  a.t * b.t - a.x * b.x - a.y * b.y - a.z * b.z

/-- The Lorentz factor gamma(v) = (1-v²)^{-1/2}, with |v| < 1 in the physical regime. -/
noncomputable def lorentzGamma (v : ℝ) : ℝ := 1 / Real.sqrt (1 - v ^ 2)

/-- Einstein's Lorentz transformation along the first spatial direction. -/
noncomputable def boostX (v : ℝ) (a : Vec4) : Vec4 where
  t := lorentzGamma v * (a.t - v * a.x)
  x := lorentzGamma v * (a.x - v * a.t)
  y := a.y
  z := a.z

/-- The defining normalization gamma(v)^2 (1-v^2) = 1 in the physical regime. -/
lemma gamma_sq_mul_sub (v : ℝ) (hv : |v| < 1) :
    lorentzGamma v ^ 2 * (1 - v ^ 2) = 1 := by
  have hv' : -1 < v ∧ v < 1 := abs_lt.mp hv
  have hp : 0 < (v + 1) * (1 - v) := mul_pos (by linarith) (by linarith)
  have hs : 0 < 1 - v ^ 2 := by nlinarith
  have hgpos : Real.sqrt (1 - v ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hs)
  rw [lorentzGamma]
  field_simp [hgpos]
  exact (Real.sq_sqrt (le_of_lt hs)).symm

/-- The x-boost preserves the Minkowski quadratic form, componentwise. -/
theorem boostX_minkowski (v : ℝ) (hv : |v| < 1) (a b : Vec4) :
    minkowski (boostX v a) (boostX v b) = minkowski a b := by
  calc
    minkowski (boostX v a) (boostX v b) =
        lorentzGamma v ^ 2 * (1 - v ^ 2) * (a.t * b.t - a.x * b.x) -
          a.y * b.y - a.z * b.z := by
      simp only [minkowski, boostX]
      ring
    _ = 1 * (a.t * b.t - a.x * b.x) - a.y * b.y - a.z * b.z := by
      rw [gamma_sq_mul_sub v hv]
    _ = minkowski a b := by simp only [minkowski, one_mul]

/-- The physically admissible velocity interval. -/
def Admissible (v : ℝ) : Prop := |v| < 1

theorem boostX_minkowski_self (v : ℝ) (hv : Admissible v) (a : Vec4) :
    minkowski (boostX v a) (boostX v a) = minkowski a a :=
  boostX_minkowski v hv a a

#print axioms gamma_sq_mul_sub
#print axioms boostX_minkowski
#print axioms boostX_minkowski_self

end EinsteinSteps
