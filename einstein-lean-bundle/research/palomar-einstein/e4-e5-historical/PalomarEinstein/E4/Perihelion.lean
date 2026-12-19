import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Finite algebra in Einstein's 1915 perihelion calculation

These declarations cover the exact algebra after the integral expansion and
turning-point substitutions.  They do not evaluate the elliptic integral,
perturb its roots, derive the orbit equation from a metric, or supply an
`O(alpha²)` estimate.  The printed intermediate `5/4` route and the repaired
`3/4` route are kept separately.
-/

namespace PalomarEinstein.E4

/-- Restoring the cubic-root-required `1/2` gives coefficient `3/4` and an
explicit, not silently discarded, quadratic remainder. -/
theorem restored_prefactor_first_order (pi alpha rootSum : ℝ) :
    (1 + alpha * rootSum / 2) *
        (pi + (alpha / 2) * (pi * rootSum / 2)) =
      pi * (1 + (3 / 4 : ℝ) * alpha * rootSum) +
        alpha ^ 2 * rootSum ^ 2 * pi / 8 := by
  ring

/-- The literally printed intermediate prefactor instead gives `5/4`. -/
theorem literal_prefactor_first_order (pi alpha rootSum : ℝ) :
    (1 + alpha * rootSum) *
        (pi + (alpha / 2) * (pi * rootSum / 2)) =
      pi * (1 + (5 / 4 : ℝ) * alpha * rootSum) +
        alpha ^ 2 * rootSum ^ 2 * pi / 4 := by
  ring

/-- The difference between the two retained first-order terms is exactly one
half of `pi * alpha * rootSum`; the discrepancy is not a styling convention. -/
theorem literal_minus_restored_leading (pi alpha rootSum : ℝ) :
    pi * (1 + (5 / 4 : ℝ) * alpha * rootSum) -
      pi * (1 + (3 / 4 : ℝ) * alpha * rootSum) =
        pi * alpha * rootSum / 2 := by
  ring

/-- A positive rational control: the two proposed first-order terms differ. -/
theorem perihelion_first_order_coefficients_distinct :
    (1 : ℝ) * (1 + (3 / 4 : ℝ) * 1 * 1) ≠
      1 * (1 + (5 / 4 : ℝ) * 1 * 1) := by
  norm_num

/-- Sum of the two reciprocal turning-point radii used below equation (13). -/
theorem perihelion_turning_point_sum {a e : ℝ}
    (ha : a ≠ 0) (hplus : 1 + e ≠ 0) (hminus : 1 - e ≠ 0)
    (he : 1 - e ^ 2 ≠ 0) :
    1 / (a * (1 + e)) + 1 / (a * (1 - e)) =
      2 / (a * (1 - e ^ 2)) := by
  field_simp [ha, hplus, hminus, he]
  ring

/-- Substituting the turning-point sum into the repaired first-order angle
gives exactly equation (13)'s coefficient.  The left side is explicitly a
truncation: no asymptotic theorem is asserted here. -/
theorem perihelion_eq13_of_rootSum (pi alpha rootSum a e : ℝ)
    (ha : a ≠ 0) (he : 1 - e ^ 2 ≠ 0)
    (hS : rootSum = 2 / (a * (1 - e ^ 2))) :
    2 * (pi * (1 + (3 / 4 : ℝ) * alpha * rootSum) - pi) =
      3 * pi * alpha / (a * (1 - e ^ 2)) := by
  rw [hS]
  field_simp [ha, he]
  ring

/-- Equations (13) and (14) are equivalent under the stated Kepler relation.
All denominators occurring in the equivalence are explicitly nonzero. -/
theorem perihelion_eq13_eq14_of_kepler
    (pi alpha a e T c : ℝ)
    (ha : a ≠ 0) (hT : T ≠ 0) (hc : c ≠ 0) (he : 1 - e ^ 2 ≠ 0)
    (hKepler : alpha * T ^ 2 * c ^ 2 = 8 * pi ^ 2 * a ^ 3) :
    3 * pi * alpha / (a * (1 - e ^ 2)) =
      24 * pi ^ 3 * a ^ 2 / (T ^ 2 * c ^ 2 * (1 - e ^ 2)) := by
  have hTc : T ^ 2 * c ^ 2 ≠ 0 :=
    mul_ne_zero (pow_ne_zero 2 hT) (pow_ne_zero 2 hc)
  field_simp [ha, he, hTc]
  linear_combination (3 * pi) * hKepler

#print axioms PalomarEinstein.E4.restored_prefactor_first_order
#print axioms PalomarEinstein.E4.literal_prefactor_first_order
#print axioms PalomarEinstein.E4.perihelion_first_order_coefficients_distinct
#print axioms PalomarEinstein.E4.perihelion_turning_point_sum
#print axioms PalomarEinstein.E4.perihelion_eq13_of_rootSum
#print axioms PalomarEinstein.E4.perihelion_eq13_eq14_of_kepler

end PalomarEinstein.E4
