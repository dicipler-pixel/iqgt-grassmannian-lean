import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Algebraic checks for Einstein's 1915 perihelion calculation

These are deliberately limited algebraic lemmas, not a Lean proof of the
elliptic integral or of the geodesic equation.  The first two lemmas preserve
the exact quadratic remainder which is discarded at first order.  They check
both the corrected and the literally printed intermediate prefactors on p. 838
of Einstein's 18 November 1915 paper.
-/

namespace EinsteinSteps.E4

/-- Restoring the factor `1/2` required by the cubic's root relation gives the
printed coefficient `3/4`; the remaining term is explicitly second order. -/
theorem restored_prefactor_first_order (pi alpha rootSum : ℝ) :
    (1 + alpha * rootSum / 2) *
        (pi + (alpha / 2) * (pi * rootSum / 2)) =
      pi * (1 + (3 / 4 : ℝ) * alpha * rootSum) +
        alpha ^ 2 * rootSum ^ 2 * pi / 8 := by
  ring

/-- The literally printed intermediate prefactor, which omits `1/2`, instead
has first-order coefficient `5/4`.  Thus it cannot directly yield equation
(12); this isolates the source typo rather than hiding it. -/
theorem literal_prefactor_first_order (pi alpha rootSum : ℝ) :
    (1 + alpha * rootSum) *
        (pi + (alpha / 2) * (pi * rootSum / 2)) =
      pi * (1 + (5 / 4 : ℝ) * alpha * rootSum) +
        alpha ^ 2 * rootSum ^ 2 * pi / 4 := by
  ring

/-- Equations (13) and (14) are equivalent when `alpha*T²*c² = 8*pi²*a³`.
For `alpha = 2GM/c²`, this relation is precisely Kepler's third law
`T² = 4*pi²*a³/(GM)`.  Nonzero denominators are explicit hypotheses. -/
theorem perihelion_eq13_eq14_of_kepler
    (pi alpha a e T c : ℝ)
    (ha : a ≠ 0) (hT : T ≠ 0) (hc : c ≠ 0) (he : 1 - e ^ 2 ≠ 0)
    (hKepler : alpha * T ^ 2 * c ^ 2 = 8 * pi ^ 2 * a ^ 3) :
    3 * pi * alpha / (a * (1 - e ^ 2)) =
      24 * pi ^ 3 * a ^ 2 / (T ^ 2 * c ^ 2 * (1 - e ^ 2)) := by
  have hTc : T ^ 2 * c ^ 2 ≠ 0 := mul_ne_zero (pow_ne_zero 2 hT) (pow_ne_zero 2 hc)
  field_simp [ha, he, hTc]
  linear_combination (3 * pi) * hKepler

#print axioms EinsteinSteps.E4.restored_prefactor_first_order
#print axioms EinsteinSteps.E4.literal_prefactor_first_order
#print axioms EinsteinSteps.E4.perihelion_eq13_eq14_of_kepler

end EinsteinSteps.E4
