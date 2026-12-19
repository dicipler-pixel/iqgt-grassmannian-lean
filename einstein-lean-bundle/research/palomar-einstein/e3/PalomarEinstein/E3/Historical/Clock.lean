/-
E3: first-order local-time fragments of Einstein (1907), sections 18 and 20.

The retained equation (30) is a first-order, domain-limited formula. It is
not exact hyperbolic motion. The 1908 Berichtigungen also restricts
`v = γ * τ` to first approximation. The exponential expression is kept as
a separate comparison, with an exact quadratic truncation estimate.
-/
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul

namespace PalomarEinstein.E3

/-- Einstein's first-order local-time formula (1907), equation (30).
Here `τ` is system time at the origin, `γ` acceleration, `ξ` position,
and `c` the constant limiting speed. -/
noncomputable def acceleratedLocalTime (τ γ ξ c : ℝ) : ℝ :=
  τ * (1 + γ * ξ / c ^ 2)

/-- The first-order clock-rate coefficient in equation (30). -/
noncomputable def firstOrderClockRate (γ ξ c : ℝ) : ℝ :=
  1 + γ * ξ / c ^ 2

theorem acceleratedLocalTime_eq_mul_clockRate (τ γ ξ c : ℝ) :
    acceleratedLocalTime τ γ ξ c = τ * firstOrderClockRate γ ξ c := rfl

/-- The first-order simultaneity relation and `v=γτ` imply equation (30).
The velocity premise is an approximation in the source, not an exact
constant-coordinate-acceleration law. -/
theorem localTime_of_firstOrder_simultaneity
    (σ τ v γ ξ c : ℝ) (hc : c ≠ 0)
    (hsim : σ - v * ξ / c ^ 2 = τ) (hv : v = γ * τ) :
    σ = acceleratedLocalTime τ γ ξ c := by
  have hσ : σ = τ + v * ξ / c ^ 2 := by linarith
  rw [hσ, hv]
  unfold acceleratedLocalTime
  field_simp [hc]

/-- Equation (30a), using the potential relation `Φ=γξ` from section 18. -/
theorem gravitationalLocalTime
    (τ γ ξ Φ c : ℝ) (hΦ : Φ = γ * ξ) :
    acceleratedLocalTime τ γ ξ c = τ * (1 + Φ / c ^ 2) := by
  simp [acceleratedLocalTime, hΦ]

/-- The local-time/system-time rate factor, with its nonzero denominator. -/
theorem localTime_rate_factor
    (τ γ ξ c : ℝ) (hτ : τ ≠ 0) :
    acceleratedLocalTime τ γ ξ c / τ = 1 + γ * ξ / c ^ 2 := by
  unfold acceleratedLocalTime
  field_simp [hτ]

/-- Positivity of the linearized rate needs the explicit `-1 < u` domain. -/
theorem firstOrderClockRate_pos {γ ξ c : ℝ} (hu : -1 < γ * ξ / c ^ 2) :
    0 < firstOrderClockRate γ ξ c := by
  unfold firstOrderClockRate
  linarith

/-- The linearized rate is negative outside that domain. -/
theorem firstOrderClockRate_neg {γ ξ c : ℝ} (hu : γ * ξ / c ^ 2 < -1) :
    firstOrderClockRate γ ξ c < 0 := by
  unfold firstOrderClockRate
  linarith

theorem acceleratedLocalTime_pos {τ γ ξ c : ℝ}
    (hτ : 0 < τ) (hu : -1 < γ * ξ / c ^ 2) :
    0 < acceleratedLocalTime τ γ ξ c := by
  rw [acceleratedLocalTime_eq_mul_clockRate]
  exact mul_pos hτ (firstOrderClockRate_pos hu)

theorem acceleratedLocalTime_neg {τ γ ξ c : ℝ}
    (hτ : 0 < τ) (hu : γ * ξ / c ^ 2 < -1) :
    acceleratedLocalTime τ γ ξ c < 0 := by
  rw [acceleratedLocalTime_eq_mul_clockRate]
  exact mul_neg_of_pos_of_neg hτ (firstOrderClockRate_neg hu)

