import Mathlib
open Real
example (x : ℝ) : ‖(x : ℂ)‖⁻¹ ≤ ‖(x : ℂ)‖ ^ (-1 : ℝ) := by
  rw [Real.rpow_neg_one]
example (x : ℝ) : x⁻¹ ≤ x ^ (-1 : ℝ) := by
  rw [Real.rpow_neg_one]
