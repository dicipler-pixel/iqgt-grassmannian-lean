import GlobalAlternative
import GlobalDifferential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.LinearCombination

/-! # Signed solid angle for the elementary QWZ normalization

This module deliberately uses `ChernLattice.Global.raw` and `normalized` from
D5, rather than shadowing them with another model.  It proves coordinate
path derivatives and exact oriented-area identities.  It makes no assertion
about a torus integral or topological degree.
-/
namespace ChernLattice.GlobalAlternative.QWZ

open Matrix ChernLattice.Global
open scoped Matrix

noncomputable section

/-- First raw coordinate derivative of the mass-minus-one model. -/
def rawU (p : ℝ × ℝ) : Fin 3 → ℝ :=
  ![Real.cos p.1, 0, -Real.sin p.1]

/-- Second raw coordinate derivative of the mass-minus-one model. -/
def rawV (p : ℝ × ℝ) : Fin 3 → ℝ :=
  ![0, Real.cos p.2, -Real.sin p.2]

lemma hasDerivAt_raw_u (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => raw (t, p.2)) (rawU p) p.1 := by
  rw [hasDerivAt_pi]
  intro i
  fin_cases i
  · exact Real.hasDerivAt_sin p.1
  · exact hasDerivAt_const p.1 (Real.sin p.2)
  · have h := ((hasDerivAt_const p.1 (-1 : ℝ)).add (Real.hasDerivAt_cos p.1)).add
      (hasDerivAt_const p.1 (Real.cos p.2))
    have h0 : HasDerivAt
        (fun t : ℝ => -1 + Real.cos t + Real.cos p.2) (-Real.sin p.1) p.1 := by
      apply HasDerivAt.congr_deriv (f' := 0 + -Real.sin p.1 + 0)
        (g' := -Real.sin p.1)
      · exact h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
      · ring
    exact h0

lemma hasDerivAt_raw_v (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => raw (p.1, t)) (rawV p) p.2 := by
  rw [hasDerivAt_pi]
  intro i
  fin_cases i
  · exact hasDerivAt_const p.2 (Real.sin p.1)
  · exact Real.hasDerivAt_sin p.2
  · have h := ((hasDerivAt_const p.2 (-1 : ℝ)).add
      (hasDerivAt_const p.2 (Real.cos p.1))).add (Real.hasDerivAt_cos p.2)
    have h0 : HasDerivAt
        (fun t : ℝ => -1 + Real.cos p.1 + Real.cos t) (-Real.sin p.2) p.2 := by
      apply HasDerivAt.congr_deriv (f' := 0 + 0 + -Real.sin p.2)
        (g' := -Real.sin p.2)
      · exact h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
      · ring
    exact h0

/-- Derivative of `d / r` when `r = |d|`: the radial component is projected
out of the raw tangent `a`. -/
def projectedTangent (r : ℝ) (d a : Fin 3 → ℝ) : Fin 3 → ℝ :=
  r⁻¹ • a - ((r ^ 3)⁻¹ * (d ⬝ᵥ a)) • d

lemma normalizedTripleProduct {r : ℝ} (hr : r ≠ 0) (d a b : Fin 3 → ℝ) :
    (r⁻¹ • d) ⬝ᵥ (projectedTangent r d a ⨯₃ projectedTangent r d b) =
      (r ^ 3)⁻¹ * (d ⬝ᵥ (a ⨯₃ b)) := by
  simp [projectedTangent, cross_apply, vec3_dotProduct, smul_eq_mul,
    Matrix.vecHead, Matrix.vecTail]
  field_simp [hr]
  ring

lemma raw_oriented_numerator (p : ℝ × ℝ) :
    raw p ⬝ᵥ (rawU p ⨯₃ rawV p) =
      Real.cos p.1 + Real.cos p.2 - Real.cos p.1 * Real.cos p.2 := by
  simp [raw, rawU, rawV, cross_apply, vec3_dotProduct]
  linear_combination Real.cos p.2 * Real.sin_sq_add_cos_sq p.1 +
    Real.cos p.1 * Real.sin_sq_add_cos_sq p.2

lemma normalized_oriented_area (p : ℝ × ℝ) :
    normalized p ⬝ᵥ
      (projectedTangent (radius p) (raw p) (rawU p) ⨯₃
       projectedTangent (radius p) (raw p) (rawV p)) =
      (Real.cos p.1 + Real.cos p.2 - Real.cos p.1 * Real.cos p.2) /
        (radius p) ^ 3 := by
  change (radius p)⁻¹ • raw p ⬝ᵥ _ = _
  rw [normalizedTripleProduct (radius_ne_zero p), raw_oriented_numerator]
  ring

/-- Square-radius derivative along the first coordinate. -/
lemma hasDerivAt_radiusSq_u (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => radiusSq (t, p.2))
      (2 * (raw p ⬝ᵥ rawU p)) p.1 := by
  have hx := Real.hasDerivAt_sin p.1
  have hy : HasDerivAt (fun _ : ℝ => Real.sin p.2) 0 p.1 := hasDerivAt_const _ _
  have hm0 := ((hasDerivAt_const p.1 (-1 : ℝ)).add (Real.hasDerivAt_cos p.1)).add
    (hasDerivAt_const p.1 (Real.cos p.2))
  have hm : HasDerivAt (fun t : ℝ => -1 + Real.cos t + Real.cos p.2)
      (-Real.sin p.1) p.1 := by
    apply HasDerivAt.congr_deriv (f' := 0 + -Real.sin p.1 + 0)
      (g' := -Real.sin p.1)
    · exact hm0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
    · ring
  have h := ((hx.fun_mul hx).add (hy.fun_mul hy)).add (hm.fun_mul hm)
  have h0 : HasDerivAt (fun t : ℝ =>
      Real.sin t * Real.sin t + Real.sin p.2 * Real.sin p.2 +
        (-1 + Real.cos t + Real.cos p.2) * (-1 + Real.cos t + Real.cos p.2))
      (2 * (raw p ⬝ᵥ rawU p)) p.1 := by
    convert h using 1
    simp [raw, rawU, vec3_dotProduct]
    ring
  exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by
    simp only [radiusSq, pow_two])

/-- Square-radius derivative along the second coordinate. -/
lemma hasDerivAt_radiusSq_v (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => radiusSq (p.1, t))
      (2 * (raw p ⬝ᵥ rawV p)) p.2 := by
  have hx : HasDerivAt (fun _ : ℝ => Real.sin p.1) 0 p.2 := hasDerivAt_const _ _
  have hy := Real.hasDerivAt_sin p.2
  have hm0 := ((hasDerivAt_const p.2 (-1 : ℝ)).add
    (hasDerivAt_const p.2 (Real.cos p.1))).add (Real.hasDerivAt_cos p.2)
  have hm : HasDerivAt (fun t : ℝ => -1 + Real.cos p.1 + Real.cos t)
      (-Real.sin p.2) p.2 := by
    apply HasDerivAt.congr_deriv (f' := 0 + 0 + -Real.sin p.2)
      (g' := -Real.sin p.2)
    · exact hm0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)
    · ring
  have h := ((hx.fun_mul hx).add (hy.fun_mul hy)).add (hm.fun_mul hm)
  have h0 : HasDerivAt (fun t : ℝ =>
      Real.sin p.1 * Real.sin p.1 + Real.sin t * Real.sin t +
        (-1 + Real.cos p.1 + Real.cos t) * (-1 + Real.cos p.1 + Real.cos t))
      (2 * (raw p ⬝ᵥ rawV p)) p.2 := by
    convert h using 1
    simp [raw, rawV, vec3_dotProduct]
    ring
  exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by
    simp only [radiusSq, pow_two])

/-- Radius derivative along the first coordinate. -/
lemma hasDerivAt_radius_u (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => radius (t, p.2))
      ((raw p ⬝ᵥ rawU p) / radius p) p.1 := by
  have h := (hasDerivAt_radiusSq_u p).sqrt (radiusSq_pos p).ne'
  unfold radius
  convert h using 1
  rw [show √(radiusSq (p.1, p.2)) = radius p by rfl]
  field_simp [radius_ne_zero] <;> ring

/-- Radius derivative along the second coordinate. -/
lemma hasDerivAt_radius_v (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => radius (p.1, t))
      ((raw p ⬝ᵥ rawV p) / radius p) p.2 := by
  have h := (hasDerivAt_radiusSq_v p).sqrt (radiusSq_pos p).ne'
  unfold radius
  convert h using 1
  rw [show √(radiusSq (p.1, p.2)) = radius p by rfl]
  field_simp [radius_ne_zero] <;> ring

lemma hasDerivAt_normalized_u (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => normalized (t, p.2))
      (projectedTangent (radius p) (raw p) (rawU p)) p.1 := by
  have hr := hasDerivAt_radius_u p
  have hri := hr.fun_inv (radius_ne_zero p)
  have h := hri.smul (hasDerivAt_raw_u p)
  have h0 : HasDerivAt
      ((fun t : ℝ => (radius (t, p.2))⁻¹) • (fun t : ℝ => raw (t, p.2)))
      (projectedTangent (radius p) (raw p) (rawU p)) p.1 := by
    apply HasDerivAt.congr_deriv
      (f' := (radius p)⁻¹ • rawU p +
        (-((raw p ⬝ᵥ rawU p) / radius p) / (radius p) ^ 2) • raw p)
    · exact h
    · ext i
      fin_cases i <;> simp [projectedTangent, smul_eq_mul] <;>
        field_simp [radius_ne_zero] <;> ring
  exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)

lemma hasDerivAt_normalized_v (p : ℝ × ℝ) :
    HasDerivAt (fun t : ℝ => normalized (p.1, t))
      (projectedTangent (radius p) (raw p) (rawV p)) p.2 := by
  have hr := hasDerivAt_radius_v p
  have hri := hr.fun_inv (radius_ne_zero p)
  have h := hri.smul (hasDerivAt_raw_v p)
  have h0 : HasDerivAt
      ((fun t : ℝ => (radius (p.1, t))⁻¹) • (fun t : ℝ => raw (p.1, t)))
      (projectedTangent (radius p) (raw p) (rawV p)) p.2 := by
    apply HasDerivAt.congr_deriv
      (f' := (radius p)⁻¹ • rawV p +
        (-((raw p ⬝ᵥ rawV p) / radius p) / (radius p) ^ 2) • raw p)
    · exact h
    · ext i
      fin_cases i <;> simp [projectedTangent, smul_eq_mul] <;>
        field_simp [radius_ne_zero] <;> ring
  exact h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun _ => rfl)

lemma normalized_oriented_area_deriv (p : ℝ × ℝ) :
    normalized p ⬝ᵥ
      ((deriv (fun t : ℝ => normalized (t, p.2)) p.1) ⨯₃
       (deriv (fun t : ℝ => normalized (p.1, t)) p.2)) =
      (Real.cos p.1 + Real.cos p.2 - Real.cos p.1 * Real.cos p.2) /
        (radius p) ^ 3 := by
  rw [(hasDerivAt_normalized_u p).deriv, (hasDerivAt_normalized_v p).deriv]
  exact normalized_oriented_area p

lemma normalized_oriented_area_eq_mass_factor (p : ℝ × ℝ) :
    normalized p ⬝ᵥ
      ((deriv (fun t : ℝ => normalized (t, p.2)) p.1) ⨯₃
       (deriv (fun t : ℝ => normalized (p.1, t)) p.2)) =
      (1 - (1 - Real.cos p.1) * (1 - Real.cos p.2)) / (radius p) ^ 3 := by
  rw [normalized_oriented_area_deriv]
  ring

/-- Actual oriented area density of the normalized QWZ coordinate map. -/
def orientedArea (p : ℝ × ℝ) : ℝ :=
  normalized p ⬝ᵥ
    ((deriv (fun t : ℝ => normalized (t, p.2)) p.1) ⨯₃
     (deriv (fun t : ℝ => normalized (p.1, t)) p.2))

lemma orientedArea_eq_mass_factor (p : ℝ × ℝ) :
    orientedArea p =
      (1 - (1 - Real.cos p.1) * (1 - Real.cos p.2)) / (radius p) ^ 3 := by
  unfold orientedArea
  rw [normalized_oriented_area_deriv]
  ring

lemma orientedArea_zero : orientedArea (0, 0) = 1 := by
  rw [orientedArea_eq_mass_factor]
  norm_num [radius, radiusSq]

lemma orientedArea_pi_pi : orientedArea (Real.pi, Real.pi) = -1 / 9 := by
  rw [orientedArea_eq_mass_factor]
  norm_num [radius, radiusSq]
  have h9 : √(9 : ℝ) = 3 :=
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 3)).mpr (by norm_num)
  rw [h9]
  norm_num

lemma orientedArea_sign_change :
    0 < orientedArea (0, 0) ∧ orientedArea (Real.pi, Real.pi) < 0 := by
  rw [orientedArea_zero, orientedArea_pi_pi]
  norm_num

#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_raw_u
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_raw_v
#print axioms ChernLattice.GlobalAlternative.QWZ.normalizedTripleProduct
#print axioms ChernLattice.GlobalAlternative.QWZ.raw_oriented_numerator
#print axioms ChernLattice.GlobalAlternative.QWZ.normalized_oriented_area
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_radiusSq_u
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_radiusSq_v
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_radius_u
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_radius_v
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_normalized_u
#print axioms ChernLattice.GlobalAlternative.QWZ.hasDerivAt_normalized_v
#print axioms ChernLattice.GlobalAlternative.QWZ.normalized_oriented_area_deriv
#print axioms ChernLattice.GlobalAlternative.QWZ.normalized_oriented_area_eq_mass_factor
#print axioms ChernLattice.GlobalAlternative.QWZ.orientedArea_eq_mass_factor
#print axioms ChernLattice.GlobalAlternative.QWZ.orientedArea_zero
#print axioms ChernLattice.GlobalAlternative.QWZ.orientedArea_pi_pi
#print axioms ChernLattice.GlobalAlternative.QWZ.orientedArea_sign_change

end
end ChernLattice.GlobalAlternative.QWZ
