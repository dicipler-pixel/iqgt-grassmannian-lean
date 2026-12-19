import E2.Historical.LightQuanta
import E2.Historical.BrownianMotion
import E2.Historical.MassEnergy

/-!
# Integrated E2 wrappers

These wrappers connect only proved coefficient and modern moment layers.  They do
not identify Einstein's historical jump-kernel derivation with the modern process
construction.  In the stochastic results, time is `ℝ≥0`; in the algebraic result,
`0 ≤ t` is explicit.  The positive wrapper also exposes all positive physical data.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Topology BigOperators

namespace PalomarEinstein.E2

/-- Compose the two Brownian coefficient eliminations, retaining both the
nondegenerate equilibrium hypotheses and the nonnegative-time guard. -/
theorem rms_displacement_of_equilibria {R T N K ν νx D k Pᵣ t : ℝ}
    (hmobility : 6 * Real.pi * k * Pᵣ ≠ 0) (hνx : νx ≠ 0)
    (hforce : K * ν = (R * T / N) * νx)
    (hflux : ν * K / (6 * Real.pi * k * Pᵣ) = D * νx)
    (ht : 0 ≤ t) :
    Real.sqrt (2 * D * t) = Real.sqrt t *
      Real.sqrt ((R * T / N) * (1 / (3 * Real.pi * k * Pᵣ))) :=
  rms_displacement_elimination
    (diffusionCoefficient_of_equilibria hmobility hνx hforce hflux) ht

/-- Square-root mean-square displacement of a modern pre-Brownian coordinate,
with its coefficient constrained by the source equilibrium equations. -/
theorem rms_preBrownian_displacement_of_equilibria {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {μ : Measure Ω} (hB : IsPreBrownianReal B μ)
    {R T N K ν νx D k Pᵣ : ℝ} (hD : 0 ≤ D)
    (hmobility : 6 * Real.pi * k * Pᵣ ≠ 0) (hνx : νx ≠ 0)
    (hforce : K * ν = (R * T / N) * νx)
    (hflux : ν * K / (6 * Real.pi * k * Pᵣ) = D * νx) (t : ℝ≥0) :
    Real.sqrt (μ[fun ω => (displacement D B t ω) ^ 2]) = Real.sqrt (t : ℝ) *
      Real.sqrt ((R * T / N) * (1 / (3 * Real.pi * k * Pᵣ))) := by
  rw [meanSquare_displacement hB hD]
  exact rms_displacement_of_equilibria hmobility hνx hforce hflux (by positivity)

/-- The same integrated result with positive gas constant, temperature, Avogadro
constant, viscosity, and particle radius.  These hypotheses discharge both the
Stokes denominator and the process coefficient's nonnegativity. -/
theorem rms_preBrownian_displacement_of_positive_equilibria
    {Ω : Type*} [MeasurableSpace Ω] {B : ℝ≥0 → Ω → ℝ} {μ : Measure Ω}
    (hB : IsPreBrownianReal B μ) {R T N K ν νx D k Pᵣ : ℝ}
    (hR : 0 < R) (hT : 0 < T) (hN : 0 < N) (hk : 0 < k) (hPᵣ : 0 < Pᵣ)
    (hνx : νx ≠ 0) (hforce : K * ν = (R * T / N) * νx)
    (hflux : ν * K / (6 * Real.pi * k * Pᵣ) = D * νx) (t : ℝ≥0) :
    Real.sqrt (μ[fun ω => (displacement D B t ω) ^ 2]) = Real.sqrt (t : ℝ) *
      Real.sqrt ((R * T / N) * (1 / (3 * Real.pi * k * Pᵣ))) := by
  have hmobility := stokesDenominator_ne_zero hk hPᵣ
  have hcoef := diffusionCoefficient_of_equilibria hmobility hνx hforce hflux
  have hD : 0 ≤ D := by
    rw [hcoef]
    exact (diffusionCoefficient_pos hR hT hN hk hPᵣ).le
  exact rms_preBrownian_displacement_of_equilibria hB hD hmobility hνx hforce hflux t

end PalomarEinstein.E2

#print axioms PalomarEinstein.E2.rms_displacement_of_equilibria
#print axioms PalomarEinstein.E2.rms_preBrownian_displacement_of_equilibria
#print axioms PalomarEinstein.E2.rms_preBrownian_displacement_of_positive_equilibria
