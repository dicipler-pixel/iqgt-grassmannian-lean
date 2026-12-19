import GlobalDifferential
import ChernProjector
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp

/-! # Elementary normalized matrices and the accepted affine chart

This file concerns the elementary trigonometric model only.  The equality with
`ChernLattice.affineProj` and `ChernLattice.proj` is at the common north value
`w = 0`; it does not assert that the trigonometric map is Weierstrass `wp`. -/

namespace ChernLattice.Global

open scoped Matrix Matrix.Norms.Elementwise ContDiff

noncomputable section

/-- The Pauli-vector matrix `v₀ σx + v₁ σy + v₂ σz`. -/
def vectorH (v : Fin 3 → ℝ) : ChernLattice.M2 :=
  !![(v 2 : ℂ), (v 0 : ℂ) - Complex.I * (v 1 : ℂ);
    (v 0 : ℂ) + Complex.I * (v 1 : ℂ), -(v 2 : ℂ)]

/-- The sign-`s` spectral projector associated to the normalized companion. -/
def bandProjector (s : ℝ) (p : ℝ × ℝ) : ChernLattice.M2 :=
  (2 : ℂ)⁻¹ • (1 + (s : ℂ) • vectorH (normalized p))

lemma vectorH_north : vectorH (normalized (0, 0)) = ChernLattice.affineH 0 := by
  rw [normalized_zero]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [vectorH, ChernLattice.affineH]

lemma bandProjector_north_eq_affine :
    bandProjector 1 (0, 0) = ChernLattice.affineProj 0 := by
  rw [bandProjector, ChernLattice.affineProj, vectorH_north]
  norm_num

lemma bandProjector_north_eq_homogeneous :
    bandProjector 1 (0, 0) = ChernLattice.proj 0 1 := by
  rw [bandProjector_north_eq_affine]
  exact ChernLattice.affineProj_eq 0

lemma bandProjector_north_value :
    bandProjector 1 (0, 0) = !![1, 0; 0, 0] := by
  rw [bandProjector_north_eq_affine, ChernLattice.affineProj_eq]
  exact ChernLattice.proj_zero

lemma complementaryProjector_north_eq_affine :
    bandProjector (-1) (0, 0) = ChernLattice.affineComplProj 0 := by
  rw [bandProjector, ChernLattice.affineComplProj, vectorH_north]
  norm_num [neg_smul, sub_eq_add_neg]

lemma complementaryProjector_north_eq_homogeneous :
    bandProjector (-1) (0, 0) = ChernLattice.complProj 0 1 := by
  rw [complementaryProjector_north_eq_affine]
  exact ChernLattice.affineComplProj_eq 0

lemma vectorH_sq_of_sq_sum {v : Fin 3 → ℝ}
    (hv : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = 1) : vectorH v * vectorH v = 1 := by
  have hvC : (v 0 : ℂ) ^ 2 + (v 1 : ℂ) ^ 2 + (v 2 : ℂ) ^ 2 = 1 := by
    exact_mod_cast hv
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [vectorH, Matrix.mul_apply, Fin.sum_univ_two] <;>
    ring_nf at hvC ⊢ <;>
    simp only [Complex.I_sq] at * <;>
    linear_combination hvC

lemma normalizedH_sq (p : ℝ × ℝ) :
    vectorH (normalized p) * vectorH (normalized p) = 1 :=
  vectorH_sq_of_sq_sum (normalized_sq_sum p)

