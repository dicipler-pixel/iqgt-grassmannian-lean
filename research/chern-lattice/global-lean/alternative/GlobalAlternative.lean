import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # Oriented stereographic chart for the global Chern-lattice models

This file proves local analytic facts only.  It does not define a topological
degree and does not assert that a torus integral has been evaluated.  The two
`HasDerivAt` theorems identify the vectors in the signed area formula as actual
coordinate derivatives.
-/
namespace ChernLattice.GlobalAlternative

open Matrix
open scoped Matrix

noncomputable section

abbrev R3 := Fin 3 → ℝ

/-- Squared denominator of the north-pole stereographic chart. -/
def chartDenom (u v : ℝ) : ℝ := 1 + u ^ 2 + v ^ 2

/-- Inverse stereographic parametrization, with the accepted orientation:
`(0,0)` maps to the north pole `(0,0,1)`. -/
def stereo (u v : ℝ) : R3 :=
  ![2 * u / chartDenom u v,
    2 * v / chartDenom u v,
    (1 - u ^ 2 - v ^ 2) / chartDenom u v]

/-- The `u`-coordinate tangent, simplified by the quotient rule. -/
def stereoU (u v : ℝ) : R3 :=
  ![2 * (1 - u ^ 2 + v ^ 2) / (chartDenom u v) ^ 2,
    -4 * u * v / (chartDenom u v) ^ 2,
    -4 * u / (chartDenom u v) ^ 2]

/-- The `v`-coordinate tangent, simplified by the quotient rule. -/
def stereoV (u v : ℝ) : R3 :=
  ![-4 * u * v / (chartDenom u v) ^ 2,
    2 * (1 + u ^ 2 - v ^ 2) / (chartDenom u v) ^ 2,
    -4 * v / (chartDenom u v) ^ 2]

lemma chartDenom_pos (u v : ℝ) : 0 < chartDenom u v := by
  unfold chartDenom
  positivity

lemma chartDenom_ne_zero (u v : ℝ) : chartDenom u v ≠ 0 :=
  (chartDenom_pos u v).ne'

lemma hasDerivAt_chartDenom_u (u v : ℝ) :
    HasDerivAt (fun t : ℝ => chartDenom t v) (2 * u) u := by
  have hu : HasDerivAt (fun t : ℝ => t ^ 2) (2 * u) u := by
    simpa using (hasDerivAt_pow (𝕜 := ℝ) 2 u)
  have h0 : HasDerivAt
      ((fun _ : ℝ => (1 : ℝ)) + (fun t : ℝ => t ^ 2) + (fun _ : ℝ => v ^ 2))
      (2 * u) u := by
    apply HasDerivAt.congr_deriv (f' := 0 + 2 * u + 0) (g' := 2 * u)
    · exact ((hasDerivAt_const u (1 : ℝ)).add hu).add (hasDerivAt_const u (v ^ 2))
    · ring
  exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)

lemma hasDerivAt_chartDenom_v (u v : ℝ) :
    HasDerivAt (fun t : ℝ => chartDenom u t) (2 * v) v := by
  have hv : HasDerivAt (fun t : ℝ => t ^ 2) (2 * v) v := by
    simpa using (hasDerivAt_pow (𝕜 := ℝ) 2 v)
  have h0 : HasDerivAt
      ((fun _ : ℝ => (1 : ℝ)) + (fun _ : ℝ => u ^ 2) + (fun t : ℝ => t ^ 2))
      (2 * v) v := by
    apply HasDerivAt.congr_deriv (f' := 0 + 0 + 2 * v) (g' := 2 * v)
    · exact ((hasDerivAt_const v (1 : ℝ)).add (hasDerivAt_const v (u ^ 2))).add hv
    · ring
  exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)

