import E2.Integrated
import Mathlib.Tactic.NormNum

/-!
# E2 focused negative regression controls

Each theorem refutes a concrete omitted guard or wrong normalization.  The file is
a consumer of the integrated layer and is intentionally not imported by `E2.lean`.
-/

namespace PalomarEinstein.E2.Controls

open PalomarEinstein.E2

/-- At zero quantum scale, energy ordering carries no frequency information. -/
theorem stokes_zero_scale_counterexample :
    ¬ (∀ {νEmitted νAbsorbed : ℝ},
      quantumEnergy 0 νEmitted ≤ quantumEnergy 0 νAbsorbed → νEmitted ≤ νAbsorbed) := by
  intro h
  have hc := h (νEmitted := 1) (νAbsorbed := 0) (by simp [quantumEnergy])
  norm_num at hc

/-- Replacing the work term `-work` by `+work` is false already for scalar data. -/
theorem wrong_work_sign_counterexample :
    stoppingEnergy 2 3 1 ≠ 2 * 1 + 3 := by
  norm_num [stoppingEnergy, quantumEnergy]

/-- The per-electron and gram-equivalent lines cannot be identified by dropping `N`. -/
theorem missing_perElectron_N_counterexample :
    perElectronStoppingEnergy 2 2 1 0 3 ≠ gramEquivalentStoppingEnergy 2 1 0 3 := by
  norm_num [perElectronStoppingEnergy, gramEquivalentStoppingEnergy,
    stoppingEnergy, quantumEnergy]

/-- For every `D`, zero force and zero density gradient satisfy both equilibrium
equations with nondegenerate Stokes mobility.  The gradient hypothesis cannot be removed. -/
theorem diffusionCoefficient_underdetermined_at_zero_gradient (D : ℝ) :
    ∃ R T N K ν νx k Pᵣ : ℝ,
      6 * Real.pi * k * Pᵣ ≠ 0 ∧ νx = 0 ∧
      K * ν = (R * T / N) * νx ∧
      ν * K / (6 * Real.pi * k * Pᵣ) = D * νx := by
  refine ⟨1, 1, 1, 0, 1, 0, 1, 1, by positivity, rfl, ?_, ?_⟩ <;> norm_num

/-- A family of nonzero diffusion coefficients used to test the unrestricted RMS formula. -/
noncomputable def badRmsD (p : ℝ) : ℝ := -1 / (6 * p)

theorem badRmsD_matches_diffusion_formula (p : ℝ) :
    badRmsD p = ((-1 : ℝ) * 1 / 1) * (1 / (6 * p * 1 * 1)) := by
  unfold badRmsD
  ring

theorem badRmsD_ne_zero {p : ℝ} (hp : 0 < p) : badRmsD p ≠ 0 := by
  unfold badRmsD
  positivity

/-- The RMS identity is false if `0 ≤ t` is omitted.  Taking `p = π`, together
with the previous two results, supplies the intended nonzero Stokes coefficient. -/
theorem rms_displacement_negative_time_counterexample {p : ℝ} (hp : 0 < p) :
    ¬ (Real.sqrt (2 * badRmsD p * (-1 : ℝ)) =
      Real.sqrt (-1 : ℝ) *
        Real.sqrt (((-1 : ℝ) * 1 / 1) * (1 / (3 * p * 1 * 1)))) := by
  have hp0 : p ≠ 0 := ne_of_gt hp
  have hleft : 2 * badRmsD p * (-1 : ℝ) = 1 / (3 * p) := by
    unfold badRmsD
    field_simp [hp0] ; ring
  have hright : ((-1 : ℝ) * 1 / 1) * (1 / (3 * p * 1 * 1)) =
      -(1 / (3 * p)) := by ring
  have hpdiv : 0 < 1 / (3 * p) := by positivity
  rw [hleft, Real.sqrt_eq_zero_of_nonpos (by norm_num : (-1 : ℝ) ≤ 0), hright,
    Real.sqrt_eq_zero_of_nonpos (neg_nonpos.mpr hpdiv.le), zero_mul]
  exact ne_of_gt (Real.sqrt_pos.2 hpdiv)

/-- The mass-loss cancellation fails without `v ≠ 0`: all its other hypotheses can
hold while the conclusion is false. -/
theorem mass_loss_zero_speed_counterexample :
    ∃ K₀ K₁ m₀ m₁ L v V : ℝ,
      v = 0 ∧ K₀ - K₁ = L * v ^ 2 / (2 * V ^ 2) ∧
      K₀ = m₀ * v ^ 2 / 2 ∧ K₁ = m₁ * v ^ 2 / 2 ∧
      m₀ - m₁ ≠ L / V ^ 2 := by
  refine ⟨0, 0, 0, 0, 1, 0, 1, rfl, ?_, ?_, ?_, ?_⟩ <;> norm_num

end PalomarEinstein.E2.Controls

#print axioms PalomarEinstein.E2.Controls.stokes_zero_scale_counterexample
#print axioms PalomarEinstein.E2.Controls.wrong_work_sign_counterexample
#print axioms PalomarEinstein.E2.Controls.missing_perElectron_N_counterexample
#print axioms PalomarEinstein.E2.Controls.diffusionCoefficient_underdetermined_at_zero_gradient
#print axioms PalomarEinstein.E2.Controls.badRmsD_matches_diffusion_formula
#print axioms PalomarEinstein.E2.Controls.badRmsD_ne_zero
#print axioms PalomarEinstein.E2.Controls.rms_displacement_negative_time_counterexample
#print axioms PalomarEinstein.E2.Controls.mass_loss_zero_speed_counterexample