/-- Two fixed clocks differ by the displayed first-order position difference. -/
theorem acceleratedLocalTime_sub (τ γ ξ₁ ξ₂ c : ℝ) :
    acceleratedLocalTime τ γ ξ₂ c - acceleratedLocalTime τ γ ξ₁ c =
      τ * γ * (ξ₂ - ξ₁) / c ^ 2 := by
  unfold acceleratedLocalTime
  ring

/-- The exact difference between the exponential expression discussed on
page 457 and the retained two-term truncation. -/
theorem exponential_minus_firstOrder
    (τ γ ξ c : ℝ) :
    τ * Real.exp (γ * ξ / c ^ 2) - acceleratedLocalTime τ γ ξ c =
      τ * (Real.exp (γ * ξ / c ^ 2) - (1 + γ * ξ / c ^ 2)) := by
  unfold acceleratedLocalTime
  ring

/-- Strict truncation gap for positive system time and nonzero `u=γξ/c²`. -/
theorem exponential_firstOrder_gap_positive
    (τ γ ξ c : ℝ) (hτ : 0 < τ) (hu : γ * ξ / c ^ 2 ≠ 0) :
    0 < τ * Real.exp (γ * ξ / c ^ 2) - acceleratedLocalTime τ γ ξ c := by
  rw [exponential_minus_firstOrder]
  have h := Real.add_one_lt_exp hu
  have hgap : 0 < Real.exp (γ * ξ / c ^ 2) - (1 + γ * ξ / c ^ 2) := by
    linarith
  exact mul_pos hτ hgap

/-- For negative system time the signed gap reverses; `τ > 0` is essential. -/
theorem exponential_firstOrder_gap_negative
    (τ γ ξ c : ℝ) (hτ : τ < 0) (hu : γ * ξ / c ^ 2 ≠ 0) :
    τ * Real.exp (γ * ξ / c ^ 2) - acceleratedLocalTime τ γ ξ c < 0 := by
  rw [exponential_minus_firstOrder]
  have h := Real.add_one_lt_exp hu
  have hgap : 0 < Real.exp (γ * ξ / c ^ 2) - (1 + γ * ξ / c ^ 2) := by
    linarith
  exact mul_neg_of_neg_of_pos hτ hgap

/-- The exponential and the truncation are distinct for `τ>0` and `u≠0`. -/
theorem exponential_ne_firstOrder
    (τ γ ξ c : ℝ) (hτ : 0 < τ) (hu : γ * ξ / c ^ 2 ≠ 0) :
    τ * Real.exp (γ * ξ / c ^ 2) ≠ acceleratedLocalTime τ γ ξ c := by
  exact ne_of_gt (sub_pos.mp (exponential_firstOrder_gap_positive τ γ ξ c hτ hu))

/-- Quantitative second-order gap control. On `|u|≤1`, the absolute
clock residual is at most `|τ| * u²`; no equality with the exponential is
silently substituted for the source's first-order formula. -/
theorem abs_exponential_minus_firstOrder_le
    (τ γ ξ c : ℝ) (hu : |γ * ξ / c ^ 2| ≤ 1) :
    |τ * Real.exp (γ * ξ / c ^ 2) - acceleratedLocalTime τ γ ξ c| ≤
      |τ| * (γ * ξ / c ^ 2) ^ 2 := by
  rw [exponential_minus_firstOrder, abs_mul]
  have h := Real.abs_exp_sub_one_sub_id_le hu
  have hfactor : |Real.exp (γ * ξ / c ^ 2) - 1 - γ * ξ / c ^ 2| ≤
      (γ * ξ / c ^ 2) ^ 2 := by
    simpa only [sub_eq_add_neg, add_assoc, one_mul] using h
  have habs : |Real.exp (γ * ξ / c ^ 2) - (1 + γ * ξ / c ^ 2)| =
      |Real.exp (γ * ξ / c ^ 2) - 1 - γ * ξ / c ^ 2| := by
    congr 1
    ring
  rw [habs]
  exact mul_le_mul_of_nonneg_left hfactor (abs_nonneg τ)

