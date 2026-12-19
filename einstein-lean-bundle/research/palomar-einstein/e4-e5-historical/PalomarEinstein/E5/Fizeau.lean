import PalomarEinstein.E5.Lorentz
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Lawson Section XIII: velocity addition and the Fizeau truncation

The denominator in velocity addition and the second-order remainder in the
Fizeau expansion are kept exact.  The refractive-index conversion requires
nonzero `c` and `w`; experimental claims in the book are not proved here.
-/

namespace PalomarEinstein.E5Lawson

open Real

noncomputable section

/-- Section XIII (B): relativistic one-dimensional velocity addition. -/
def addVelocity (c v w : ℝ) : ℝ := (v + w) / (1 + v * w / c ^ 2)

theorem addVelocity_equation {c v w : ℝ}
    (hden : 1 + v * w / c ^ 2 ≠ 0) :
    addVelocity c v w * (1 + v * w / c ^ 2) = v + w := by
  simp [addVelocity, hden]

theorem addVelocity_unique {c v w W : ℝ}
    (hden : 1 + v * w / c ^ 2 ≠ 0)
    (hW : W * (1 + v * w / c ^ 2) = v + w) : W = addVelocity c v w := by
  exact (eq_div_iff hden).2 hW

/-- The Section XIII calculation `x′=wt′`, run backwards from the stated
relativistic velocity-addition formula. -/
theorem boost_worldline_velocity_addition {c v w : ℝ}
    (hden : 1 + v * w / c ^ 2 ≠ 0) (t : ℝ) :
    (boost c v ⟨addVelocity c v w * t, 0, 0, t⟩).x =
      w * (boost c v ⟨addVelocity c v w * t, 0, 0, t⟩).t := by
  have hW := addVelocity_equation (c := c) (v := v) (w := w) hden
  have halg : addVelocity c v w - v =
      w * (1 - v * addVelocity c v w / c ^ 2) := by
    linear_combination hW
  simp only [boost]
  calc
    lorentzFactor c v * (addVelocity c v w * t - v * t)
        = lorentzFactor c v * t * (addVelocity c v w - v) := by ring
    _ = lorentzFactor c v * t *
          (w * (1 - v * addVelocity c v w / c ^ 2)) := by rw [halg]
    _ = w * (lorentzFactor c v *
          (t - v * (addVelocity c v w * t) / c ^ 2)) := by ring

/-- The exact difference between the two successive truncations in the Fizeau
passage of Section XIII.  This remainder, not an exact identity, is what is
neglected at second order. -/
theorem fizeau_first_order_remainder (c v w : ℝ) :
    (v + w) * (1 - v * w / c ^ 2) =
      (w + v * (1 - w ^ 2 / c ^ 2)) - v ^ 2 * w / c ^ 2 := by
  ring

/-- Section XIII's definition `n = c/w` converts the retained Fizeau term to
precisely `1 - 1/n²`. -/
theorem fizeau_refractive_index {c w n : ℝ}
    (hc : c ≠ 0) (hw : w ≠ 0) (hn : n = c / w) (v : ℝ) :
    w + v * (1 - w ^ 2 / c ^ 2) = w + v * (1 - 1 / n ^ 2) := by
  subst n
  have hn0 : c / w ≠ 0 := div_ne_zero hc hw
  have hid : 1 / (c / w) ^ 2 = w ^ 2 / c ^ 2 := by
    field_simp [hc, hn0]
  rw [hid]

/-- Focused negative control at `c = 2`, `v = w = 1`: deleting the exact
second-order remainder leaves `3/2` on one side and `7/4` on the other. -/
theorem fizeau_first_order_not_exact :
    ((1 : ℝ) + 1) * (1 - 1 * 1 / (2 : ℝ) ^ 2) ≠
      1 + 1 * (1 - 1 ^ 2 / (2 : ℝ) ^ 2) := by
  norm_num

#print axioms PalomarEinstein.E5Lawson.addVelocity_equation
#print axioms PalomarEinstein.E5Lawson.addVelocity_unique
#print axioms PalomarEinstein.E5Lawson.boost_worldline_velocity_addition
#print axioms PalomarEinstein.E5Lawson.fizeau_first_order_remainder
#print axioms PalomarEinstein.E5Lawson.fizeau_refractive_index
#print axioms PalomarEinstein.E5Lawson.fizeau_first_order_not_exact

end
end PalomarEinstein.E5Lawson
