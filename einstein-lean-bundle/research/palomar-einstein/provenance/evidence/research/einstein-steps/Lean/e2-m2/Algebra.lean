import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# E2: algebraic and probabilistic cores of three 1905 papers

Source anchors and the exact scope of these statements are recorded in `REPORT.md`.
Nothing here identifies the modern stochastic-process formalization with Einstein's
own probabilistic vocabulary.
-/

open scoped ENNReal NNReal Topology BigOperators

namespace EinsteinSteps.E2

/-- The quantum of energy, with `h` a positive universal constant. -/
def quantumEnergy (h ν : ℝ) : ℝ := h * ν

/-- Maximum stopping energy in the one-quantum/one-electron, no-internal-loss model. -/
def stoppingEnergy (h work ν : ℝ) : ℝ := quantumEnergy h ν - work

/-- Einstein's §7 Stokes rule follows by cancelling a positive quantum-energy scale. -/
theorem stokes_frequency_le {h νEmitted νAbsorbed : ℝ} (hh : 0 < h)
    (henergy : quantumEnergy h νEmitted ≤ quantumEnergy h νAbsorbed) :
    νEmitted ≤ νAbsorbed := by
  unfold quantumEnergy at henergy
  apply le_of_not_gt
  intro hgt
  have hlt := mul_lt_mul_of_pos_left hgt hh
  linarith

/-- The material work function shifts the line but not its slope. -/
theorem stoppingEnergy_sub (h work ν₁ ν₂ : ℝ) :
    stoppingEnergy h work ν₁ - stoppingEnergy h work ν₂ = h * (ν₁ - ν₂) := by
  simp only [stoppingEnergy, quantumEnergy]
  ring

/-- A threshold given by zero ideal stopping energy; this is an algebraic corollary,
not a claim that every real material has exactly this threshold. -/
theorem frequency_eq_work_div_of_stoppingEnergy_eq_zero {h work ν : ℝ}
    (hh : 0 < h) (hs : stoppingEnergy h work ν = 0) : ν = work / h := by
  have hmul : h * ν = work := by
    simpa [stoppingEnergy, quantumEnergy, sub_eq_zero] using hs
  exact (eq_div_iff (ne_of_gt hh)).mpr (by simpa [mul_comm] using hmul)

/-- Positivity of the ideal stopping energy is equivalent to lying above threshold. -/
theorem stoppingEnergy_pos_iff {h work ν : ℝ} (hh : 0 < h) :
    0 < stoppingEnergy h work ν ↔ work / h < ν := by
  rw [stoppingEnergy, quantumEnergy, div_lt_iff₀ hh]
  constructor <;> intro hlt <;> linarith

/-- Dimensionless Lorentz factor, with physical admissibility supplied separately by `|β| < 1`. -/
noncomputable def lorentzFactor (β : ℝ) : ℝ := 1 / Real.sqrt (1 - β ^ 2)

/-- Exact residual in the second-order expansion used on p. 641. Writing
`s = √(1 - β²)`, the residual is `β⁴ (2 + s) / (2 s (1 + s)²)`. -/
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

/-- The two opposite pulses' transformed energies sum to `L * lorentzFactor β`; the
angle terms cancel. -/
theorem opposite_pulse_transformedEnergy (L β φ : ℝ) :
    (L / 2) * ((1 - β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) +
      (L / 2) * ((1 + β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) =
        L * lorentzFactor β := by
  unfold lorentzFactor
  ring

/-- Exact subtraction in Einstein's pp. 640–641 energy accounts. The moving-frame
account is an explicit hypothesis imported from the earlier electrodynamics paper. -/
theorem emission_energy_difference {E₀ E₁ H₀ H₁ L β φ : ℝ}
    (hrest : E₀ = E₁ + L)
    (hmoving : H₀ = H₁ +
      ((L / 2) * ((1 - β * Real.cos φ) / Real.sqrt (1 - β ^ 2)) +
       (L / 2) * ((1 + β * Real.cos φ) / Real.sqrt (1 - β ^ 2)))) :
    (H₀ - E₀) - (H₁ - E₁) = L * (lorentzFactor β - 1) := by
  rw [hmoving, opposite_pulse_transformedEnergy, hrest]
  ring

/-- The same additive energy offset before and after gives the exact kinetic-energy drop. -/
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

/-- The separate low-speed step: if `K₀ - K₁` has the paper's truncated value and the
Newtonian formula `K = m v² / 2` is used at the same nonzero speed, the mass loss is `L/V²`. -/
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


end EinsteinSteps.E2

#print axioms EinsteinSteps.E2.stokes_frequency_le
#print axioms EinsteinSteps.E2.stoppingEnergy_sub
#print axioms EinsteinSteps.E2.frequency_eq_work_div_of_stoppingEnergy_eq_zero
#print axioms EinsteinSteps.E2.stoppingEnergy_pos_iff
#print axioms EinsteinSteps.E2.lorentzFactor_sub_second_order
#print axioms EinsteinSteps.E2.opposite_pulse_transformedEnergy
#print axioms EinsteinSteps.E2.emission_energy_difference
#print axioms EinsteinSteps.E2.kineticEnergy_drop_of_same_offset
#print axioms EinsteinSteps.E2.mass_loss_of_truncated_drop