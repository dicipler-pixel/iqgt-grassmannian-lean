import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Analysis.Complex.Norm
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum

/-! Exact finite-matrix identities for the homogeneous stereographic model
used in the two-periodic Weierstrass candidate.  This file does not define
Weierstrass's elliptic function and proves no periodicity or degree theorem. -/
namespace ChernLattice

open Complex
open scoped Matrix

noncomputable section

abbrev M2 := Matrix (Fin 2) (Fin 2) ℂ
abbrev M21 := Matrix (Fin 2) (Fin 1) ℂ
abbrev M11 := Matrix (Fin 1) (Fin 1) ℂ

/-- The column `(b,a)` represents the affine point `w=a/b`. -/
def spinor (a b : ℂ) : M21 := !![b; a]

/-- Squared norm of the representing spinor. -/
def denom (a b : ℂ) : ℝ := Complex.normSq a + Complex.normSq b

/-- Unnormalized outer product of the representing spinor. -/
def rawProj (a b : ℂ) : M2 := spinor a b * (spinor a b)ᴴ

/-- The rank-one selected (`s=+1`) projector. -/
def proj (a b : ℂ) : M2 := (denom a b : ℂ)⁻¹ • rawProj a b

/-- The complementary (`s=-1`) projector. -/
def complProj (a b : ℂ) : M2 := 1 - proj a b

/-- The traceless two-band Hamiltonian, with selected bands `+1` and `-1`. -/
def hamiltonian (a b : ℂ) : M2 := proj a b - complProj a b

/-- The affine Bloch Hamiltonian in the problem statement.  Its off-diagonal
entries are `2 * conj w` and `2 * w`, hence this is exactly `n(w) · σ`. -/
def affineH (w : ℂ) : M2 :=
  ((1 + Complex.normSq w : ℝ) : ℂ)⁻¹ •
    !![((1 - Complex.normSq w : ℝ) : ℂ), (2 : ℂ) * star w;
      (2 : ℂ) * w, ((Complex.normSq w - 1 : ℝ) : ℂ)]

/-- The two affine spectral projectors `(I ± H)/2`. -/
def affineProj (w : ℂ) : M2 := (2 : ℂ)⁻¹ • (1 + affineH w)
def affineComplProj (w : ℂ) : M2 := (2 : ℂ)⁻¹ • (1 - affineH w)

lemma denom_pos {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) : 0 < denom a b := by
  rcases h with ha | hb
  · exact add_pos_of_pos_of_nonneg (Complex.normSq_pos.mpr ha)
      (Complex.normSq_nonneg b)
  · exact add_pos_of_nonneg_of_pos (Complex.normSq_nonneg a)
      (Complex.normSq_pos.mpr hb)

lemma denom_ne_zero {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) : denom a b ≠ 0 :=
  (denom_pos h).ne'

lemma denom_complex_ne_zero {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    (denom a b : ℂ) ≠ 0 :=
  Complex.ofReal_ne_zero.mpr (denom_ne_zero h)

lemma spinor_inner (a b : ℂ) :
    (spinor a b)ᴴ * spinor a b = (denom a b : ℂ) • (1 : M11) := by
  ext i j
  fin_cases i
  fin_cases j
  simp [spinor, denom, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.conjTranspose_apply, Complex.normSq_eq_conj_mul_self, add_comm]

lemma rawProj_entries (a b : ℂ) :
    rawProj a b = !![(Complex.normSq b : ℂ), b * star a;
      a * star b, (Complex.normSq a : ℂ)] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rawProj, spinor, Matrix.mul_apply,
      Matrix.conjTranspose_apply, Complex.normSq_eq_conj_mul_self, mul_comm]

lemma rawProj_mul_self (a b : ℂ) :
    rawProj a b * rawProj a b = (denom a b : ℂ) • rawProj a b := by
  calc
    rawProj a b * rawProj a b =
        spinor a b * ((spinor a b)ᴴ * spinor a b) * (spinor a b)ᴴ := by
      simp only [rawProj, Matrix.mul_assoc]
    _ = spinor a b * ((denom a b : ℂ) • (1 : M11)) * (spinor a b)ᴴ := by
      rw [spinor_inner]
    _ = (denom a b : ℂ) • rawProj a b := by
      simp [rawProj, Matrix.mul_smul, Matrix.smul_mul]

