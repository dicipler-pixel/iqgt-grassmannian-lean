import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Complex.Norm
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Topology.Instances.Matrix
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-! # The elementary trigonometric model on the actual quotient torus

`Real.Angle` is `ℝ / AddSubgroup.zmultiples (2 * π)`, and its sine and
cosine are the lifts of the unary periodic real functions. Thus the objects
below are defined on `(ℝ / 2πℤ) × (ℝ / 2πℤ)`, not on a fundamental grid.
No degree or Chern-number statement is made in this file.
-/

namespace ChernLattice.GlobalPeriodic

open scoped Matrix

noncomputable section

abbrev R3 := Fin 3 → ℝ
abbrev M2 := Matrix (Fin 2) (Fin 2) ℂ
abbrev Torus := Real.Angle × Real.Angle

/-- Three real coordinates, with the usual zero-based `Fin 3` indexing. -/
def vec (a b c : ℝ) : R3 := ![a, b, c]

/-- The trigonometric QWZ vector on the quotient Brillouin torus. -/
def d (p : Torus) : R3 :=
  vec p.1.sin p.2.sin (-1 + p.1.cos + p.2.cos)

/-- Squared Euclidean norm, expanded in coordinates. -/
def normSq (v : R3) : ℝ := v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2

/-- The squared and unsquared normalization radius. -/
def radiusSq (p : Torus) : ℝ := normSq (d p)
def radius (p : Torus) : ℝ := Real.sqrt (radiusSq p)

/-- The global normalized sphere-valued map. -/
def normalized (p : Torus) : R3 := fun i => d p i / radius p

/-- Pauli contraction `v₀σx + v₁σy + v₂σz`. -/
def pauli (v : R3) : M2 :=
  !![(v 2 : ℂ), (v 0 : ℂ) - Complex.I * (v 1 : ℂ);
      (v 0 : ℂ) + Complex.I * (v 1 : ℂ), -(v 2 : ℂ)]

/-- The physical Hamiltonian; its selected cross-gap is `2 * radius`, not `2`. -/
def H (p : Torus) : M2 := pauli (d p)

/-- The unit-gap normalized companion. -/
def normalizedH (p : Torus) : M2 := pauli (normalized p)

/-- The two global spectral-projector formulas, with `s = ±1` for idempotence. -/
def P (s : ℝ) (p : Torus) : M2 :=
  (2 : ℂ)⁻¹ • (1 + (s : ℂ) • normalizedH p)

/-- North and south poles of the target sphere. -/
def north : R3 := vec 0 0 1
def south : R3 := vec 0 0 (-1)

/-- The representative formulas on the universal cover `ℝ²`. -/
def planeD (x y : ℝ) : R3 := d ((x : Real.Angle), (y : Real.Angle))
def planeRadius (x y : ℝ) : ℝ := radius ((x : Real.Angle), (y : Real.Angle))
def planeNormalized (x y : ℝ) : R3 := normalized ((x : Real.Angle), (y : Real.Angle))
def planeH (x y : ℝ) : M2 := H ((x : Real.Angle), (y : Real.Angle))
def planeP (s : ℝ) (x y : ℝ) : M2 := P s ((x : Real.Angle), (y : Real.Angle))

lemma angle_cos_le_one (θ : Real.Angle) : θ.cos ≤ 1 := by
  induction θ using Real.Angle.induction_on
  simpa only [Real.Angle.cos_coe] using Real.cos_le_one _

lemma angle_neg_one_le_cos (θ : Real.Angle) : -1 ≤ θ.cos := by
  induction θ using Real.Angle.induction_on
  simpa only [Real.Angle.cos_coe] using Real.neg_one_le_cos _

lemma angle_sin_sq_add_cos_sq (θ : Real.Angle) : θ.sin ^ 2 + θ.cos ^ 2 = 1 := by
  nlinarith [Real.Angle.cos_sq_add_sin_sq θ]

/-- The quotient trigonometric functions are definitionally the unary periodic lifts. -/
lemma angle_sin_eq_periodic_lift (θ : Real.Angle) :
    θ.sin = Real.sin_periodic.lift θ := rfl

