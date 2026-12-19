/-
E3: formally checked fragments of Einstein (1907), §18, and
Einstein--Grossmann (1913), §§1--2.

Coordinates in the Entwurf definitions are zero-based Lean coordinates:
0,1,2 correspond to Einstein's 1,2,3 and 3 corresponds to Einstein's 4.
`entwurfMetric` is the covariant metric g, not its inverse.
The signature in Entwurf §2 is (-,-,-,+), with g_44 = c^2.
No general-covariance or gravitational-field-equation result is asserted here.
-/
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases

namespace EinsteinSteps.E3

open scoped BigOperators

/-- Einstein's first-order local-time formula (1907), equation (30).
Here `τ` is system time at the origin, `γ` acceleration, `ξ` position,
and `c` the constant limiting speed.  The relation is NOT exact hyperbolic motion. -/
noncomputable def acceleratedLocalTime (τ γ ξ c : ℝ) : ℝ :=
  τ * (1 + γ * ξ / c ^ 2)

/-- The first-order simultaneity relation and v=γτ imply equation (30).
The proof is elementary field algebra.  The 1908 Berichtigungen explicitly say
that v=γτ holds only in first approximation. -/
theorem localTime_of_firstOrder_simultaneity
    (σ τ v γ ξ c : ℝ) (hc : c ≠ 0)
    (hsim : σ - v * ξ / c ^ 2 = τ) (hv : v = γ * τ) :
    σ = acceleratedLocalTime τ γ ξ c := by
  have hσ : σ = τ + v * ξ / c ^ 2 := by linarith
  rw [hσ, hv]
  unfold acceleratedLocalTime
  field_simp [hc]

/-- Equation (30a), using the potential relation Φ=γξ from 1907 §18. -/
theorem gravitationalLocalTime
    (τ γ ξ Φ c : ℝ) (hΦ : Φ = γ * ξ) :
    acceleratedLocalTime τ γ ξ c = τ * (1 + Φ / c ^ 2) := by
  simp [acceleratedLocalTime, hΦ]

/-- The local-time/system-time rate factor, with the needed nonzero denominator. -/
theorem localTime_rate_factor
    (τ γ ξ c : ℝ) (hτ : τ ≠ 0) :
    acceleratedLocalTime τ γ ξ c / τ = 1 + γ * ξ / c ^ 2 := by
  unfold acceleratedLocalTime
  field_simp [hτ]

/-- The precise difference between the exponential formula discussed on p. 457
and the retained first-order equation (30). -/
theorem exponential_minus_firstOrder
    (τ γ ξ c : ℝ) :
    τ * Real.exp (γ * ξ / c ^ 2) - acceleratedLocalTime τ γ ξ c =
      τ * (Real.exp (γ * ξ / c ^ 2) - (1 + γ * ξ / c ^ 2)) := by
  unfold acceleratedLocalTime
  ring

/-- For positive τ and nonzero u=γξ/c², the exponential is strictly larger
than its two-term truncation.  This formalizes the approximation warning;
it is not a claim that Einstein asserted equality of these two expressions. -/
theorem exponential_firstOrder_gap_positive
    (τ γ ξ c : ℝ) (hτ : 0 < τ) (hu : γ * ξ / c ^ 2 ≠ 0) :
    0 < τ * Real.exp (γ * ξ / c ^ 2) - acceleratedLocalTime τ γ ξ c := by
  rw [exponential_minus_firstOrder]
  have h := Real.add_one_lt_exp hu
  have hgap : 0 < Real.exp (γ * ξ / c ^ 2) - (1 + γ * ξ / c ^ 2) := by
    linarith
  exact mul_pos hτ hgap

/-- The fixed-position derivative of equation (30).
At fixed γ, ξ, c, this supplies dσ/dτ=1+γξ/c², the relation
whose reciprocal operator form was corrected in the 1908 Berichtigungen. -/
theorem hasDerivAt_acceleratedLocalTime_tau (τ γ ξ c : ℝ) :
    HasDerivAt (fun t : ℝ => acceleratedLocalTime t γ ξ c)
      (1 + γ * ξ / c ^ 2) τ := by
  unfold acceleratedLocalTime
  simpa using (hasDerivAt_id τ).mul_const (1 + γ * ξ / c ^ 2)

/-- Coordinate-effective speed in 1907 §20, written in the paper's notation. -/
noncomputable def effectiveLightSpeed (c Φ : ℝ) : ℝ :=
  c * (1 + Φ / c ^ 2)

/-- Normalization check for the effective-speed expression; c≠0 is explicit. -/
theorem effectiveLightSpeed_eq_add_div (c Φ : ℝ) (hc : c ≠ 0) :
    effectiveLightSpeed c Φ = c + Φ / c := by
  unfold effectiveLightSpeed
  field_simp [hc]

