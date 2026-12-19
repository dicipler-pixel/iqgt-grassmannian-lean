import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Global normalization and north differential of the elementary model

The codomain `Fin 3 → ℝ` is coordinate space.  The theorem
`normalized_sq_sum` is the exact assertion that the normalized map takes values
in the Euclidean unit sphere.  No topological degree statement is assumed or
proved in this file. -/

namespace ChernLattice.Global

open scoped Matrix ContDiff

noncomputable section

/-- A point of the universal cover of the Brillouin torus. -/
local notation "BasePoint" => ℝ × ℝ

/-- The unnormalized mass-minus-one trigonometric vector. -/
def raw (p : BasePoint) : Fin 3 → ℝ :=
  ![Real.sin p.1, Real.sin p.2, -1 + Real.cos p.1 + Real.cos p.2]

/-- Squared Euclidean radius, expanded in coordinates. -/
def radiusSq (p : BasePoint) : ℝ :=
  Real.sin p.1 ^ 2 + Real.sin p.2 ^ 2 +
    (-1 + Real.cos p.1 + Real.cos p.2) ^ 2

/-- The everywhere positive radius. -/
def radius (p : BasePoint) : ℝ := Real.sqrt (radiusSq p)

/-- The globally normalized spherical vector. -/
def normalized (p : BasePoint) : Fin 3 → ℝ := (radius p)⁻¹ • raw p

/-- The differential predicted at the unique north preimage. -/
def northTangent : BasePoint →L[ℝ] (Fin 3 → ℝ) :=
  ContinuousLinearMap.pi
    ![ContinuousLinearMap.fst ℝ ℝ ℝ, ContinuousLinearMap.snd ℝ ℝ ℝ, 0]

lemma radiusSq_eq (p : BasePoint) :
    radiusSq p = 1 + 2 * (1 - Real.cos p.1) * (1 - Real.cos p.2) := by
  have hx := Real.sin_sq_add_cos_sq p.1
  have hy := Real.sin_sq_add_cos_sq p.2
  simp only [radiusSq]
  nlinarith

lemma radiusSq_eq_raw (p : BasePoint) :
    radiusSq p = raw p 0 ^ 2 + raw p 1 ^ 2 + raw p 2 ^ 2 := by
  simp [radiusSq, raw]

lemma one_le_radiusSq (p : BasePoint) : 1 ≤ radiusSq p := by
  rw [radiusSq_eq]
  have hx : 0 ≤ 1 - Real.cos p.1 := sub_nonneg.mpr (Real.cos_le_one _)
  have hy : 0 ≤ 1 - Real.cos p.2 := sub_nonneg.mpr (Real.cos_le_one _)
  nlinarith [mul_nonneg hx hy]

lemma radiusSq_le_nine (p : BasePoint) : radiusSq p ≤ 9 := by
  rw [radiusSq_eq]
  have hx0 : 0 ≤ 1 - Real.cos p.1 := sub_nonneg.mpr (Real.cos_le_one _)
  have hy0 : 0 ≤ 1 - Real.cos p.2 := sub_nonneg.mpr (Real.cos_le_one _)
  have hx2 : 1 - Real.cos p.1 ≤ 2 := by
    have := Real.neg_one_le_cos p.1
    linarith
  have hy2 : 1 - Real.cos p.2 ≤ 2 := by
    have := Real.neg_one_le_cos p.2
    linarith
  have hprod : (1 - Real.cos p.1) * (1 - Real.cos p.2) ≤ 2 * 2 :=
    mul_le_mul hx2 hy2 hy0 (by norm_num)
  nlinarith

lemma radiusSq_pos (p : BasePoint) : 0 < radiusSq p :=
  lt_of_lt_of_le zero_lt_one (one_le_radiusSq p)

lemma radius_pos (p : BasePoint) : 0 < radius p :=
  Real.sqrt_pos.mpr (radiusSq_pos p)

lemma radius_ne_zero (p : BasePoint) : radius p ≠ 0 := (radius_pos p).ne'

lemma radius_sq (p : BasePoint) : radius p ^ 2 = radiusSq p := by
  rw [radius, Real.sq_sqrt]
  exact (radiusSq_pos p).le

