import Mathlib
open Complex MeasureTheory Metric
example (L : Submodule ℤ ℂ) (ell : L) (c : ℂ) : ((ell +ᵥ c : ℂ) = (ell : ℂ) + c) := by
  rfl
example (r : ℂ) (R : ℝ) :
    (∫ w, (closedBall r R).indicator (1 : ℂ → ℂ) w ∂volume) =
      (volume.real (closedBall r R) : ℂ) := by
  simpa using (integral_indicator_const (μ := (volume : Measure ℂ)) (1 : ℂ)
    measurableSet_closedBall)
example (L : Submodule ℤ ℂ) [DiscreteTopology L] : IsClosed (L : Set ℂ) := by
  exact AddSubgroup.isClosed_of_discreteTopology (U := L.toAddSubgroup)
