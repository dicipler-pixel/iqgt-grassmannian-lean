/-
E3: scalar static-field calculus for Einstein--Grossmann (1913), section 1.

The Hamiltonian and force below are finite scalar coefficient expressions.
The parameter `q` is the paper's scalar speed parameter, not a manifold
vector field. All non-rest derivative/energy wrappers explicitly assume
`0 < c² - q²`; rest results use `0 < c`. No Euler--Lagrange equation,
Entwurf gravitational field equation, or general covariance is proved.
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul

namespace PalomarEinstein.E3

/-- Section-1 Hamiltonian `H=-m√(c²-q²)`. -/
noncomputable def staticHamiltonian (m c q : ℝ) : ℝ :=
  -m * Real.sqrt (c ^ 2 - q ^ 2)

/-- The force factor multiplying `∂c/∂x` in equation (3). -/
noncomputable def staticForce (m c q cGradient : ℝ) : ℝ :=
  -m * c * cGradient / Real.sqrt (c ^ 2 - q ^ 2)

/-- The scalar-speed derivative coefficient of the Hamiltonian. -/
noncomputable def staticSpeedDerivative (m c q : ℝ) : ℝ :=
  m * q / Real.sqrt (c ^ 2 - q ^ 2)

/-- Scalar Legendre transform `q * ∂H/∂q - H`, for a fixed `c`. -/
noncomputable def staticLegendreEnergy (m c q : ℝ) : ℝ :=
  q * staticSpeedDerivative m c q - staticHamiltonian m c q

/-- In the regular scalar-speed regime, differentiation really produces the
coefficient used in the Legendre transform. -/
theorem hasDerivAt_staticHamiltonian_q (m c q : ℝ)
    (hq : 0 < c ^ 2 - q ^ 2) :
    HasDerivAt (fun x : ℝ => staticHamiltonian m c x)
      (staticSpeedDerivative m c q) q := by
  have hpow : HasDerivAt (fun x : ℝ => x ^ 2) (2 * q) q := by
    simpa [pow_two, mul_comm] using (hasDerivAt_pow 2 q)
  have hinner : HasDerivAt (fun x : ℝ => c ^ 2 - x ^ 2) (-(2 * q)) q := by
    exact HasDerivAt.const_sub (c ^ 2) hpow
  have hs : Real.sqrt (c ^ 2 - q ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hq)
  have h := (hinner.sqrt (ne_of_gt hq)).const_mul (-m)
  unfold staticHamiltonian staticSpeedDerivative
  convert h using 1
  field_simp [hs]

/-- Differentiation with respect to the spatially varying coefficient `c`,
at fixed scalar speed, in the same explicit regularity domain. -/
theorem hasDerivAt_staticHamiltonian_c (m c q : ℝ)
    (hq : 0 < c ^ 2 - q ^ 2) :
    HasDerivAt (fun x : ℝ => staticHamiltonian m x q)
      (-m * c / Real.sqrt (c ^ 2 - q ^ 2)) c := by
  have hpow : HasDerivAt (fun x : ℝ => x ^ 2) (2 * c) c := by
    simpa [pow_two, mul_comm] using (hasDerivAt_pow 2 c)
  have hinner : HasDerivAt (fun x : ℝ => x ^ 2 - q ^ 2) (2 * c) c := by
    exact HasDerivAt.sub_const (q ^ 2) hpow
  have hs : Real.sqrt (c ^ 2 - q ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hq)
  have h := (hinner.sqrt (ne_of_gt hq)).const_mul (-m)
  unfold staticHamiltonian
  convert h using 1
  field_simp [hs]

/-- The force expression is the Hamiltonian `c`-derivative times the spatial
`c`-gradient, with no suppressed regularity assumption. -/
theorem staticForce_eq_deriv_staticHamiltonian_mul (m c q cGradient : ℝ)
    (hq : 0 < c ^ 2 - q ^ 2) :
    staticForce m c q cGradient =
      deriv (fun x : ℝ => staticHamiltonian m x q) c * cGradient := by
  rw [(hasDerivAt_staticHamiltonian_c m c q hq).deriv]
  unfold staticForce
  ring