lemma hasDerivAt_stereo_u (u v : ℝ) :
    HasDerivAt (fun t : ℝ => stereo t v) (stereoU u v) u := by
  have hD := hasDerivAt_chartDenom_u u v
  have hDx : HasDerivAt (fun t : ℝ => 2 * t) 2 u := by
    simpa using (hasDerivAt_id u).const_mul (2 : ℝ)
  have hu : HasDerivAt (fun t : ℝ => t ^ 2) (2 * u) u := by
    simpa using (hasDerivAt_pow (𝕜 := ℝ) 2 u)
  have hDz0 : HasDerivAt
      ((fun _ : ℝ => (1 : ℝ)) - (fun t : ℝ => t ^ 2) - (fun _ : ℝ => v ^ 2))
      (-2 * u) u := by
    apply HasDerivAt.congr_deriv (f' := 0 - 2 * u - 0) (g' := -2 * u)
    · exact ((hasDerivAt_const u (1 : ℝ)).sub hu).sub (hasDerivAt_const u (v ^ 2))
    · ring
  have hDz : HasDerivAt (fun t : ℝ => 1 - t ^ 2 - v ^ 2) (-2 * u) u :=
    hDz0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
  have hx := hDx.fun_div hD (chartDenom_ne_zero u v)
  have hy := (hasDerivAt_const u (2 * v)).fun_div hD (chartDenom_ne_zero u v)
  have hz := hDz.fun_div hD (chartDenom_ne_zero u v)
  rw [hasDerivAt_pi]
  intro i
  fin_cases i
  · change HasDerivAt (fun t : ℝ => 2 * t / chartDenom t v)
      (2 * (1 - u ^ 2 + v ^ 2) / (chartDenom u v) ^ 2) u
    convert hx using 1 <;> field_simp [chartDenom_ne_zero] <;>
      simp only [chartDenom] <;> ring
  · change HasDerivAt (fun t : ℝ => 2 * v / chartDenom t v)
      (-4 * u * v / (chartDenom u v) ^ 2) u
    convert hy using 1 <;> field_simp [chartDenom_ne_zero] <;>
      simp only [chartDenom] <;> ring
  · change HasDerivAt (fun t : ℝ => (1 - t ^ 2 - v ^ 2) / chartDenom t v)
      (-4 * u / (chartDenom u v) ^ 2) u
    convert hz using 1 <;> field_simp [chartDenom_ne_zero] <;>
      simp only [chartDenom] <;> ring

lemma hasDerivAt_stereo_v (u v : ℝ) :
    HasDerivAt (fun t : ℝ => stereo u t) (stereoV u v) v := by
  have hD := hasDerivAt_chartDenom_v u v
  have hDy : HasDerivAt (fun t : ℝ => 2 * t) 2 v := by
    simpa using (hasDerivAt_id v).const_mul (2 : ℝ)
  have hv : HasDerivAt (fun t : ℝ => t ^ 2) (2 * v) v := by
    simpa using (hasDerivAt_pow (𝕜 := ℝ) 2 v)
  have hDz0 : HasDerivAt
      ((fun _ : ℝ => (1 : ℝ)) - (fun _ : ℝ => u ^ 2) - (fun t : ℝ => t ^ 2))
      (-2 * v) v := by
    apply HasDerivAt.congr_deriv (f' := 0 - 0 - 2 * v) (g' := -2 * v)
    · exact ((hasDerivAt_const v (1 : ℝ)).sub (hasDerivAt_const v (u ^ 2))).sub hv
    · ring
  have hDz : HasDerivAt (fun t : ℝ => 1 - u ^ 2 - t ^ 2) (-2 * v) v :=
    hDz0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
  have hx := (hasDerivAt_const v (2 * u)).fun_div hD (chartDenom_ne_zero u v)
  have hy := hDy.fun_div hD (chartDenom_ne_zero u v)
  have hz := hDz.fun_div hD (chartDenom_ne_zero u v)
  rw [hasDerivAt_pi]
  intro i
  fin_cases i
  · change HasDerivAt (fun t : ℝ => 2 * u / chartDenom u t)
      (-4 * u * v / (chartDenom u v) ^ 2) v
    convert hx using 1 <;> field_simp [chartDenom_ne_zero] <;>
      simp only [chartDenom] <;> ring
  · change HasDerivAt (fun t : ℝ => 2 * t / chartDenom u t)
      (2 * (1 + u ^ 2 - v ^ 2) / (chartDenom u v) ^ 2) v
    convert hy using 1 <;> field_simp [chartDenom_ne_zero] <;>
      simp only [chartDenom] <;> ring
  · change HasDerivAt (fun t : ℝ => (1 - u ^ 2 - t ^ 2) / chartDenom u t)
      (-4 * v / (chartDenom u v) ^ 2) v
    convert hz using 1 <;> field_simp [chartDenom_ne_zero] <;>
      simp only [chartDenom] <;> ring

