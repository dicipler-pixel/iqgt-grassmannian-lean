import Mathlib.Probability.BrownianMotion.Basic
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Brownian motion: source coefficient algebra and modern pre-Brownian moments

The source equations are *Annalen der Physik* (4) 17 (1905), §3, pp. 554--556,
and the one-coordinate displacement formula in §§4--5.  `Pᵣ` below is particle
radius, not pressure.  The Gaussian process statements are a modern strengthening
using Mathlib's genuine `IsPreBrownianReal`; they do not formalize Einstein's
jump-kernel Taylor approximation or the point-source PDE calculation.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Topology BigOperators

namespace PalomarEinstein.E2

/-- One-coordinate displacement `√(2D) B_t` in the modern pre-Brownian model. -/
noncomputable def displacement (D : ℝ) (B : ℝ≥0 → Ω → ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  Real.sqrt (2 * D) * B t ω

/-- Variance of a real pre-Brownian coordinate, directly from its Gaussian law. -/
theorem preBrownian_variance {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {μ : Measure Ω} (hB : IsPreBrownianReal B μ) (t : ℝ≥0) :
    Var[B t; μ] = (t : ℝ) := by
  rw [(hB.hasLaw_eval t).variance_eq, variance_id_gaussianReal]

/-- The displacement is centered. -/
theorem mean_displacement {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {μ : Measure Ω} (hB : IsPreBrownianReal B μ)
    (D : ℝ) (t : ℝ≥0) : μ[displacement D B t] = 0 := by
  simp only [displacement, integral_const_mul, hB.integral_eval, mul_zero]

/-- Exact one-coordinate second moment; `D = 0` is allowed. -/
theorem meanSquare_displacement {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {μ : Measure Ω} (hB : IsPreBrownianReal B μ)
    {D : ℝ} (hD : 0 ≤ D) (t : ℝ≥0) :
    μ[fun ω => (displacement D B t ω) ^ 2] = 2 * D * (t : ℝ) := by
  have hmean : μ[displacement D B t] = 0 := mean_displacement hB D t
  have hvar : Var[displacement D B t; μ] = 2 * D * (t : ℝ) := by
    unfold displacement
    rw [variance_const_mul, preBrownian_variance hB]
    rw [Real.sq_sqrt (by linarith : 0 ≤ 2 * D)]
  have hmeas : AEMeasurable (displacement D B t) μ :=
    (hB.aemeasurable t).const_mul (Real.sqrt (2 * D))
  rw [variance_of_integral_eq_zero hmeas hmean] at hvar
  exact hvar

/-- Integrability needed to add three one-coordinate second moments. -/
theorem integrable_displacement_sq {Ω : Type*} [MeasurableSpace Ω]
    {B : ℝ≥0 → Ω → ℝ} {μ : Measure Ω} (hB : IsPreBrownianReal B μ)
    (D : ℝ) (t : ℝ≥0) :
    Integrable (fun ω => (displacement D B t ω) ^ 2) μ := by
  unfold displacement
  exact ((hB.isGaussianProcess.hasGaussianLaw_eval t).memLp_two.const_mul _).integrable_sq

/-- Three-coordinate squared-radius moment.  Integration adds the three squares
without an independence hypothesis; independence would matter for the joint law,
not for this particular expectation sum. -/
theorem meanSquare_radius3 {Ω : Type*} [MeasurableSpace Ω]
    {Bx By Bz : ℝ≥0 → Ω → ℝ} {μ : Measure Ω}
    (hBx : IsPreBrownianReal Bx μ) (hBy : IsPreBrownianReal By μ)
    (hBz : IsPreBrownianReal Bz μ) {D : ℝ} (hD : 0 ≤ D) (t : ℝ≥0) :
    μ[fun ω => (displacement D Bx t ω) ^ 2 +
      (displacement D By t ω) ^ 2 + (displacement D Bz t ω) ^ 2] =
        6 * D * (t : ℝ) := by
  have hx := integrable_displacement_sq hBx D t
  have hy := integrable_displacement_sq hBy D t
  have hz := integrable_displacement_sq hBz D t
  have hxy := integral_add hx hy
  have hxyz := integral_add (hx.add hy) hz
  simp only [Pi.add_apply] at hxy hxyz
  rw [hxyz, hxy, meanSquare_displacement hBx hD, meanSquare_displacement hBy hD,
    meanSquare_displacement hBz hD]
  ring

/-- Positive viscosity and particle radius make the Stokes denominator nonzero. -/
theorem stokesDenominator_ne_zero {k Pᵣ : ℝ} (hk : 0 < k) (hPᵣ : 0 < Pᵣ) :
    6 * Real.pi * k * Pᵣ ≠ 0 := by positivity

/-- Elimination of force between thermodynamic equilibrium and zero total flux.
A nonzero density gradient and nonzero Stokes denominator are essential. -/
theorem diffusionCoefficient_of_equilibria {R T N K ν νx D k Pᵣ : ℝ}
    (_hmobility : 6 * Real.pi * k * Pᵣ ≠ 0) (hνx : νx ≠ 0)
    (hforce : K * ν = (R * T / N) * νx)
    (hflux : ν * K / (6 * Real.pi * k * Pᵣ) = D * νx) :
    D = (R * T / N) * (1 / (6 * Real.pi * k * Pᵣ)) := by
  rw [mul_comm ν K, hforce] at hflux
  apply mul_right_cancel₀ hνx
  rw [← hflux]
  field_simp [_hmobility]

/-- Positive physical data give a positive Stokes--Einstein coefficient. -/
theorem diffusionCoefficient_pos {R T N k Pᵣ : ℝ}
    (hR : 0 < R) (hT : 0 < T) (hN : 0 < N) (hk : 0 < k) (hPᵣ : 0 < Pᵣ) :
    0 < (R * T / N) * (1 / (6 * Real.pi * k * Pᵣ)) := by positivity

/-- Algebraic one-coordinate RMS elimination.  Nonnegative time is the needed
square-root hypothesis; physical positivity of the coefficient is handled separately. -/
theorem rms_displacement_elimination {R T N k Pᵣ D t : ℝ}
    (hD : D = (R * T / N) * (1 / (6 * Real.pi * k * Pᵣ)))
    (ht : 0 ≤ t) :
    Real.sqrt (2 * D * t) = Real.sqrt t *
      Real.sqrt ((R * T / N) * (1 / (3 * Real.pi * k * Pᵣ))) := by
  rw [hD]
  have hfactor : 2 * ((R * T / N) * (1 / (6 * Real.pi * k * Pᵣ))) * t =
      t * ((R * T / N) * (1 / (3 * Real.pi * k * Pᵣ))) := by ring
  rw [hfactor, Real.sqrt_mul ht]

end PalomarEinstein.E2

#print axioms PalomarEinstein.E2.preBrownian_variance
#print axioms PalomarEinstein.E2.mean_displacement
#print axioms PalomarEinstein.E2.meanSquare_displacement
#print axioms PalomarEinstein.E2.integrable_displacement_sq
#print axioms PalomarEinstein.E2.meanSquare_radius3
#print axioms PalomarEinstein.E2.stokesDenominator_ne_zero
#print axioms PalomarEinstein.E2.diffusionCoefficient_of_equilibria
#print axioms PalomarEinstein.E2.diffusionCoefficient_pos
#print axioms PalomarEinstein.E2.rms_displacement_elimination
