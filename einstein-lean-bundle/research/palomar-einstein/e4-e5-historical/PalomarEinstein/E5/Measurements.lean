import PalomarEinstein.E5.Lorentz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Lawson Sections IX and XII: simultaneity, rods, and clocks

The endpoint coordinates and time parameters are literal.  In particular the
unit-tick relation has `gamma * t' = t`, not the electronically corrupted
converse.  No dynamics or spacetime-manifold construction is supplied.
-/

namespace PalomarEinstein.E5Lawson

open Real

noncomputable section

/-- Exact time-coordinate difference for two events simultaneous in `K`. -/
theorem simultaneity_shift (c v x₁ x₂ t : ℝ) :
    (boost c v ⟨x₁, 0, 0, t⟩).t - (boost c v ⟨x₂, 0, 0, t⟩).t =
      -lorentzFactor c v * v * (x₁ - x₂) / c ^ 2 := by
  simp only [boost]
  ring

/-- Spatially distinct events simultaneous in `K` are not simultaneous in `K′`
for nonzero subluminal boost velocity. -/
theorem relativity_of_simultaneity {c v x₁ x₂ t : ℝ}
    (hc : 0 < c) (hv : |v| < c) (hv0 : v ≠ 0) (hx : x₁ ≠ x₂) :
    (boost c v ⟨x₁, 0, 0, t⟩).t ≠ (boost c v ⟨x₂, 0, 0, t⟩).t := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  have hg : lorentzFactor c v ≠ 0 := lorentzFactor_ne_zero hκ
  have hc0 : c ≠ 0 := ne_of_gt hc
  intro heq
  have hshift := simultaneity_shift c v x₁ x₂ t
  rw [heq, sub_self] at hshift
  have hnum : lorentzFactor c v * v * (x₁ - x₂) = 0 := by
    have hden : c ^ 2 ≠ 0 := pow_ne_zero 2 hc0
    have := congrArg (fun q : ℝ => q * c ^ 2) hshift.symm
    field_simp [hden] at this
    nlinarith [this]
  have hxne : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx
  exact hxne ((mul_eq_zero.mp hnum).resolve_left (mul_ne_zero hg hv0))

/-- At a common `K`-time, a rod with endpoints `x=vt` and `x=L+vt` has rest
length `γL` as calculated from its `K′` endpoint coordinates. -/
theorem moving_rod_rest_length (c v L t : ℝ) :
    (boost c v ⟨L + v * t, 0, 0, t⟩).x -
      (boost c v ⟨v * t, 0, 0, t⟩).x = lorentzFactor c v * L := by
  simp only [boost]
  ring

/-- Thus, if `R` is the rest length computed in `K′`, the laboratory length
satisfies `R√κ = L`; equivalently `L = R√κ`. -/
theorem moving_rod_length_contraction {c v L t : ℝ}
    (hc : 0 < c) (hv : |v| < c) :
    ((boost c v ⟨L + v * t, 0, 0, t⟩).x -
      (boost c v ⟨v * t, 0, 0, t⟩).x) * Real.sqrt (κ c v) = L := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  rw [moving_rod_rest_length]
  calc
    lorentzFactor c v * L * Real.sqrt (κ c v)
        = (lorentzFactor c v * Real.sqrt (κ c v)) * L := by ring
    _ = L := by rw [lorentzFactor_mul_sqrt hκ]; ring

/-- Section XII: elapsed `K′` time at the boosted origin is `√κ` times `K`
time. -/
theorem proper_time_at_boosted_origin {c v : ℝ}
    (hc : 0 < c) (hv : |v| < c) (t : ℝ) :
    (boost c v ⟨v * t, 0, 0, t⟩).t = Real.sqrt (κ c v) * t := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  have hc0 : c ≠ 0 := ne_of_gt hc
  simp only [boost]
  calc
    lorentzFactor c v * (t - v * (v * t) / c ^ 2)
        = (lorentzFactor c v * κ c v) * t := by
            simp only [κ]
            field_simp [hc0]
           
    _ = Real.sqrt (κ c v) * t := by rw [lorentzFactor_mul_kappa hκ]

/-- The same clock relation in Section XII's coordinate-time form `t = γt′`.
In particular, the left side of the unit-tick relation is `t`, not `t′`. -/
theorem coordinate_time_of_proper_time {c v : ℝ}
    (hc : 0 < c) (hv : |v| < c) (t : ℝ) :
    lorentzFactor c v * (boost c v ⟨v * t, 0, 0, t⟩).t = t := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  rw [proper_time_at_boosted_origin hc hv]
  calc
    lorentzFactor c v * (Real.sqrt (κ c v) * t)
        = (lorentzFactor c v * Real.sqrt (κ c v)) * t := by ring
    _ = t := by rw [lorentzFactor_mul_sqrt hκ]; ring


#print axioms PalomarEinstein.E5Lawson.relativity_of_simultaneity
#print axioms PalomarEinstein.E5Lawson.moving_rod_rest_length
#print axioms PalomarEinstein.E5Lawson.moving_rod_length_contraction
#print axioms PalomarEinstein.E5Lawson.proper_time_at_boosted_origin
#print axioms PalomarEinstein.E5Lawson.coordinate_time_of_proper_time

end
end PalomarEinstein.E5Lawson