/-- At `q=0` and `c>0` the force is `-m∂c/∂x`, the printed section-1 sign. -/
theorem staticForce_at_rest (m c cGradient : ℝ) (hc : 0 < c) :
    staticForce m c 0 cGradient = -m * cGradient := by
  have hsqrt : Real.sqrt (c ^ 2 - (0 : ℝ) ^ 2) = c := by
    simpa using Real.sqrt_sq hc.le
  unfold staticForce
  rw [hsqrt]
  field_simp [ne_of_gt hc]

/-- If `c<0`, the same formal expression has the opposite sign. This is a
negative control showing why `0<c`, not merely `c≠0`, is retained. -/
theorem staticForce_at_rest_of_negative_c (m c cGradient : ℝ) (hc : c < 0) :
    staticForce m c 0 cGradient = m * cGradient := by
  have hsqrt : Real.sqrt (c ^ 2 - (0 : ℝ) ^ 2) = -c := by
    rw [show c ^ 2 - (0 : ℝ) ^ 2 = (-c) ^ 2 by ring]
    exact Real.sqrt_sq (by linarith)
  unfold staticForce
  rw [hsqrt]
  field_simp [ne_of_lt hc]

/-- The exact Legendre energy in the regular scalar-speed domain. -/
theorem staticLegendreEnergy_eq (m c q : ℝ) (hq : 0 < c ^ 2 - q ^ 2) :
    staticLegendreEnergy m c q = m * c ^ 2 / Real.sqrt (c ^ 2 - q ^ 2) := by
  have hs : Real.sqrt (c ^ 2 - q ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hq)
  have hsquare : (Real.sqrt (c ^ 2 - q ^ 2)) ^ 2 = c ^ 2 - q ^ 2 :=
    Real.sq_sqrt hq.le
  unfold staticLegendreEnergy staticSpeedDerivative staticHamiltonian
  calc
    q * (m * q / Real.sqrt (c ^ 2 - q ^ 2)) -
        -m * Real.sqrt (c ^ 2 - q ^ 2) =
      m * (q ^ 2 + (Real.sqrt (c ^ 2 - q ^ 2)) ^ 2) /
        Real.sqrt (c ^ 2 - q ^ 2) := by field_simp [hs]; ring
    _ = m * c ^ 2 / Real.sqrt (c ^ 2 - q ^ 2) := by rw [hsquare]; ring

/-- At rest and for `c>0`, the exact energy reduces to `mc`. -/
theorem staticLegendreEnergy_at_rest (m c : ℝ) (hc : 0 < c) :
    staticLegendreEnergy m c 0 = m * c := by
  have hq : 0 < c ^ 2 - (0 : ℝ) ^ 2 := by nlinarith
  rw [staticLegendreEnergy_eq m c 0 hq]
  have hsqrt : Real.sqrt (c ^ 2 - (0 : ℝ) ^ 2) = c := by
    simpa using Real.sqrt_sq hc.le
  rw [hsqrt]
  field_simp [ne_of_gt hc]

/-- Rest derivative behind the force sign; no approximation is used. -/
theorem hasDerivAt_staticHamiltonian_c_at_rest (m c : ℝ) (hc : 0 < c) :
    HasDerivAt (fun x : ℝ => staticHamiltonian m x 0) (-m) c := by
  have hq : 0 < c ^ 2 - (0 : ℝ) ^ 2 := by nlinarith
  have h := hasDerivAt_staticHamiltonian_c m c 0 hq
  have hsqrt : Real.sqrt (c ^ 2 - (0 : ℝ) ^ 2) = c := by
    simpa using Real.sqrt_sq hc.le
  convert h using 1
  rw [hsqrt]
  field_simp [ne_of_gt hc]

end PalomarEinstein.E3
