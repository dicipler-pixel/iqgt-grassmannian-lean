import Mathlib.Analysis.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators Matrix

namespace EinsteinSteps.E13

/-- Coordinates `(u,x,y,z)` with `u = ct`; the metric signature is `(+,-,-,-)`. -/
abbrev Event := Fin 4 → ℝ

/-- Minkowski's quadratic expression after the rescaling `u = ct`. -/
def interval (q : Event) : ℝ :=
  q 0 ^ 2 - q 1 ^ 2 - q 2 ^ 2 - q 3 ^ 2

/-- A boost in the `x` direction, with an explicitly supplied normalization. -/
def boost (β γ : ℝ) (q : Event) : Event
  | 0 => γ * (q 0 - β * q 1)
  | 1 => γ * (q 1 - β * q 0)
  | 2 => q 2
  | 3 => q 3

/-- Minkowski's quadratic expression is invariant under a normalized boost. -/
theorem interval_boost (β γ : ℝ) (q : Event)
    (hγ : γ ^ 2 * (1 - β ^ 2) = 1) :
    interval (boost β γ q) = interval q := by
  calc
    interval (boost β γ q) =
        γ ^ 2 * (1 - β ^ 2) * (q 0 ^ 2 - q 1 ^ 2) - q 2 ^ 2 - q 3 ^ 2 := by
          simp only [interval, boost]
          ring
    _ = interval q := by rw [hγ, one_mul]; rfl

/-- Under `|β| < 1`, the reciprocal square root supplies the normalization. -/
theorem boost_normalization_exists {β : ℝ} (hβ : |β| < 1) :
    ∃ γ : ℝ, 0 < γ ∧ γ ^ 2 * (1 - β ^ 2) = 1 := by
  have hpos : 0 < 1 - β ^ 2 := by
    have hsq : β ^ 2 < 1 := (sq_lt_one_iff_abs_lt_one β).2 hβ
    linarith
  let a : ℝ := 1 - β ^ 2
  let γ : ℝ := (Real.sqrt a)⁻¹
  have ha : 0 < a := hpos
  have hsqrt : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  have hsquare : (Real.sqrt a) ^ 2 = a := Real.sq_sqrt (le_of_lt ha)
  refine ⟨γ, inv_pos.2 hsqrt, ?_⟩
  dsimp [γ, a]
  field_simp [ne_of_gt hsqrt]
  exact hsquare.symm

/-- Number of curvature components: symmetric products of the `n choose 2`
area elements, less one cyclic identity for each four-element index subset. -/
def curvatureComponents (n : ℚ) : ℚ :=
  let m := n * (n - 1) / 2
  m * (m + 1) / 2 - n * (n - 1) * (n - 2) * (n - 3) / 24

theorem curvatureComponents_formula (n : ℚ) :
    curvatureComponents n = n ^ 2 * (n ^ 2 - 1) / 12 := by
  simp only [curvatureComponents]
  ring

example : curvatureComponents 1 = 0 := by norm_num [curvatureComponents]
example : curvatureComponents 2 = 1 := by norm_num [curvatureComponents]
example : curvatureComponents 3 = 6 := by norm_num [curvatureComponents]
example : curvatureComponents 4 = 20 := by norm_num [curvatureComponents]

/-- The diagonal Minkowski matrix, again in `(u,x,y,z)` order. -/
def minkowskiMatrix : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1, -1, -1, -1]

/-- The indefinite Minkowski metric is its own inverse: positivity is not needed. -/
theorem minkowskiMatrix_mul_self : minkowskiMatrix * minkowskiMatrix = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [minkowskiMatrix, Matrix.mul_apply, Fin.sum_univ_four]

theorem minkowskiMatrix_det : minkowskiMatrix.det = -1 := by
  simp [minkowskiMatrix, Matrix.det_diagonal, Fin.prod_univ_four]

#print axioms EinsteinSteps.E13.interval_boost
#print axioms EinsteinSteps.E13.boost_normalization_exists
#print axioms EinsteinSteps.E13.curvatureComponents_formula
#print axioms EinsteinSteps.E13.minkowskiMatrix_mul_self
#print axioms EinsteinSteps.E13.minkowskiMatrix_det

end EinsteinSteps.E13
