import PalomarEinstein.E5.Lorentz
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Lawson coefficient and signature conventions

Section XIX supplies only an algebraic mass-ratio step.  Appendix II's
four-square identity is deliberately complex-valued because `x4 = i*c*t`.
Section XXV's Gaussian coefficients are covariant metric coefficients with a
factor two on off-diagonal terms; no inverse metric or curvature is defined.
-/

namespace PalomarEinstein.E5Lawson

open Real

noncomputable section

/-- Section XIX: in a fixed field `g`, `m_g*g = m_i*a` gives the universal
ratio `m_g/m_i = a/g`, assuming the stated denominators are nonzero. -/
theorem gravitational_inertial_ratio {mᵢ m_g a g : ℝ}
    (hmi : mᵢ ≠ 0) (hg : g ≠ 0) (h : m_g * g = mᵢ * a) :
    m_g / mᵢ = a / g := by
  field_simp [hmi, hg]
  linear_combination h

/-- Appendix II's four-coordinate sum uses the *complex* `x₄ = ict`. -/
def complexEuclideanInterval (c : ℝ) (e : Event) : ℂ :=
  (e.x : ℂ) ^ 2 + (e.y : ℂ) ^ 2 + (e.z : ℂ) ^ 2 +
    (Complex.I * (c : ℂ) * (e.t : ℂ)) ^ 2

def complexMinkowskiInterval (c : ℝ) (e : Event) : ℂ :=
  (e.x : ℂ) ^ 2 + (e.y : ℂ) ^ 2 + (e.z : ℂ) ^ 2 -
    (c : ℂ) ^ 2 * (e.t : ℂ) ^ 2

/-- Appendix II (12) is formally Euclidean only after imaginary time is used;
it is not a positive-definite metric on real `(x,y,z,t)`. -/
theorem imaginary_time_identity (c : ℝ) (e : Event) :
    complexEuclideanInterval c e = complexMinkowskiInterval c e := by
  have hsquare : (Complex.I * (c : ℂ) * (e.t : ℂ)) ^ 2 =
      -((c : ℂ) * (e.t : ℂ)) ^ 2 := by
    calc
      (Complex.I * (c : ℂ) * (e.t : ℂ)) ^ 2
          = Complex.I ^ 2 * ((c : ℂ) * (e.t : ℂ)) ^ 2 := by ring
      _ = -((c : ℂ) * (e.t : ℂ)) ^ 2 := by rw [Complex.I_sq]; ring
  simp only [complexEuclideanInterval, complexMinkowskiInterval, hsquare]
  ring

/-- Section XXV's two-dimensional Gaussian coefficients are covariant metric
components, not inverse-metric components; off-diagonal terms carry factor 2. -/
def gaussianLineElement2 (g₁₁ g₁₂ g₂₂ du dv : ℝ) : ℝ :=
  g₁₁ * du ^ 2 + 2 * g₁₂ * du * dv + g₂₂ * dv ^ 2

theorem gaussian_cartesian (du dv : ℝ) :
    gaussianLineElement2 1 0 1 du dv = du ^ 2 + dv ^ 2 := by
  simp [gaussianLineElement2]

/-- A real-coordinate four-square with the same real `c*t` entry, included
only to distinguish it from Appendix II's complex substitution. -/
def realCoordinateEuclideanInterval (c : ℝ) (e : Event) : ℝ :=
  e.x ^ 2 + e.y ^ 2 + e.z ^ 2 + c ^ 2 * e.t ^ 2

/-- At the purely temporal unit event the real Minkowski interval is `-1`,
whereas the real-coordinate four-square is `1`: imaginary time is essential
to the algebraic Euclidean rewriting and does not make the real form definite. -/
theorem real_minkowski_not_euclidean :
    interval 1 ⟨0, 0, 0, 1⟩ ≠ realCoordinateEuclideanInterval 1 ⟨0, 0, 0, 1⟩ := by
  norm_num [interval, realCoordinateEuclideanInterval]

/-- Dropping the covariant off-diagonal factor two gives `1`, not the correct
value `2`, for this elementary non-Cartesian quadratic form. -/
theorem gaussian_offDiagonal_factor_two_control :
    gaussianLineElement2 0 1 0 1 1 ≠
      (0 : ℝ) * 1 ^ 2 + 1 * 1 * 1 + 0 * 1 ^ 2 := by
  norm_num [gaussianLineElement2]

#print axioms PalomarEinstein.E5Lawson.gravitational_inertial_ratio
#print axioms PalomarEinstein.E5Lawson.imaginary_time_identity
#print axioms PalomarEinstein.E5Lawson.real_minkowski_not_euclidean
#print axioms PalomarEinstein.E5Lawson.gaussian_cartesian
#print axioms PalomarEinstein.E5Lawson.gaussian_offDiagonal_factor_two_control

end
end PalomarEinstein.E5Lawson
