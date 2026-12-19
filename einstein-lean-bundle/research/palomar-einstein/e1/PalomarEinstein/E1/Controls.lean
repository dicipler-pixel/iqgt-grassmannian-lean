import PalomarEinstein.E1.Historical

/-!
# Focused negative controls for E1

These are proved counterexamples to dropped hypotheses and transcription
substitutions. They are separate from the positive historical API so that a
consumer cannot mistake a refuted identity for an Einstein theorem.
-/

namespace PalomarEinstein.E1

noncomputable section

/-- Dropping the sublight hypothesis breaks gamma normalization at `v = 2`. -/
theorem superluminal_gamma_normalization_counterexample :
    ¬ (lorentzGamma 2 ^ 2 * (1 - (2 : ℝ) ^ 2) = 1) := by
  norm_num [lorentzGamma, Real.sqrt_eq_zero_of_nonpos]

/-- Fixed transverse coordinates make an unnormalized block scaling fail on a null
vector: the initial interval is zero but the scaled interval is twelve. -/
theorem unnormalized_null_counterexample :
    minkowski (⟨2, 0, 2, 0⟩ : Vec4) ⟨2, 0, 2, 0⟩ = 0 ∧
      minkowski (boostWith 2 0 ⟨2, 0, 2, 0⟩)
        (boostWith 2 0 ⟨2, 0, 2, 0⟩) = 12 := by
  norm_num [minkowski, boostWith]

/-- The normalization factor cannot be replaced by `g = 1` at `v = 1/2`. -/
theorem unnormalized_boost_interval_counterexample :
    minkowski (boostWith 1 (1 / 2) ⟨1, 0, 0, 0⟩)
        (boostWith 1 (1 / 2) ⟨1, 0, 0, 0⟩) = 3 / 4 ∧
      minkowski (⟨1, 0, 0, 0⟩ : Vec4) ⟨1, 0, 0, 0⟩ = 1 := by
  norm_num [minkowski, boostWith]

/-- The light-fixed-point formula is not unrestricted: its denominator vanishes at
`w=-1`, and totalized Lean division must not be read as a physical conclusion. -/
theorem addVelocity_zero_denominator_counterexample :
    1 + (1 : ℝ) * (-1) = 0 ∧ addVelocity 1 (-1) = 0 := by
  norm_num [addVelocity]

/-- Nonzero denominator and nonnegative numerator alone do not justify the unsigned
square-root formula. Here `D=-1`, `N=49/4`, so the proposed right side is negative. -/
theorem speed_sqrt_requires_positive_denominator :
    speedDenominator (1 / 2) (-4) 0 = -1 ∧
      speedNumerator (1 / 2) (-4) 0 = 49 / 4 ∧
      Real.sqrt (transformedVx (1 / 2) (-4) 0 ^ 2 +
          transformedVy (1 / 2) (-4) 0 ^ 2) ≠
        Real.sqrt (speedNumerator (1 / 2) (-4) 0) /
          speedDenominator (1 / 2) (-4) 0 := by
  have hD : speedDenominator (1 / 2) (-4) 0 = -1 := by
    norm_num [speedDenominator]
  have hN : speedNumerator (1 / 2) (-4) 0 = 49 / 4 := by
    norm_num [speedNumerator]
  refine ⟨hD, hN, ?_⟩
  intro heq
  have hp : 0 < Real.sqrt (speedNumerator (1 / 2) (-4) 0) := by
    apply Real.sqrt_pos.2
    rw [hN]
    norm_num
  have hn : Real.sqrt (speedNumerator (1 / 2) (-4) 0) /
      speedDenominator (1 / 2) (-4) 0 < 0 := by
    rw [hD]
    linarith
  have hnn := Real.sqrt_nonneg (transformedVx (1 / 2) (-4) 0 ^ 2 +
    transformedVy (1 / 2) (-4) 0 ^ 2)
  rw [heq] at hnn
  linarith

/-- The signed interval does include opposite signs; no one-sided `0 ≤ v` restriction
has silently replaced `|v| < 1`. -/
theorem signed_sublight_composition_example :
    addVelocity (1 / 2) (-1 / 4) = 2 / 7 ∧ Admissible (2 / 7 : ℝ) := by
  norm_num [addVelocity, Admissible]

/-- The scale equations alone have the negative witness excluded only by an additional
positive orientation/normalization choice. -/
theorem scale_equations_negative_witness :
    (-1 : ℝ) * (-1) = 1 ∧ (-1 : ℝ) = -1 ∧ (-1 : ℝ) ≠ 1 := by
  norm_num

end
end PalomarEinstein.E1