lemma stereo_dot_self (u v : ℝ) : stereo u v ⬝ᵥ stereo u v = 1 := by
  simp [stereo, chartDenom, vec3_dotProduct]
  have h : (1 + u ^ 2 + v ^ 2 : ℝ) ≠ 0 := by positivity
  field_simp
  ring

lemma stereo_oriented_area (u v : ℝ) :
    stereo u v ⬝ᵥ (stereoU u v ⨯₃ stereoV u v) =
      4 / (chartDenom u v) ^ 2 := by
  simp [stereo, stereoU, stereoV, cross_apply, vec3_dotProduct]
  have h : chartDenom u v ≠ 0 := chartDenom_ne_zero u v
  field_simp [chartDenom]
  simp only [chartDenom]
  ring

/-- Signed area with the tangent vectors supplied by actual derivative proofs. -/
lemma stereo_oriented_area_deriv (u v : ℝ) :
    stereo u v ⬝ᵥ
      ((deriv (fun t : ℝ => stereo t v) u) ⨯₃
       (deriv (fun t : ℝ => stereo u t) v)) =
      4 / (chartDenom u v) ^ 2 := by
  rw [(hasDerivAt_stereo_u u v).deriv, (hasDerivAt_stereo_v u v).deriv]
  exact stereo_oriented_area u v

lemma stereo_oriented_area_pos (u v : ℝ) :
    0 < stereo u v ⬝ᵥ (stereoU u v ⨯₃ stereoV u v) := by
  rw [stereo_oriented_area]
  exact div_pos (by norm_num) (pow_pos (chartDenom_pos u v) 2)

@[simp] lemma stereo_zero_zero : stereo 0 0 = ![0, 0, 1] := by
  ext i
  fin_cases i <;> norm_num [stereo, chartDenom]

/-- The north-chart inverse recovers the two chart coordinates. -/
lemma stereo_inverse_north (u v : ℝ) :
    ((stereo u v 0) / (1 + stereo u v 2),
     (stereo u v 1) / (1 + stereo u v 2)) = (u, v) := by
  have hden : 1 + stereo u v 2 = 2 / chartDenom u v := by
    simp [stereo, chartDenom]
    have h : (1 + u ^ 2 + v ^ 2 : ℝ) ≠ 0 := by positivity
    field_simp
    ring
  rw [hden]
  apply Prod.ext <;>
    simp [stereo] <;>
    field_simp [chartDenom_ne_zero] <;> ring

/-- Radial antiderivative for the stereographic area density. -/
def radialPotential (r : ℝ) : ℝ := -2 / (1 + r ^ 2)

/-- Radial density after the polar Jacobian is included. -/
def radialDensity (r : ℝ) : ℝ := 4 * r / (1 + r ^ 2) ^ 2

lemma hasDerivAt_radialPotential (r : ℝ) :
    HasDerivAt radialPotential (radialDensity r) r := by
  have hD : HasDerivAt (fun t : ℝ => 1 + t ^ 2) (2 * r) r := by
    have hpow : HasDerivAt (fun t : ℝ => t ^ 2) (2 * r) r := by
      simpa using (hasDerivAt_pow (𝕜 := ℝ) 2 r)
    have h0 : HasDerivAt ((fun _ : ℝ => (1 : ℝ)) + (fun t : ℝ => t ^ 2))
        (2 * r) r := by
      apply HasDerivAt.congr_deriv (f' := 0 + 2 * r) (g' := 2 * r)
      · exact (hasDerivAt_const r (1 : ℝ)).add hpow
      · ring
    exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
  have h := (hasDerivAt_const r (-2 : ℝ)).fun_div hD (by positivity : (1 + r ^ 2 : ℝ) ≠ 0)
  unfold radialPotential radialDensity
  convert h using 1 <;> field_simp <;> ring

lemma radialDensity_nonneg {r : ℝ} (hr : 0 < r) : 0 ≤ radialDensity r := by
  unfold radialDensity
  positivity

lemma tendsto_radialPotential :
    Filter.Tendsto radialPotential Filter.atTop (nhds 0) := by
  unfold radialPotential
  apply Filter.Tendsto.div_atTop tendsto_const_nhds
  exact Filter.tendsto_atTop_add_const_left Filter.atTop 1
    (Filter.tendsto_pow_atTop (by norm_num : (2 : ℕ) ≠ 0))