/-- Fixed-position derivative of equation (30). -/
theorem hasDerivAt_acceleratedLocalTime_tau (τ γ ξ c : ℝ) :
    HasDerivAt (fun t : ℝ => acceleratedLocalTime t γ ξ c)
      (1 + γ * ξ / c ^ 2) τ := by
  unfold acceleratedLocalTime
  simpa using (hasDerivAt_id τ).mul_const (1 + γ * ξ / c ^ 2)

/-- The spatial derivative of the rate is exactly `γ/c²`. -/
theorem hasDerivAt_firstOrderClockRate_xi (γ ξ c : ℝ) :
    HasDerivAt (fun x : ℝ => firstOrderClockRate γ x c) (γ / c ^ 2) ξ := by
  have hlin : HasDerivAt (fun x : ℝ => γ * x / c ^ 2) (γ / c ^ 2) ξ := by
    convert ((hasDerivAt_id ξ).const_mul γ).div_const (c ^ 2) using 1 <;> simp
  exact hlin.const_add 1

/-- Fixed-time spatial derivative of the linearized clock. -/
theorem hasDerivAt_acceleratedLocalTime_xi (τ γ ξ c : ℝ) :
    HasDerivAt (fun x : ℝ => acceleratedLocalTime τ γ x c)
      (τ * (γ / c ^ 2)) ξ := by
  have h := HasDerivAt.const_mul τ (hasDerivAt_firstOrderClockRate_xi γ ξ c)
  simpa only [acceleratedLocalTime_eq_mul_clockRate] using h

/-- The exponential comparison has derivative `exp(u)`, not the linearized
clock rate, at fixed position. -/
theorem hasDerivAt_exponentialLocalTime_tau (τ γ ξ c : ℝ) :
    HasDerivAt (fun t : ℝ => t * Real.exp (γ * ξ / c ^ 2))
      (Real.exp (γ * ξ / c ^ 2)) τ := by
  simpa using (hasDerivAt_id τ).mul_const (Real.exp (γ * ξ / c ^ 2))

/-- Coordinate-effective speed in 1907 section 20. -/
noncomputable def effectiveLightSpeed (c Φ : ℝ) : ℝ :=
  c * (1 + Φ / c ^ 2)

theorem effectiveLightSpeed_eq_add_div (c Φ : ℝ) (hc : c ≠ 0) :
    effectiveLightSpeed c Φ = c + Φ / c := by
  unfold effectiveLightSpeed
  field_simp [hc]

/-- Potential derivative of the effective coefficient, with `c≠0`. -/
theorem hasDerivAt_effectiveLightSpeed_phi (c Φ : ℝ) (hc : c ≠ 0) :
    HasDerivAt (fun x : ℝ => effectiveLightSpeed c x) (1 / c) Φ := by
  have hlin : HasDerivAt (fun x : ℝ => x / c ^ 2) (1 / c ^ 2) Φ :=
    (hasDerivAt_id Φ).div_const (c ^ 2)
  have hbase : HasDerivAt (fun x : ℝ => 1 + x / c ^ 2) (1 / c ^ 2) Φ :=
    hlin.const_add 1
  have h := HasDerivAt.const_mul c hbase
  unfold effectiveLightSpeed
  convert h using 1
  field_simp [hc]

/-- With `Φ=γξ`, the effective coefficient's spatial derivative is `γ/c`. -/
theorem hasDerivAt_effectiveLightSpeed_gamma_xi (γ ξ c : ℝ) (hc : c ≠ 0) :
    HasDerivAt (fun x : ℝ => effectiveLightSpeed c (γ * x)) (γ / c) ξ := by
  have hlin : HasDerivAt (fun x : ℝ => γ * x / c ^ 2) (γ / c ^ 2) ξ := by
    convert ((hasDerivAt_id ξ).const_mul γ).div_const (c ^ 2) using 1 <;> simp
  have hbase : HasDerivAt (fun x : ℝ => 1 + γ * x / c ^ 2) (γ / c ^ 2) ξ :=
    hlin.const_add 1
  have h := HasDerivAt.const_mul c hbase
  unfold effectiveLightSpeed
  convert h using 1
  field_simp [hc]

end PalomarEinstein.E3