/-- Entwurf §2: covariant static/customary-relativity fundamental tensor.
The first three diagonal entries are -1 and g_44=c². -/
def entwurfMetric (c : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![-1, -1, -1, c ^ 2]

/-- The reciprocal contravariant tensor, written independently to expose g^44. -/
noncomputable def entwurfInverse (c : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![-1, -1, -1, (c ^ 2)⁻¹]

/-- Full quadratic form ∑μν gμν dxμdxν, without suppressing off-diagonal sums. -/
def metricQuadratic (g : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) : ℝ :=
  ∑ i, ∑ j, v i * g i j * v j

theorem entwurfMetric_transpose (c : ℝ) :
    (entwurfMetric c).transpose = entwurfMetric c := by
  exact Matrix.diagonal_transpose _

/-- det g=-c² in this explicit signature convention. -/
theorem entwurfMetric_det (c : ℝ) : (entwurfMetric c).det = -c ^ 2 := by
  simp [entwurfMetric, Matrix.det_diagonal, Fin.prod_univ_four]

/-- g⁻¹g=1; c≠0 is essential for the g⁴⁴ entry. -/
theorem entwurfInverse_mul_metric (c : ℝ) (hc : c ≠ 0) :
    entwurfInverse c * entwurfMetric c = 1 := by
  simp only [entwurfInverse, entwurfMetric, Matrix.diagonal_mul_diagonal]
  rw [Matrix.diagonal_eq_one]
  funext i
  fin_cases i <;> simp [hc]

/-- gg⁻¹=1 as an independent orientation check. -/
theorem entwurfMetric_mul_inverse (c : ℝ) (hc : c ≠ 0) :
    entwurfMetric c * entwurfInverse c = 1 := by
  simp only [entwurfInverse, entwurfMetric, Matrix.diagonal_mul_diagonal]
  rw [Matrix.diagonal_eq_one]
  funext i
  fin_cases i <;> simp [hc]

/-- The Entwurf line element is -dx²-dy²-dz²+c²dt², not the opposite signature. -/
theorem entwurfMetric_quadratic (c dx dy dz dt : ℝ) :
    metricQuadratic (entwurfMetric c) ![dx, dy, dz, dt] =
      -dx ^ 2 - dy ^ 2 - dz ^ 2 + c ^ 2 * dt ^ 2 := by
  simp [metricQuadratic, entwurfMetric, Fin.sum_univ_four]
  ring

/-- Entwurf §1 Hamiltonian H=-m√(c²-q²), with q²=ẋ²+ẏ²+ż². -/
noncomputable def staticHamiltonian (m c q : ℝ) : ℝ :=
  -m * Real.sqrt (c ^ 2 - q ^ 2)

/-- The force factor multiplying ∂c/∂x in equation (3), before its rest limit. -/
noncomputable def staticForce (m c q cGradient : ℝ) : ℝ :=
  -m * c * cGradient / Real.sqrt (c ^ 2 - q ^ 2)

/-- At q=0 and c>0 the force is -m∂c/∂x, exactly the printed sign in §1. -/
theorem staticForce_at_rest (m c cGradient : ℝ) (hc : 0 < c) :
    staticForce m c 0 cGradient = -m * cGradient := by
  have hsqrt : Real.sqrt (c ^ 2 - (0 : ℝ) ^ 2) = c := by
    simpa using Real.sqrt_sq hc.le
  unfold staticForce
  rw [hsqrt]
  field_simp [ne_of_gt hc]

/-- Calculus check of the same sign to order zero in q:
Differentiating H=-m√(c²-0²) with respect to c gives -m for c>0. -/
theorem hasDerivAt_staticHamiltonian_c_at_rest (m c : ℝ) (hc : 0 < c) :
    HasDerivAt (fun c : ℝ => staticHamiltonian m c 0) (-m) c := by

  simp only [staticHamiltonian, show (0 : ℝ) ^ 2 = 0 by norm_num, sub_zero]
  have hpow : HasDerivAt (fun c : ℝ => c ^ 2) (2 * c) c := by
    simpa [pow_two, mul_comm] using (hasDerivAt_pow 2 c)
  have hn : c ^ 2 ≠ 0 := pow_ne_zero 2 (ne_of_gt hc)
  have hs := hpow.sqrt hn
  have hm := HasDerivAt.const_mul (-m) hs
  have hsqrt : Real.sqrt (c ^ 2) = c := Real.sqrt_sq hc.le
  have heq : -m * (2 * c / (2 * c)) = -m := by
    field_simp [ne_of_gt hc]
  rw [hsqrt, heq] at hm
  exact hm

#print axioms localTime_of_firstOrder_simultaneity
#print axioms gravitationalLocalTime
#print axioms localTime_rate_factor
#print axioms exponential_minus_firstOrder
#print axioms exponential_firstOrder_gap_positive
#print axioms hasDerivAt_acceleratedLocalTime_tau
#print axioms effectiveLightSpeed_eq_add_div
#print axioms entwurfMetric_transpose
#print axioms entwurfMetric_det
#print axioms entwurfInverse_mul_metric
#print axioms entwurfMetric_mul_inverse
#print axioms entwurfMetric_quadratic
#print axioms staticForce_at_rest
#print axioms hasDerivAt_staticHamiltonian_c_at_rest

end EinsteinSteps.E3
