/-
E3: explicit finite metric fragment of Einstein--Grossmann (1913), sections 1--2.

Lean coordinates are zero-based: 0,1,2 correspond to the printed 1,2,3,
and 3 corresponds to the printed 4. `entwurfMetric` is covariant `g`, not
its inverse. The section-2 signature is (-,-,-,+), with `g_44 = c²`.
These matrix identities are not the Entwurf field equations and do not
assert general covariance. The opposite local-sign display in section 3
is an unresolved edition/convention issue, not identified with this metric.
-/
import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace PalomarEinstein.E3

open scoped BigOperators

/-- Covariant static/customary-relativity fundamental tensor from section 2. -/
def entwurfMetric (c : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![-1, -1, -1, c ^ 2]

/-- Independently written reciprocal contravariant tensor, exposing `g^44`. -/
noncomputable def entwurfInverse (c : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![-1, -1, -1, (c ^ 2)⁻¹]

/-- Full quadratic form `∑ij gij vi vj`, including off-diagonal sums. -/
def metricQuadratic (g : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) : ℝ :=
  ∑ i, ∑ j, v i * g i j * v j

@[simp] theorem entwurfMetric_00 (c : ℝ) : entwurfMetric c 0 0 = -1 := by
  norm_num [entwurfMetric]

@[simp] theorem entwurfMetric_33 (c : ℝ) : entwurfMetric c 3 3 = c ^ 2 := by
  norm_num [entwurfMetric]

@[simp] theorem entwurfMetric_03 (c : ℝ) : entwurfMetric c 0 3 = 0 := by
  norm_num [entwurfMetric]

@[simp] theorem entwurfInverse_33 (c : ℝ) :
    entwurfInverse c 3 3 = (c ^ 2)⁻¹ := by
  norm_num [entwurfInverse]

theorem entwurfMetric_transpose (c : ℝ) :
    (entwurfMetric c).transpose = entwurfMetric c := by
  exact Matrix.diagonal_transpose _

/-- In this explicit convention, `det g = -c²`. -/
theorem entwurfMetric_det (c : ℝ) : (entwurfMetric c).det = -c ^ 2 := by
  simp [entwurfMetric, Matrix.det_diagonal, Fin.prod_univ_four]

/-- Nonsingularity is exactly the retained `c≠0` hypothesis. -/
theorem entwurfMetric_det_ne_zero_iff (c : ℝ) :
    (entwurfMetric c).det ≠ 0 ↔ c ≠ 0 := by
  rw [entwurfMetric_det]
  constructor
  · intro h hc
    apply h
    rw [hc]
    norm_num
  · intro hc
    exact neg_ne_zero.mpr (pow_ne_zero 2 hc)

/-- `g⁻¹g=1`; `c≠0` is essential for the temporal inverse entry. -/
theorem entwurfInverse_mul_metric (c : ℝ) (hc : c ≠ 0) :
    entwurfInverse c * entwurfMetric c = 1 := by
  simp only [entwurfInverse, entwurfMetric, Matrix.diagonal_mul_diagonal]
  rw [Matrix.diagonal_eq_one]
  funext i
  fin_cases i <;> simp [hc]

/-- `gg⁻¹=1` as an independent orientation check. -/
theorem entwurfMetric_mul_inverse (c : ℝ) (hc : c ≠ 0) :
    entwurfMetric c * entwurfInverse c = 1 := by
  simp only [entwurfInverse, entwurfMetric, Matrix.diagonal_mul_diagonal]
  rw [Matrix.diagonal_eq_one]
  funext i
  fin_cases i <;> simp [hc]

/-- The displayed matrix is the unique left inverse of this finite metric. -/
theorem entwurfInverse_unique_left (c : ℝ) (hc : c ≠ 0)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (hB : B * entwurfMetric c = 1) :
    B = entwurfInverse c := by
  calc
    B = B * 1 := by simp
    _ = B * (entwurfMetric c * entwurfInverse c) := by
      rw [entwurfMetric_mul_inverse c hc]
    _ = (B * entwurfMetric c) * entwurfInverse c := by rw [Matrix.mul_assoc]
    _ = 1 * entwurfInverse c := by rw [hB]
    _ = entwurfInverse c := by simp

/-- It is also the unique right inverse, so no index/order swap is hidden. -/
theorem entwurfInverse_unique_right (c : ℝ) (hc : c ≠ 0)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (hB : entwurfMetric c * B = 1) :
    B = entwurfInverse c := by
  calc
    B = 1 * B := by simp
    _ = (entwurfInverse c * entwurfMetric c) * B := by
      rw [entwurfInverse_mul_metric c hc]
    _ = entwurfInverse c * (entwurfMetric c * B) := by rw [Matrix.mul_assoc]
    _ = entwurfInverse c * 1 := by rw [hB]
    _ = entwurfInverse c := by simp

/-- The section-2 line element is `-dx²-dy²-dz²+c²dt²`, not its negative. -/
theorem entwurfMetric_quadratic (c dx dy dz dt : ℝ) :
    metricQuadratic (entwurfMetric c) ![dx, dy, dz, dt] =
      -dx ^ 2 - dy ^ 2 - dz ^ 2 + c ^ 2 * dt ^ 2 := by
  simp [metricQuadratic, entwurfMetric, Fin.sum_univ_four]
  ring

end PalomarEinstein.E3
