import PalomarEinstein.E8.Polar

open scoped BigOperators

namespace PalomarEinstein.E8.Controls

open EinsteinSteps.E8
open PalomarEinstein.E8

noncomputable section

def zeroPoint : Coords 2 := fun _ => 0
def unitPoint : Coords 2 := fun _ => 1
def twoPoint : Coords 2 := fun _ => 2

/-- The radial pole is genuinely outside the inverse-metric domain. -/
theorem polar_zero_admits_no_inverse
    (h : Coords 2 → Fin 2 → Fin 2 → ℝ) :
    ∃ α ν, (∑ τ, h zeroPoint α τ * polarMetric zeroPoint τ ν) ≠
      if α = ν then 1 else 0 := by
  refine ⟨1, 1, ?_⟩
  norm_num [zeroPoint, polarMetric, Fin.sum_univ_two]

/-- This is a nonzero fixture, not another flat-metric example. -/
theorem polar_first_nonzero :
    christoffelFirst polarMetric unitPoint 1 1 0 ≠ 0 := by
  rw [polar_first_110]
  norm_num [unitPoint]

/-- Removing the one-half from Einstein (21) changes the result by a factor two. -/
theorem dropping_half_rejected :
    2 * christoffelFirst polarMetric unitPoint 0 1 1 ≠
      christoffelFirst polarMetric unitPoint 0 1 1 := by
  rw [polar_first_011]
  norm_num [unitPoint]

/-- Raising with covariant g instead of its inverse h is not a convention change. -/
theorem wrong_raising_rejected :
    christoffel polarMetric polarMetric twoPoint 0 1 1 ≠
      christoffel polarMetric polarInvMetric twoPoint 0 1 1 := by
  rw [polar_wrong_raising, polar_second_011 twoPoint (by norm_num [twoPoint])]
  norm_num [twoPoint]

/-- Reversing the sign of {11,0} is likewise rejected. -/
theorem wrong_sign_rejected :
    christoffel polarMetric polarInvMetric twoPoint 1 1 0 ≠ twoPoint 0 := by
  rw [polar_second_110]
  norm_num [twoPoint]


end
end PalomarEinstein.E8.Controls