lemma proj_idem {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    proj a b * proj a b = proj a b := by
  have hD : (denom a b : ℂ) ≠ 0 := denom_complex_ne_zero h
  calc
    proj a b * proj a b =
        ((denom a b : ℂ)⁻¹ * (denom a b : ℂ)⁻¹) •
          (rawProj a b * rawProj a b) := by
      simp [proj, smul_smul]
    _ = ((denom a b : ℂ)⁻¹ * (denom a b : ℂ)⁻¹ * denom a b) •
          rawProj a b := by rw [rawProj_mul_self, smul_smul]
    _ = proj a b := by
      rw [proj]
      congr 1
      field_simp

lemma proj_add_compl (a b : ℂ) : proj a b + complProj a b = 1 := by
  simp [complProj]

lemma compl_add_proj (a b : ℂ) : complProj a b + proj a b = 1 := by
  rw [add_comm, proj_add_compl]

lemma compl_mul_proj {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    complProj a b * proj a b = 0 := by
  rw [complProj, Matrix.sub_mul, Matrix.one_mul, proj_idem h, sub_self]

lemma proj_mul_compl {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    proj a b * complProj a b = 0 := by
  rw [complProj, Matrix.mul_sub, Matrix.mul_one, proj_idem h, sub_self]

lemma compl_idem {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    complProj a b * complProj a b = complProj a b := by
  rw [complProj]
  calc
    (1 - proj a b) * (1 - proj a b) =
        1 - proj a b - proj a b + proj a b * proj a b := by noncomm_ring
    _ = 1 - proj a b := by rw [proj_idem h]; abel

lemma hamiltonian_mul_proj {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    hamiltonian a b * proj a b = proj a b := by
  rw [hamiltonian, Matrix.sub_mul, compl_mul_proj h, proj_idem h, sub_zero]

lemma hamiltonian_mul_compl {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    hamiltonian a b * complProj a b = -complProj a b := by
  rw [hamiltonian, Matrix.sub_mul, proj_mul_compl h, compl_idem h, zero_sub]

lemma hamiltonian_sq {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    hamiltonian a b * hamiltonian a b = 1 := by
  calc
    hamiltonian a b * hamiltonian a b =
        hamiltonian a b * proj a b - hamiltonian a b * complProj a b := by
      rw [hamiltonian, Matrix.mul_sub]
    _ = proj a b + complProj a b := by
      rw [hamiltonian_mul_proj h, hamiltonian_mul_compl h, sub_neg_eq_add]
    _ = 1 := proj_add_compl a b

lemma rawProj_star (a b : ℂ) : star (rawProj a b) = rawProj a b := by
  simp [rawProj, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_mul]

lemma proj_star (a b : ℂ) : star (proj a b) = proj a b := by
  have hraw : (rawProj a b)ᴴ = rawProj a b := by
    rw [← Matrix.star_eq_conjTranspose]
    exact rawProj_star a b
  simp [proj, Matrix.star_eq_conjTranspose, hraw]

lemma compl_star (a b : ℂ) : star (complProj a b) = complProj a b := by
  simp [complProj, proj_star]

lemma hamiltonian_star (a b : ℂ) : star (hamiltonian a b) = hamiltonian a b := by
  simp [hamiltonian, proj_star, compl_star]

lemma trace_proj {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    Matrix.trace (proj a b) = 1 := by
  have hD : (denom a b : ℂ) ≠ 0 := denom_complex_ne_zero h
  have hsum : (Complex.normSq b : ℂ) + (Complex.normSq a : ℂ) =
      (denom a b : ℂ) := by
    simp [denom, add_comm]
  simp only [proj, rawProj_entries, Matrix.trace_smul, Matrix.trace_fin_two_of,
    smul_eq_mul]
  rw [hsum, inv_mul_cancel₀ hD]

lemma trace_compl {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    Matrix.trace (complProj a b) = 1 := by
  rw [complProj, Matrix.trace_sub, Matrix.trace_one, trace_proj h]
  norm_num

lemma trace_hamiltonian {a b : ℂ} (h : a ≠ 0 ∨ b ≠ 0) :
    Matrix.trace (hamiltonian a b) = 0 := by
  rw [hamiltonian, Matrix.trace_sub, trace_proj h, trace_compl h, sub_self]

lemma denom_smul (c a b : ℂ) :
    denom (c * a) (c * b) = Complex.normSq c * denom a b := by
  simp [denom, Complex.normSq_mul, mul_add]

lemma spinor_smul (c a b : ℂ) :
    spinor (c * a) (c * b) = c • spinor a b := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [spinor]

lemma rawProj_smul (c a b : ℂ) :
    rawProj (c * a) (c * b) = (Complex.normSq c : ℂ) • rawProj a b := by
  simp [rawProj, spinor_smul, Matrix.conjTranspose_smul, Matrix.smul_mul,
    Matrix.mul_smul, smul_smul, Complex.normSq_eq_conj_mul_self]

lemma proj_smul {a b c : ℂ} (h : a ≠ 0 ∨ b ≠ 0) (hc : c ≠ 0) :
    proj (c * a) (c * b) = proj a b := by
  have hD : (denom a b : ℂ) ≠ 0 := denom_complex_ne_zero h
  have hcD : (Complex.normSq c : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (Complex.normSq_pos.mpr hc).ne'
  rw [proj, proj, denom_smul, rawProj_smul]
  simp only [Complex.ofReal_mul, smul_smul]
  congr 1
  field_simp

lemma proj_chart_transition {a b : ℂ} (hb : b ≠ 0) :
    proj a b = proj (a / b) 1 := by
  have hscale := proj_smul (a := a) (b := b) (c := b⁻¹) (Or.inr hb) (inv_ne_zero hb)
  rw [inv_mul_cancel₀ hb] at hscale
  simpa [div_eq_mul_inv, mul_comm] using hscale.symm

lemma proj_affine (w : ℂ) :
    proj w 1 = ((1 + Complex.normSq w : ℝ) : ℂ)⁻¹ •
      !![1, star w; w, (Complex.normSq w : ℂ)] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [proj, rawProj_entries, denom, add_comm]

lemma hamiltonian_affine (w : ℂ) : hamiltonian w 1 = affineH w := by
  have hpos : (0 : ℝ) < 1 + Complex.normSq w :=
    add_pos_of_pos_of_nonneg zero_lt_one (Complex.normSq_nonneg w)
  have hD : ((1 + Complex.normSq w : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr hpos.ne'
  have hD' : (1 + (Complex.normSq w : ℂ)) ≠ 0 := by
    simpa only [Complex.ofReal_add, Complex.ofReal_one] using hD
  simp only [hamiltonian, complProj, proj_affine, affineH]
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  all_goals field_simp [hD']
  all_goals ring

lemma affineProj_eq (w : ℂ) : affineProj w = proj w 1 := by
  rw [affineProj, ← hamiltonian_affine, hamiltonian]
  calc
    (2 : ℂ)⁻¹ • (1 + (proj w 1 - complProj w 1)) =
        (2 : ℂ)⁻¹ • ((proj w 1 + complProj w 1) +
          (proj w 1 - complProj w 1)) := by rw [proj_add_compl]
    _ = (2 : ℂ)⁻¹ • (proj w 1 + proj w 1) := by congr 1; abel
    _ = proj w 1 := by rw [← two_smul ℂ]; simp

lemma affineComplProj_eq (w : ℂ) : affineComplProj w = complProj w 1 := by
  rw [affineComplProj, ← hamiltonian_affine, hamiltonian]
  calc
    (2 : ℂ)⁻¹ • (1 - (proj w 1 - complProj w 1)) =
        (2 : ℂ)⁻¹ • ((proj w 1 + complProj w 1) -
          (proj w 1 - complProj w 1)) := by rw [proj_add_compl]
    _ = (2 : ℂ)⁻¹ • (complProj w 1 + complProj w 1) := by congr 1; abel
    _ = complProj w 1 := by rw [← two_smul ℂ]; simp

lemma proj_zero : proj 0 1 = !![1, 0; 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [proj, rawProj_entries, denom]

lemma proj_pole : proj 1 0 = !![0, 0; 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [proj, rawProj_entries, denom]

lemma hamiltonian_zero : hamiltonian 0 1 = !![1, 0; 0, -1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [hamiltonian, complProj, proj, rawProj_entries, denom]

lemma hamiltonian_pole : hamiltonian 1 0 = !![-1, 0; 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [hamiltonian, complProj, proj, rawProj_entries, denom]

#print axioms ChernLattice.proj_idem
#print axioms ChernLattice.compl_idem
#print axioms ChernLattice.hamiltonian_mul_proj
#print axioms ChernLattice.hamiltonian_mul_compl
#print axioms ChernLattice.hamiltonian_sq
#print axioms ChernLattice.proj_star
#print axioms ChernLattice.hamiltonian_star
#print axioms ChernLattice.trace_proj
#print axioms ChernLattice.trace_compl
#print axioms ChernLattice.proj_smul
#print axioms ChernLattice.proj_chart_transition
#print axioms ChernLattice.hamiltonian_affine
#print axioms ChernLattice.affineProj_eq
#print axioms ChernLattice.affineComplProj_eq
#print axioms ChernLattice.proj_pole
#print axioms ChernLattice.hamiltonian_pole

end
end ChernLattice