lemma bandProjector_idempotent {s : ℝ} (hs : s ^ 2 = 1) (p : ℝ × ℝ) :
    bandProjector s p * bandProjector s p = bandProjector s p := by
  let H : ChernLattice.M2 := vectorH (normalized p)
  let t : ℂ := (s : ℂ)
  have hsC : t * t = 1 := by
    dsimp [t]
    rw [← pow_two]
    exact_mod_cast hs
  have hH : H * H = 1 := normalizedH_sq p
  have htH : (t • H) * (t • H) = 1 := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hsC, one_smul, hH]
  let A : ChernLattice.M2 := 1 + t • H
  have hA0 : (1 + t • H) * (1 + t • H) = 1 + t • H + t • H + 1 := by
    simp only [Matrix.add_mul, Matrix.mul_add, one_mul, mul_one, htH]
    abel
  have hA : A * A = (2 : ℂ) • A := by
    dsimp [A]
    rw [hA0]
    simp only [two_smul, smul_add]
    abel
  change ((2 : ℂ)⁻¹ • A) * ((2 : ℂ)⁻¹ • A) = (2 : ℂ)⁻¹ • A
  calc
    ((2 : ℂ)⁻¹ • A) * ((2 : ℂ)⁻¹ • A) =
        ((2 : ℂ)⁻¹ * (2 : ℂ)⁻¹) • (A * A) := by
      simp only [Matrix.mul_smul, Matrix.smul_mul, smul_smul]
    _ = ((2 : ℂ)⁻¹ * (2 : ℂ)⁻¹) • ((2 : ℂ) • A) := by rw [hA]
    _ = (2 : ℂ)⁻¹ • A := by
      rw [smul_smul]
      congr 1
      field_simp

lemma bandProjector_plus_idempotent (p : ℝ × ℝ) :
    bandProjector 1 p * bandProjector 1 p = bandProjector 1 p :=
  bandProjector_idempotent (by norm_num) p

lemma bandProjector_minus_idempotent (p : ℝ × ℝ) :
    bandProjector (-1) p * bandProjector (-1) p = bandProjector (-1) p :=
  bandProjector_idempotent (by norm_num) p

lemma contDiff_vectorH_normalized {n : WithTop ℕ∞} :
    ContDiff ℝ n (fun p => vectorH (normalized p)) := by
  have hc (k : Fin 3) : ContDiff ℝ n (fun p => ((normalized p k : ℝ) : ℂ)) :=
    Complex.ofRealCLM.contDiff.comp (contDiff_pi.mp contDiff_normalized k)
  apply contDiff_pi.mpr
  intro i
  apply contDiff_pi.mpr
  intro j
  fin_cases i <;> fin_cases j
  · simpa [vectorH] using hc 2
  · simpa [vectorH] using (hc 0).sub (contDiff_const.mul (hc 1))
  · simpa [vectorH] using (hc 0).add (contDiff_const.mul (hc 1))
  · simpa [vectorH] using (hc 2).neg

lemma contDiff_bandProjector {n : WithTop ℕ∞} (s : ℝ) :
    ContDiff ℝ n (bandProjector s) := by
  exact (contDiff_const.add (contDiff_vectorH_normalized.const_smul (s : ℂ))).const_smul
    (2 : ℂ)⁻¹

/-- Both elementary-band matrix formulas are real analytic on all of `ℝ²`. -/
lemma analyticOnNhd_bandProjector (s : ℝ) :
    AnalyticOnNhd ℝ (bandProjector s) Set.univ :=
  (contDiff_bandProjector (n := ω) s).analyticOnNhd

#print axioms ChernLattice.Global.vectorH_north
#print axioms ChernLattice.Global.bandProjector_north_eq_affine
#print axioms ChernLattice.Global.bandProjector_north_eq_homogeneous
#print axioms ChernLattice.Global.bandProjector_north_value
#print axioms ChernLattice.Global.complementaryProjector_north_eq_affine
#print axioms ChernLattice.Global.complementaryProjector_north_eq_homogeneous
#print axioms ChernLattice.Global.vectorH_sq_of_sq_sum
#print axioms ChernLattice.Global.normalizedH_sq
#print axioms ChernLattice.Global.bandProjector_idempotent
#print axioms ChernLattice.Global.bandProjector_plus_idempotent
#print axioms ChernLattice.Global.bandProjector_minus_idempotent
#print axioms ChernLattice.Global.contDiff_vectorH_normalized
#print axioms ChernLattice.Global.contDiff_bandProjector
#print axioms ChernLattice.Global.analyticOnNhd_bandProjector

end
end ChernLattice.Global