lemma normalized_sq_sum (p : BasePoint) :
    normalized p 0 ^ 2 + normalized p 1 ^ 2 + normalized p 2 ^ 2 = 1 := by
  have hr := radius_ne_zero p
  simp only [normalized, Pi.smul_apply, smul_eq_mul]
  calc
    ((radius p)⁻¹ * raw p 0) ^ 2 + ((radius p)⁻¹ * raw p 1) ^ 2 +
        ((radius p)⁻¹ * raw p 2) ^ 2 =
        (raw p 0 ^ 2 + raw p 1 ^ 2 + raw p 2 ^ 2) / radius p ^ 2 := by
      field_simp
    _ = 1 := by
      rw [← radiusSq_eq_raw, ← radius_sq]
      exact div_self (pow_ne_zero 2 hr)

lemma normalized_zero : normalized (0, 0) = ![0, 0, 1] := by
  ext i
  fin_cases i <;> norm_num [normalized, radius, radiusSq, raw]

lemma northTangent_apply (v : BasePoint) :
    northTangent v = ![v.1, v.2, 0] := by
  ext i
  fin_cases i <;> simp [northTangent]

lemma northTangent_injective : Function.Injective northTangent := by
  intro v w h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  rw [northTangent_apply, northTangent_apply] at h0 h1
  simp only [Matrix.cons_val_zero] at h0
  simp only [Matrix.cons_val_one] at h1
  exact Prod.ext h0 h1

lemma northTangent_fst (v : BasePoint) : northTangent v 0 = v.1 := by
  rw [northTangent_apply]
  rfl

lemma northTangent_snd (v : BasePoint) : northTangent v 1 = v.2 := by
  rw [northTangent_apply]
  rfl

lemma northTangent_third (v : BasePoint) : northTangent v 2 = 0 := by
  rw [northTangent_apply]
  rfl

lemma eq_northTangent_of_third_eq_zero {q : Fin 3 → ℝ} (hq : q 2 = 0) :
    q = northTangent (q 0, q 1) := by
  rw [northTangent_apply]
  ext i
  fin_cases i <;> simp [hq]

lemma finrank_range_northTangent :
    Module.finrank ℝ (LinearMap.range northTangent.toLinearMap) = 2 := by
  calc
    Module.finrank ℝ (LinearMap.range northTangent.toLinearMap) =
        Module.finrank ℝ (ℝ × ℝ) :=
      LinearMap.finrank_range_of_inj northTangent_injective
    _ = 2 := by simp

/-- In the standard north coordinate projection `(q₀,q₁,q₂) ↦ (q₀,q₁)`,
the derivative at the origin is literally the identity on `ℝ × ℝ`. -/
lemma northCoordinates_northTangent (v : BasePoint) :
    (northTangent v 0, northTangent v 1) = v := by
  rw [northTangent_fst, northTangent_snd]