lemma angle_cos_eq_periodic_lift (θ : Real.Angle) :
    θ.cos = Real.cos_periodic.lift θ := rfl

/-- The exact global denominator identity `r² = 1 + 2uv`. -/
lemma radiusSq_eq (p : Torus) :
    radiusSq p = 1 + 2 * (1 - p.1.cos) * (1 - p.2.cos) := by
  have hx := angle_sin_sq_add_cos_sq p.1
  have hy := angle_sin_sq_add_cos_sq p.2
  simp only [radiusSq, normSq, d, vec, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
  nlinarith

lemma one_le_radiusSq (p : Torus) : 1 ≤ radiusSq p := by
  rw [radiusSq_eq]
  have hx : 0 ≤ 1 - p.1.cos := sub_nonneg.mpr (angle_cos_le_one p.1)
  have hy : 0 ≤ 1 - p.2.cos := sub_nonneg.mpr (angle_cos_le_one p.2)
  nlinarith [mul_nonneg hx hy]

lemma radiusSq_le_nine (p : Torus) : radiusSq p ≤ 9 := by
  rw [radiusSq_eq]
  have hx0 : 0 ≤ 1 - p.1.cos := sub_nonneg.mpr (angle_cos_le_one p.1)
  have hy0 : 0 ≤ 1 - p.2.cos := sub_nonneg.mpr (angle_cos_le_one p.2)
  have hx2 : 1 - p.1.cos ≤ 2 := by
    have := angle_neg_one_le_cos p.1
    linarith
  have hy2 : 1 - p.2.cos ≤ 2 := by
    have := angle_neg_one_le_cos p.2
    linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hx2) hy0,
    mul_nonneg (show (0 : ℝ) ≤ 2 by norm_num) (sub_nonneg.mpr hy2)]

lemma radius_pos (p : Torus) : 0 < radius p :=
  Real.sqrt_pos.mpr (lt_of_lt_of_le zero_lt_one (one_le_radiusSq p))

lemma radius_ne_zero (p : Torus) : radius p ≠ 0 := (radius_pos p).ne'

lemma radius_sq (p : Torus) : radius p ^ 2 = radiusSq p :=
  Real.sq_sqrt (le_trans zero_le_one (one_le_radiusSq p))

lemma one_le_radius (p : Torus) : 1 ≤ radius p := by
  have hr := (radius_pos p).le
  have hsq := radius_sq p
  have h := one_le_radiusSq p
  nlinarith [sq_nonneg (radius p - 1)]

lemma radius_le_three (p : Torus) : radius p ≤ 3 := by
  have hr := (radius_pos p).le
  have hsq := radius_sq p
  have h := radiusSq_le_nine p
  nlinarith

/-- Exact normalization at every quotient point. -/
lemma normalized_normSq (p : Torus) : normSq (normalized p) = 1 := by
  have hr := radius_ne_zero p
  have hsq := radius_sq p
  simp only [normSq, normalized, div_pow]
  field_simp [hr]
  simpa only [radiusSq, normSq] using hsq.symm

lemma normalized_ne_zero (p : Torus) : normalized p ≠ 0 := by
  intro h
  have hn := normalized_normSq p
  rw [h] at hn
  norm_num [normSq] at hn

/-- Definitional source fidelity of the universal-cover vector formula. -/
lemma planeD_eq (x y : ℝ) :
    planeD x y = vec (Real.sin x) (Real.sin y) (-1 + Real.cos x + Real.cos y) := rfl

@[simp] lemma planeD_zero (x y : ℝ) : planeD x y 0 = Real.sin x := rfl
@[simp] lemma planeD_one (x y : ℝ) : planeD x y 1 = Real.sin y := rfl
@[simp] lemma planeD_two (x y : ℝ) :
    planeD x y 2 = -1 + Real.cos x + Real.cos y := rfl

lemma planeNormalized_eq (x y : ℝ) :
    planeNormalized x y = fun i => planeD x y i / planeRadius x y := rfl

/-- The physical spectral gap is bounded by the exact uniform constants `2` and `6`. -/
lemma two_le_gap (p : Torus) : 2 ≤ 2 * radius p := by
  nlinarith [one_le_radius p]

