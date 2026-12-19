import E2.Foundations
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# 1905 light-quanta paper: finite photoelectric algebra

Source anchors are *Annalen der Physik* (4) 17 (1905), §7 (Stokes's rule)
and §8, pp. 145--147. The two source normalizations are kept distinct:
per electron `(R/N) β ν - P`, and per gram-equivalent `R β ν - P'`.
The threshold statements are algebraic consequences of the ideal stopping
line, not assertions about yield in every material.
-/

namespace PalomarEinstein.E2

/-- Per-electron stopping line, with spectral/temperature constant `β`.
This `β` is unrelated to the velocity ratio in `Historical.MassEnergy`. -/
noncomputable def perElectronStoppingEnergy (R N β work ν : ℝ) : ℝ :=
  stoppingEnergy ((R / N) * β) work ν

/-- Gram-equivalent stopping line; no extra factor `N` occurs in its frequency term. -/
def gramEquivalentStoppingEnergy (R β work' ν : ℝ) : ℝ :=
  stoppingEnergy (R * β) work' ν

@[simp] theorem perElectronStoppingEnergy_eq (R N β work ν : ℝ) :
    perElectronStoppingEnergy R N β work ν = (R / N) * β * ν - work := rfl

@[simp] theorem gramEquivalentStoppingEnergy_eq (R β work' ν : ℝ) :
    gramEquivalentStoppingEnergy R β work' ν = R * β * ν - work' := rfl

/-- Einstein's §7 Stokes rule follows by cancelling a positive quantum scale. -/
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

/-- The same slope statement in the source's per-electron normalization. -/
theorem perElectronStoppingEnergy_sub (R N β work ν₁ ν₂ : ℝ) :
    perElectronStoppingEnergy R N β work ν₁ -
      perElectronStoppingEnergy R N β work ν₂ = ((R / N) * β) * (ν₁ - ν₂) :=
  stoppingEnergy_sub ((R / N) * β) work ν₁ ν₂

/-- The same slope statement in the source's gram-equivalent normalization. -/
theorem gramEquivalentStoppingEnergy_sub (R β work' ν₁ ν₂ : ℝ) :
    gramEquivalentStoppingEnergy R β work' ν₁ -
      gramEquivalentStoppingEnergy R β work' ν₂ = (R * β) * (ν₁ - ν₂) :=
  stoppingEnergy_sub (R * β) work' ν₁ ν₂

/-- A threshold given by zero ideal stopping energy. -/
theorem frequency_eq_work_div_of_stoppingEnergy_eq_zero {h work ν : ℝ}
    (hh : 0 < h) (hs : stoppingEnergy h work ν = 0) : ν = work / h := by
  have hmul : h * ν = work := by
    simpa [stoppingEnergy, quantumEnergy, sub_eq_zero] using hs
  exact (eq_div_iff (ne_of_gt hh)).mpr (by simpa [mul_comm] using hmul)

/-- Positive ideal stopping energy is equivalent to lying above threshold. -/
theorem stoppingEnergy_pos_iff {h work ν : ℝ} (hh : 0 < h) :
    0 < stoppingEnergy h work ν ↔ work / h < ν := by
  rw [stoppingEnergy, quantumEnergy, div_lt_iff₀ hh]
  constructor <;> intro hlt <;> linarith

end PalomarEinstein.E2

#print axioms PalomarEinstein.E2.perElectronStoppingEnergy_eq
#print axioms PalomarEinstein.E2.gramEquivalentStoppingEnergy_eq
#print axioms PalomarEinstein.E2.stokes_frequency_le
#print axioms PalomarEinstein.E2.stoppingEnergy_sub
#print axioms PalomarEinstein.E2.perElectronStoppingEnergy_sub
#print axioms PalomarEinstein.E2.gramEquivalentStoppingEnergy_sub
#print axioms PalomarEinstein.E2.frequency_eq_work_div_of_stoppingEnergy_eq_zero
#print axioms PalomarEinstein.E2.stoppingEnergy_pos_iff