lemma hasFDerivAt_raw_zero : HasFDerivAt raw northTangent (0, 0) := by
  rw [show raw = fun p i =>
      (![Real.sin p.1, Real.sin p.2, -1 + Real.cos p.1 + Real.cos p.2] :
        Fin 3 → ℝ) i by rfl]
  apply hasFDerivAt_pi.mpr
  intro i
  fin_cases i
  · simpa [northTangent] using
      (hasFDerivAt_fst (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).sin
  · simpa [northTangent] using
      (hasFDerivAt_snd (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).sin
  · have hx := (hasFDerivAt_fst (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).cos
    have hy := (hasFDerivAt_snd (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).cos
    have h := ((hasFDerivAt_const (x := ((0, 0) : BasePoint))
      (c := (-1 : ℝ))).add hx).add hy
    have h0 : HasFDerivAt
        (((fun _ : BasePoint => (-1 : ℝ)) + (fun p => Real.cos p.1)) +
          (fun p => Real.cos p.2)) (0 : BasePoint →L[ℝ] ℝ) (0, 0) := by
      simpa using h
    have hm : HasFDerivAt
        (fun p : BasePoint => -1 + Real.cos p.1 + Real.cos p.2)
        (0 : BasePoint →L[ℝ] ℝ) (0, 0) :=
      h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun p => rfl)
    simpa [northTangent, raw] using hm

lemma hasFDerivAt_radiusSq_zero :
    HasFDerivAt radiusSq (0 : BasePoint →L[ℝ] ℝ) (0, 0) := by
  have hx := (hasFDerivAt_fst (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).sin
  have hy := (hasFDerivAt_snd (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).sin
  have hcx := (hasFDerivAt_fst (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).cos
  have hcy := (hasFDerivAt_snd (𝕜 := ℝ) (p := ((0, 0) : BasePoint))).cos
  have hmass := ((hasFDerivAt_const (x := ((0, 0) : BasePoint))
    (c := (-1 : ℝ))).add hcx).add hcy
  have hsq := hx.mul hx
  have htq := hy.mul hy
  have hmq := hmass.mul hmass
  have h := (hsq.add htq).add hmq
  have h0 : HasFDerivAt
      (((fun p : BasePoint => Real.sin p.1) * (fun p => Real.sin p.1) +
          (fun p => Real.sin p.2) * (fun p => Real.sin p.2)) +
        (((fun _ : BasePoint => (-1 : ℝ)) + (fun p => Real.cos p.1)) +
          (fun p => Real.cos p.2)) *
        (((fun _ : BasePoint => (-1 : ℝ)) + (fun p => Real.cos p.1)) +
          (fun p => Real.cos p.2)))
      (0 : BasePoint →L[ℝ] ℝ) (0, 0) := by
    simpa using h
  have hr : HasFDerivAt
      (fun p : BasePoint => Real.sin p.1 ^ 2 + Real.sin p.2 ^ 2 +
        (-1 + Real.cos p.1 + Real.cos p.2) ^ 2)
      (0 : BasePoint →L[ℝ] ℝ) (0, 0) :=
    h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun p => by
      simp only [Pi.add_apply, Pi.mul_apply, pow_two])
  exact hr

lemma hasFDerivAt_radius_zero :
    HasFDerivAt radius (0 : BasePoint →L[ℝ] ℝ) (0, 0) := by
  have h := hasFDerivAt_radiusSq_zero.sqrt (by
    norm_num [radiusSq] : radiusSq (0, 0) ≠ 0)
  have hr : HasFDerivAt (fun p : BasePoint => Real.sqrt (radiusSq p))
      (0 : BasePoint →L[ℝ] ℝ) (0, 0) := by
    simpa using h
  exact hr

lemma hasFDerivAt_normalized_zero : HasFDerivAt normalized northTangent (0, 0) := by
  have hrinv : HasFDerivAt (fun p => (radius p)⁻¹)
      (0 : BasePoint →L[ℝ] ℝ) (0, 0) := by
    have h := (hasFDerivAt_inv (radius_ne_zero (0, 0))).comp (0, 0)
      hasFDerivAt_radius_zero
    simpa [Function.comp_def] using h
  have h := hrinv.smul hasFDerivAt_raw_zero
  simpa [normalized, radius, radiusSq, raw] using h

lemma fderiv_normalized_zero : fderiv ℝ normalized (0, 0) = northTangent :=
  hasFDerivAt_normalized_zero.fderiv

lemma finrank_range_fderiv_normalized_zero :
    Module.finrank ℝ (LinearMap.range (fderiv ℝ normalized (0, 0)).toLinearMap) = 2 := by
  rw [fderiv_normalized_zero]
  exact finrank_range_northTangent

lemma contDiff_radiusSq {n : WithTop ℕ∞} : ContDiff ℝ n radiusSq := by
  unfold radiusSq
  fun_prop

lemma contDiff_radius {n : WithTop ℕ∞} : ContDiff ℝ n radius :=
  contDiff_radiusSq.sqrt (fun p => (radiusSq_pos p).ne')

lemma contDiff_raw {n : WithTop ℕ∞} : ContDiff ℝ n raw := by
  rw [contDiff_pi]
  intro i
  fin_cases i <;> simp [raw] <;> fun_prop

lemma contDiff_normalized {n : WithTop ℕ∞} : ContDiff ℝ n normalized :=
  (contDiff_radius.inv (fun p => radius_ne_zero p)).smul contDiff_raw

/-- The normalized map is genuinely real analytic on the whole universal
cover, not merely differentiable at sampled points. -/
lemma analyticOnNhd_normalized : AnalyticOnNhd ℝ normalized Set.univ :=
  (contDiff_normalized (n := ω)).analyticOnNhd

lemma differentiable_normalized : Differentiable ℝ normalized :=
  (contDiff_normalized (n := 1)).differentiable (by norm_num)

#print axioms ChernLattice.Global.radiusSq_eq
#print axioms ChernLattice.Global.normalized_sq_sum
#print axioms ChernLattice.Global.hasFDerivAt_raw_zero
#print axioms ChernLattice.Global.hasFDerivAt_normalized_zero
#print axioms ChernLattice.Global.fderiv_normalized_zero
#print axioms ChernLattice.Global.finrank_range_fderiv_normalized_zero
#print axioms ChernLattice.Global.eq_northTangent_of_third_eq_zero
#print axioms ChernLattice.Global.northTangent_injective
#print axioms ChernLattice.Global.northCoordinates_northTangent
#print axioms ChernLattice.Global.contDiff_normalized
#print axioms ChernLattice.Global.analyticOnNhd_normalized

end
end ChernLattice.Global