lemma gap_le_six (p : Torus) : 2 * radius p ≤ 6 := by
  nlinarith [radius_le_three p]

lemma radius_origin : radius ((0, 0) : Torus) = 1 := by
  norm_num [radius, radiusSq, normSq, d, vec]

lemma gap_origin : 2 * radius ((0, 0) : Torus) = 2 := by
  rw [radius_origin]
  norm_num

lemma radius_pi_pi :
    radius (((Real.pi : ℝ) : Real.Angle), ((Real.pi : ℝ) : Real.Angle)) = 3 := by
  have hsq : radiusSq (((Real.pi : ℝ) : Real.Angle), ((Real.pi : ℝ) : Real.Angle)) = 9 := by
    norm_num [radiusSq, normSq, d, vec]
  rw [radius, hsq]
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

lemma gap_pi_pi :
    2 * radius (((Real.pi : ℝ) : Real.Angle), ((Real.pi : ℝ) : Real.Angle)) = 6 := by
  rw [radius_pi_pi]
  norm_num

/-- Universal-cover periodicity, proved from the quotient definition and unary periodicity. -/
lemma planeD_periodic_x (y : ℝ) : Function.Periodic (fun x => planeD x y) (2 * Real.pi) := by
  intro x
  unfold planeD
  dsimp only
  rw [show ((x + 2 * Real.pi : ℝ) : Real.Angle) = (x : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) x]

lemma planeD_periodic_y (x : ℝ) : Function.Periodic (fun y => planeD x y) (2 * Real.pi) := by
  intro y
  unfold planeD
  dsimp only
  rw [show ((y + 2 * Real.pi : ℝ) : Real.Angle) = (y : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) y]

lemma planeNormalized_periodic_x (y : ℝ) :
    Function.Periodic (fun x => planeNormalized x y) (2 * Real.pi) := by
  intro x
  unfold planeNormalized
  dsimp only
  rw [show ((x + 2 * Real.pi : ℝ) : Real.Angle) = (x : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) x]

lemma planeNormalized_periodic_y (x : ℝ) :
    Function.Periodic (fun y => planeNormalized x y) (2 * Real.pi) := by
  intro y
  unfold planeNormalized
  dsimp only
  rw [show ((y + 2 * Real.pi : ℝ) : Real.Angle) = (y : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) y]

lemma planeH_periodic_x (y : ℝ) : Function.Periodic (fun x => planeH x y) (2 * Real.pi) := by
  intro x
  unfold planeH
  dsimp only
  rw [show ((x + 2 * Real.pi : ℝ) : Real.Angle) = (x : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) x]

lemma planeH_periodic_y (x : ℝ) : Function.Periodic (fun y => planeH x y) (2 * Real.pi) := by
  intro y
  unfold planeH
  dsimp only
  rw [show ((y + 2 * Real.pi : ℝ) : Real.Angle) = (y : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) y]

lemma planeP_periodic_x (s : ℝ) (y : ℝ) :
    Function.Periodic (fun x => planeP s x y) (2 * Real.pi) := by
  intro x
  unfold planeP
  dsimp only
  rw [show ((x + 2 * Real.pi : ℝ) : Real.Angle) = (x : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) x]

lemma planeP_periodic_y (s : ℝ) (x : ℝ) :
    Function.Periodic (fun y => planeP s x y) (2 * Real.pi) := by
  intro y
  unfold planeP
  dsimp only
  rw [show ((y + 2 * Real.pi : ℝ) : Real.Angle) = (y : Real.Angle) from
    AddCircle.coe_add_period (2 * Real.pi) y]