lemma integral_radialDensity : ∫ r in Set.Ioi (0 : ℝ), radialDensity r = 2 := by
  have h := MeasureTheory.integral_Ioi_of_hasDerivAt_of_nonneg'
    (g := radialPotential) (g' := radialDensity)
    (fun r _ => hasDerivAt_radialPotential r)
    (fun _ hr => radialDensity_nonneg hr) tendsto_radialPotential
  norm_num [radialPotential] at h ⊢
  exact h

/-- The full oriented area of the unit sphere in the punctured stereographic
plane chart is `4 * π`.  The omitted projective point does not enter this
Lebesgue plane integral; no torus map or torus degree is asserted here. -/
lemma integral_stereo_area_plane :
    (∫ p : ℝ × ℝ, 4 / (chartDenom p.1 p.2) ^ 2) = 4 * Real.pi := by
  let f : ℝ × ℝ → ℝ := fun p => 4 / (chartDenom p.1 p.2) ^ 2
  have hpolar := integral_comp_polarCoord_symm f
  change (∫ p : ℝ × ℝ, f p) = 4 * Real.pi
  rw [← hpolar]
  have hsimplify (p : ℝ × ℝ) :
      p.1 • f (polarCoord.symm p) = radialDensity p.1 * (1 : ℝ) := by
    have hsq : (p.1 * Real.cos p.2) ^ 2 + (p.1 * Real.sin p.2) ^ 2 = p.1 ^ 2 := by
      calc
        _ = p.1 ^ 2 * (Real.cos p.2 ^ 2 + Real.sin p.2 ^ 2) := by ring
        _ = p.1 ^ 2 := by rw [Real.cos_sq_add_sin_sq]; ring
    have hden : 1 + (p.1 * Real.cos p.2) ^ 2 + (p.1 * Real.sin p.2) ^ 2 =
        1 + p.1 ^ 2 := by
      calc
        _ = 1 + ((p.1 * Real.cos p.2) ^ 2 + (p.1 * Real.sin p.2) ^ 2) := by ring
        _ = 1 + p.1 ^ 2 := by rw [hsq]
    simp only [f, polarCoord_symm_apply, smul_eq_mul, chartDenom, radialDensity]
    rw [hden]
    ring
  simp_rw [hsimplify]
  rw [polarCoord_target, MeasureTheory.Measure.volume_eq_prod ℝ ℝ]
  rw [MeasureTheory.setIntegral_prod_mul (μ := MeasureTheory.volume)
    (ν := MeasureTheory.volume) radialDensity (fun _ : ℝ => (1 : ℝ))]
  rw [integral_radialDensity]
  simp [Real.volume_Ioo]
  rw [max_eq_left (by positivity : 0 ≤ Real.pi + Real.pi)]
  ring

#print axioms ChernLattice.GlobalAlternative.chartDenom_pos
#print axioms ChernLattice.GlobalAlternative.chartDenom_ne_zero
#print axioms ChernLattice.GlobalAlternative.hasDerivAt_chartDenom_u
#print axioms ChernLattice.GlobalAlternative.hasDerivAt_chartDenom_v
#print axioms ChernLattice.GlobalAlternative.hasDerivAt_stereo_u
#print axioms ChernLattice.GlobalAlternative.hasDerivAt_stereo_v
#print axioms ChernLattice.GlobalAlternative.stereo_zero_zero
#print axioms ChernLattice.GlobalAlternative.stereo_dot_self
#print axioms ChernLattice.GlobalAlternative.stereo_oriented_area
#print axioms ChernLattice.GlobalAlternative.stereo_oriented_area_deriv
#print axioms ChernLattice.GlobalAlternative.stereo_oriented_area_pos
#print axioms ChernLattice.GlobalAlternative.stereo_inverse_north
#print axioms ChernLattice.GlobalAlternative.hasDerivAt_radialPotential
#print axioms ChernLattice.GlobalAlternative.radialDensity_nonneg
#print axioms ChernLattice.GlobalAlternative.tendsto_radialPotential
#print axioms ChernLattice.GlobalAlternative.integral_radialDensity
#print axioms ChernLattice.GlobalAlternative.integral_stereo_area_plane

end
end ChernLattice.GlobalAlternative
