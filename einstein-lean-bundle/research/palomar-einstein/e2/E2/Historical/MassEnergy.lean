import E2.Foundations
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# 1905 mass--energy paper: exact frame subtraction and explicit truncation

The opposite-pulse energy transformation is an input from Einstein's earlier
electrodynamics paper, not a theorem rederived here. Here `β = v/V` is a signed
velocity ratio. The exact residual theorem separates the second-order truncation
from the exact Lorentz-factor expression; no unrestricted rest-energy identity is
asserted.
-/

namespace PalomarEinstein.E2

/-- Exact residual in the second-order expansion on p. 641. If
`s = √(1 - β²)`, the residual is `β⁴ (2+s) / (2s(1+s)²)`. -/
theorem lorentzFactor_sub_second_order {β : ℝ} (hβ : |β| < 1) :
    lorentzFactor β - 1 - β ^ 2 / 2 =
      β ^ 4 * (2 + Real.sqrt (1 - β ^ 2)) /
        (2 * Real.sqrt (1 - β ^ 2) * (1 + Real.sqrt (1 - β ^ 2)) ^ 2) := by
  have hb_sq : β ^ 2 < 1 := by
    nlinarith [abs_nonneg β, hβ, sq_abs β]
  have hpos : 0 < 1 - β ^ 2 := by linarith
  let s := Real.sqrt (1 - β ^ 2)
  have hs_pos : 0 < s := Real.sqrt_pos.2 hpos
  have hs_sq : s ^ 2 = 1 - β ^ 2 := Real.sq_sqrt hpos.le
  have hβ_sq : β ^ 2 = 1 - s ^ 2 := by linarith
  have hs0 : s ≠ 0 := ne_of_gt hs_pos
  have hs1 : 1 + s ≠ 0 := by positivity
  change 1 / s - 1 - β ^ 2 / 2 = β ^ 4 * (2 + s) / (2 * s * (1 + s) ^ 2)
  rw [show β ^ 4 = (β ^ 2) ^ 2 by ring, hβ_sq]
  field_simp [hs0, hs1]
  ring

/-- For nonzero sublight `β`, the omitted fourth-and-higher-order residual is
strictly positive. Thus the truncated expression is not silently identified
with the exact expression. -/
theorem lorentzFactor_secondOrderResidual_pos {β : ℝ} (hβ : |β| < 1) (hβ0 : β ≠ 0) :
    0 < lorentzFactor β - 1 - β ^ 2 / 2 := by
  rw [lorentzFactor_sub_second_order hβ]
  have hb_sq : β ^ 2 < 1 := by
    nlinarith [abs_nonneg β, hβ, sq_abs β]
  have hpos : 0 < 1 - β ^ 2 := by linarith
  have hs : 0 < Real.sqrt (1 - β ^ 2) := Real.sqrt_pos.2 hpos
  have hβsq : 0 < β ^ 2 := sq_pos_of_ne_zero hβ0
  have hβ4 : 0 < β ^ 4 := by nlinarith [sq_nonneg (β ^ 2)]
  have hden : 0 < 2 * Real.sqrt (1 - β ^ 2) *
      (1 + Real.sqrt (1 - β ^ 2)) ^ 2 := by positivity
  exact div_pos (by positivity) hden

/-- The two opposite pulses' transformed energies sum to `L * lorentzFactor β`. -/
theorem opposite_pulse_transformedEnergy (L β φ : ℝ) :
    (L / 2) * ((1 - β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) +
      (L / 2) * ((1 + β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) =
        L * lorentzFactor β := by
  unfold lorentzFactor
  ring

/-- Exact subtraction of the rest-frame and moving-frame energy accounts. -/
theorem emission_energy_difference {E₀ E₁ H₀ H₁ L β φ : ℝ}
    (hrest : E₀ = E₁ + L)
    (hmoving : H₀ = H₁ +
      ((L / 2) * ((1 - β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) +
       (L / 2) * ((1 + β * Real.cos φ) / Real.sqrt (1 - β ^ 2)))) :
    (H₀ - E₀) - (H₁ - E₁) = L * (lorentzFactor β - 1) := by
  rw [hmoving, opposite_pulse_transformedEnergy, hrest]
  ring

/-- The same additive energy offset before and after gives the exact kinetic drop. -/
theorem kineticEnergy_drop_of_same_offset {E₀ E₁ H₀ H₁ K₀ K₁ C L β φ : ℝ}
    (hrest : E₀ = E₁ + L)
    (hmoving : H₀ = H₁ +
      ((L / 2) * ((1 - β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) +
       (L / 2) * ((1 + β * Real.cos φ) / Real.sqrt (1 - β ^ 2))))
    (hzero : H₀ - E₀ = K₀ + C) (hone : H₁ - E₁ = K₁ + C) :
    K₀ - K₁ = L * (lorentzFactor β - 1) := by
  have hdiff := emission_energy_difference hrest hmoving (φ := φ)
  rw [hzero, hone] at hdiff
  linarith

/-- Conditional low-speed mass-loss cancellation. The truncated energy relation
and the Newtonian formula `K = m v²/2` are explicit premises, and `v ≠ 0` is essential. -/
theorem mass_loss_of_truncated_drop {K₀ K₁ m₀ m₁ L v V : ℝ}
    (hv : v ≠ 0)
    (htruncated : K₀ - K₁ = L * v ^ 2 / (2 * V ^ 2))
    (hzero : K₀ = m₀ * v ^ 2 / 2) (hone : K₁ = m₁ * v ^ 2 / 2) :
    m₀ - m₁ = L / V ^ 2 := by
  have hv2 : v ^ 2 ≠ 0 := pow_ne_zero 2 hv
  apply mul_right_cancel₀ hv2
  calc
    (m₀ - m₁) * v ^ 2 = 2 * (K₀ - K₁) := by rw [hzero, hone]; ring
    _ = L * v ^ 2 / V ^ 2 := by rw [htruncated]; ring
    _ = (L / V ^ 2) * v ^ 2 := by ring

end PalomarEinstein.E2

#print axioms PalomarEinstein.E2.lorentzFactor_sub_second_order
#print axioms PalomarEinstein.E2.lorentzFactor_secondOrderResidual_pos
#print axioms PalomarEinstein.E2.opposite_pulse_transformedEnergy
#print axioms PalomarEinstein.E2.emission_energy_difference
#print axioms PalomarEinstein.E2.kineticEnergy_drop_of_same_offset
#print axioms PalomarEinstein.E2.mass_loss_of_truncated_drop