/-- The exact physical matrix-square identity, including the non-unit gap scale. -/
lemma H_sq (p : Torus) : H p * H p = (radiusSq p : ℂ) • (1 : M2) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [H, pauli, normSq, radiusSq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> simp [Complex.I_sq]

/-- General Pauli square, separated from the physical radius abbreviation. -/
lemma pauli_sq (v : R3) : pauli v * pauli v = (normSq v : ℂ) • (1 : M2) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pauli, normSq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> simp [Complex.I_sq]

/-- The unit-gap companion squares to the identity everywhere. -/
lemma normalizedH_sq (p : Torus) : normalizedH p * normalizedH p = 1 := by
  rw [normalizedH, pauli_sq, normalized_normSq]
  norm_num

/-- The north pole has exactly one preimage on the actual quotient torus.
This is a fiber theorem only; no closed-degree theorem is inferred from it here. -/
lemma normalized_eq_north_iff (p : Torus) : normalized p = north ↔ p = (0, 0) := by
  constructor
  · intro h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h2 := congrFun h 2
    change p.1.sin / radius p = 0 at h0
    change p.2.sin / radius p = 0 at h1
    change (-1 + p.1.cos + p.2.cos) / radius p = 1 at h2
    have hsx : p.1.sin = 0 :=
      ((div_eq_zero_iff).mp h0).resolve_right (radius_ne_zero p)
    have hsy : p.2.sin = 0 :=
      ((div_eq_zero_iff).mp h1).resolve_right (radius_ne_zero p)
    have hx := Real.Angle.sin_eq_zero_iff.mp hsx
    have hy := Real.Angle.sin_eq_zero_iff.mp hsy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact Prod.ext hx hy
    all_goals
      exfalso
      rw [hx, hy] at h2
      norm_num at h2
      have hr := radius_pos p
      field_simp [hr.ne'] at h2
      linarith
  · rintro rfl
    ext i
    fin_cases i <;>
      norm_num [normalized, radius, radiusSq, normSq, d, north, vec]

lemma continuous_d : Continuous d := by
  apply continuous_pi
  intro i
  fin_cases i
  · exact Real.Angle.continuous_sin.comp continuous_fst
  · exact Real.Angle.continuous_sin.comp continuous_snd
  · exact (continuous_const.add (Real.Angle.continuous_cos.comp continuous_fst)).add
      (Real.Angle.continuous_cos.comp continuous_snd)

lemma continuous_radiusSq : Continuous radiusSq := by
  have hd := continuous_d
  exact ((((continuous_apply 0).comp hd).pow 2).add (((continuous_apply 1).comp hd).pow 2)).add (((continuous_apply 2).comp hd).pow 2)

lemma continuous_radius : Continuous radius :=
  Real.continuous_sqrt.comp continuous_radiusSq

lemma continuous_normalized : Continuous normalized := by
  apply continuous_pi
  intro i
  exact ((continuous_apply i).comp continuous_d).div continuous_radius (fun p => radius_ne_zero p)

lemma continuous_pauli {X : Type*} [TopologicalSpace X] {v : X → R3}
    (hv : Continuous v) : Continuous (fun x => pauli (v x)) := by
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  fin_cases i <;> fin_cases j
  · exact Complex.continuous_ofReal.comp ((continuous_apply 2).comp hv)
  · exact (Complex.continuous_ofReal.comp ((continuous_apply 0).comp hv)).sub
      (continuous_const.mul (Complex.continuous_ofReal.comp ((continuous_apply 1).comp hv)))
  · exact (Complex.continuous_ofReal.comp ((continuous_apply 0).comp hv)).add
      (continuous_const.mul (Complex.continuous_ofReal.comp ((continuous_apply 1).comp hv)))
  · exact (Complex.continuous_ofReal.comp ((continuous_apply 2).comp hv)).neg

lemma continuous_H : Continuous H := continuous_pauli continuous_d

lemma continuous_normalizedH : Continuous normalizedH :=
  continuous_pauli continuous_normalized

lemma continuous_P (s : ℝ) : Continuous (P s) := by
  have hN := continuous_normalizedH.const_smul (s : ℂ)
  have hsum : Continuous (fun p : Torus => (1 : M2) + (s : ℂ) • normalizedH p) :=
    continuous_const.add hN
  exact hsum.const_smul (2 : ℂ)⁻¹

/-- The target sphere as the exact unit-norm subtype, with no coordinate chart restriction. -/
abbrev UnitSphere := {v : R3 // normSq v = 1}

def northSphere : UnitSphere := ⟨north, by norm_num [normSq, north, vec]⟩

/-- The normalized map packaged as a genuine global torus-to-sphere map. -/
def sphereMap (p : Torus) : UnitSphere := ⟨normalized p, normalized_normSq p⟩

@[simp] lemma sphereMap_coe (p : Torus) : (sphereMap p : R3) = normalized p := rfl

lemma sphereMap_eq_north_iff (p : Torus) : sphereMap p = northSphere ↔ p = (0, 0) := by
  rw [← normalized_eq_north_iff p]
  exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩

lemma continuous_sphereMap : Continuous sphereMap :=
  continuous_normalized.subtype_mk _

lemma planeNormalized_eq_north_iff (x y : ℝ) :
    planeNormalized x y = north ↔ ((x : Real.Angle), (y : Real.Angle)) = (0, 0) := by
  exact normalized_eq_north_iff ((x : Real.Angle), (y : Real.Angle))

/-- Algebraic projector idempotence from `N² = 1` and `a² = 1`. -/
lemma spectralProjector_idem {N : M2} (hN : N * N = 1) {a : ℂ} (ha : a * a = 1) :
    ((2 : ℂ)⁻¹ • (1 + a • N)) * ((2 : ℂ)⁻¹ • (1 + a • N)) =
      (2 : ℂ)⁻¹ • (1 + a • N) := by
  have hprod : (1 + a • N) * (1 + a • N) = (2 : ℂ) • (1 + a • N) := by
    simp only [Matrix.add_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one,
      Matrix.smul_mul, Matrix.mul_smul]
    rw [hN]
    simp only [smul_add, smul_smul]
    rw [ha]
    module
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hprod, smul_smul]
  norm_num

/-- Algebraic left eigenrelation for the same spectral-projector formula. -/
lemma spectralProjector_mul {N : M2} (hN : N * N = 1) {a : ℂ} (ha : a * a = 1) :
    N * ((2 : ℂ)⁻¹ • (1 + a • N)) = a • ((2 : ℂ)⁻¹ • (1 + a • N)) := by
  have hleft : N * (1 + a • N) = a • (1 + a • N) := by
    simp only [Matrix.mul_add, Matrix.mul_one, Matrix.mul_smul, hN,
      smul_add, smul_smul, ha, one_smul]
    abel
  rw [Matrix.mul_smul, hleft, smul_smul, smul_smul]
  congr 1
  ring

lemma P_idem {s : ℝ} (hs : s * s = 1) (p : Torus) : P s p * P s p = P s p := by
  apply spectralProjector_idem (normalizedH_sq p)
  exact_mod_cast hs

lemma P_plus_idem (p : Torus) : P 1 p * P 1 p = P 1 p := by
  apply P_idem
  norm_num

lemma P_minus_idem (p : Torus) : P (-1) p * P (-1) p = P (-1) p := by
  apply P_idem
  norm_num

lemma P_add_neg (s : ℝ) (p : Torus) : P s p + P (-s) p = 1 := by
  simp only [P, Complex.ofReal_neg, neg_smul]
  module

lemma P_neg_eq_compl (s : ℝ) (p : Torus) : P (-s) p = 1 - P s p := by
  have h := P_add_neg s p
  exact eq_sub_of_add_eq' h

lemma P_mul_neg {s : ℝ} (hs : s * s = 1) (p : Torus) : P s p * P (-s) p = 0 := by
  rw [P_neg_eq_compl, Matrix.mul_sub, Matrix.mul_one, P_idem hs, sub_self]

lemma P_neg_mul {s : ℝ} (hs : s * s = 1) (p : Torus) : P (-s) p * P s p = 0 := by
  rw [P_neg_eq_compl, Matrix.sub_mul, Matrix.one_mul, P_idem hs, sub_self]

lemma normalizedH_mul_P {s : ℝ} (hs : s * s = 1) (p : Torus) :
    normalizedH p * P s p = (s : ℂ) • P s p := by
  apply spectralProjector_mul (normalizedH_sq p)
  exact_mod_cast hs

lemma normalizedH_mul_compl {s : ℝ} (hs : s * s = 1) (p : Torus) :
    normalizedH p * (1 - P s p) = -(s : ℂ) • (1 - P s p) := by
  have hns : (-s) * (-s) = 1 := by nlinarith [hs]
  have h := normalizedH_mul_P hns p
  rw [P_neg_eq_compl] at h
  simpa only [Complex.ofReal_neg, neg_smul] using h

/-- The unnormalized physical Hamiltonian is `r` times its normalized companion. -/
lemma H_eq_radius_smul_normalizedH (p : Torus) :
    H p = (radius p : ℂ) • normalizedH p := by
  have hr : (radius p : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (radius_ne_zero p)
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [H, normalizedH, pauli, normalized, Complex.ofReal_div] <;>
    field_simp [hr]

/-- Exact eigenvalue `s*r` on the selected range, for either sign `s`. -/
lemma H_mul_P {s : ℝ} (hs : s * s = 1) (p : Torus) :
    H p * P s p = ((s * radius p : ℝ) : ℂ) • P s p := by
  rw [H_eq_radius_smul_normalizedH, Matrix.smul_mul, normalizedH_mul_P hs,
    smul_smul]
  norm_cast
  rw [mul_comm]

/-- Exact eigenvalue `-s*r` on the complementary range. -/
lemma H_mul_compl {s : ℝ} (hs : s * s = 1) (p : Torus) :
    H p * (1 - P s p) = ((-(s * radius p) : ℝ) : ℂ) • (1 - P s p) := by
  rw [H_eq_radius_smul_normalizedH, Matrix.smul_mul, normalizedH_mul_compl hs,
    smul_smul]
  push_cast
  congr 1
  ring

lemma pauli_star (v : R3) : star (pauli v) = pauli v := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pauli, Complex.ext_iff]

lemma normalizedH_star (p : Torus) : star (normalizedH p) = normalizedH p :=
  pauli_star (normalized p)

lemma P_star (s : ℝ) (p : Torus) : star (P s p) = P s p := by
  rw [P]
  simp only [star_smul, star_add, star_one, Complex.star_def, Complex.conj_ofReal,
    Complex.conj_inv, Complex.conj_ofNat, normalizedH_star]

lemma trace_pauli (v : R3) : Matrix.trace (pauli v) = 0 := by
  simp [pauli, Matrix.trace_fin_two_of]

lemma trace_normalizedH (p : Torus) : Matrix.trace (normalizedH p) = 0 :=
  trace_pauli (normalized p)

lemma trace_P (s : ℝ) (p : Torus) : Matrix.trace (P s p) = 1 := by
  rw [P, Matrix.trace_smul, Matrix.trace_add, Matrix.trace_smul,
    trace_normalizedH, Matrix.trace_one]
  norm_num

-- Axiom audit: every public lemma in this file.
#print axioms ChernLattice.GlobalPeriodic.angle_cos_le_one
#print axioms ChernLattice.GlobalPeriodic.angle_neg_one_le_cos
#print axioms ChernLattice.GlobalPeriodic.angle_sin_sq_add_cos_sq
#print axioms ChernLattice.GlobalPeriodic.angle_sin_eq_periodic_lift
#print axioms ChernLattice.GlobalPeriodic.angle_cos_eq_periodic_lift
#print axioms ChernLattice.GlobalPeriodic.radiusSq_eq
#print axioms ChernLattice.GlobalPeriodic.one_le_radiusSq
#print axioms ChernLattice.GlobalPeriodic.radiusSq_le_nine
#print axioms ChernLattice.GlobalPeriodic.radius_pos
#print axioms ChernLattice.GlobalPeriodic.radius_ne_zero
#print axioms ChernLattice.GlobalPeriodic.radius_sq
#print axioms ChernLattice.GlobalPeriodic.one_le_radius
#print axioms ChernLattice.GlobalPeriodic.radius_le_three
#print axioms ChernLattice.GlobalPeriodic.normalized_normSq
#print axioms ChernLattice.GlobalPeriodic.normalized_ne_zero
#print axioms ChernLattice.GlobalPeriodic.planeD_eq
#print axioms ChernLattice.GlobalPeriodic.planeD_zero
#print axioms ChernLattice.GlobalPeriodic.planeD_one
#print axioms ChernLattice.GlobalPeriodic.planeD_two
#print axioms ChernLattice.GlobalPeriodic.planeNormalized_eq
#print axioms ChernLattice.GlobalPeriodic.two_le_gap
#print axioms ChernLattice.GlobalPeriodic.gap_le_six
#print axioms ChernLattice.GlobalPeriodic.radius_origin
#print axioms ChernLattice.GlobalPeriodic.gap_origin
#print axioms ChernLattice.GlobalPeriodic.radius_pi_pi
#print axioms ChernLattice.GlobalPeriodic.gap_pi_pi
#print axioms ChernLattice.GlobalPeriodic.planeD_periodic_x
#print axioms ChernLattice.GlobalPeriodic.planeD_periodic_y
#print axioms ChernLattice.GlobalPeriodic.planeNormalized_periodic_x
#print axioms ChernLattice.GlobalPeriodic.planeNormalized_periodic_y
#print axioms ChernLattice.GlobalPeriodic.planeH_periodic_x
#print axioms ChernLattice.GlobalPeriodic.planeH_periodic_y
#print axioms ChernLattice.GlobalPeriodic.planeP_periodic_x
#print axioms ChernLattice.GlobalPeriodic.planeP_periodic_y
#print axioms ChernLattice.GlobalPeriodic.H_sq
#print axioms ChernLattice.GlobalPeriodic.pauli_sq
#print axioms ChernLattice.GlobalPeriodic.normalizedH_sq
#print axioms ChernLattice.GlobalPeriodic.normalized_eq_north_iff
#print axioms ChernLattice.GlobalPeriodic.continuous_d
#print axioms ChernLattice.GlobalPeriodic.continuous_radiusSq
#print axioms ChernLattice.GlobalPeriodic.continuous_radius
#print axioms ChernLattice.GlobalPeriodic.continuous_normalized
#print axioms ChernLattice.GlobalPeriodic.continuous_pauli
#print axioms ChernLattice.GlobalPeriodic.continuous_H
#print axioms ChernLattice.GlobalPeriodic.continuous_normalizedH
#print axioms ChernLattice.GlobalPeriodic.continuous_P
#print axioms ChernLattice.GlobalPeriodic.sphereMap_coe
#print axioms ChernLattice.GlobalPeriodic.sphereMap_eq_north_iff
#print axioms ChernLattice.GlobalPeriodic.continuous_sphereMap
#print axioms ChernLattice.GlobalPeriodic.planeNormalized_eq_north_iff
#print axioms ChernLattice.GlobalPeriodic.spectralProjector_idem
#print axioms ChernLattice.GlobalPeriodic.spectralProjector_mul
#print axioms ChernLattice.GlobalPeriodic.P_idem
#print axioms ChernLattice.GlobalPeriodic.P_plus_idem
#print axioms ChernLattice.GlobalPeriodic.P_minus_idem
#print axioms ChernLattice.GlobalPeriodic.P_add_neg
#print axioms ChernLattice.GlobalPeriodic.P_neg_eq_compl
#print axioms ChernLattice.GlobalPeriodic.P_mul_neg
#print axioms ChernLattice.GlobalPeriodic.P_neg_mul
#print axioms ChernLattice.GlobalPeriodic.normalizedH_mul_P
#print axioms ChernLattice.GlobalPeriodic.normalizedH_mul_compl
#print axioms ChernLattice.GlobalPeriodic.H_eq_radius_smul_normalizedH
#print axioms ChernLattice.GlobalPeriodic.H_mul_P
#print axioms ChernLattice.GlobalPeriodic.H_mul_compl
#print axioms ChernLattice.GlobalPeriodic.pauli_star
#print axioms ChernLattice.GlobalPeriodic.normalizedH_star
#print axioms ChernLattice.GlobalPeriodic.P_star
#print axioms ChernLattice.GlobalPeriodic.trace_pauli
#print axioms ChernLattice.GlobalPeriodic.trace_normalizedH
#print axioms ChernLattice.GlobalPeriodic.trace_P

end
end ChernLattice.GlobalPeriodic
