import GlobalDegree
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-! # Explicit regularity of the normalized QWZ map

The derivative calculations are on `ℝ²`.  The determinant is a genuine
three-vector determinant; the proof also differentiates the unit-norm
identity, so tangency is not assumed. -/

namespace ChernLattice.GlobalDegree

open Set Filter Topology Function
open scoped Matrix ContDiff

noncomputable section

open ChernLattice.GlobalPeriodic

local notation "Base" => ℝ × ℝ

/-- The determinant of three vectors in Cartesian coordinates. -/
def triple (u v w : R3) : ℝ :=
  u 0 * (v 1 * w 2 - v 2 * w 1) -
    u 1 * (v 0 * w 2 - v 2 * w 0) +
    u 2 * (v 0 * w 1 - v 1 * w 0)

/-- The Cartesian dot product, used only for the tangency calculation. -/
def dot (u v : R3) : ℝ := u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- Raw partial velocities of the unnormalized QWZ vector. -/
def rawDX (p : Base) : R3 := vec (Real.cos p.1) 0 (-Real.sin p.1)
def rawDY (p : Base) : R3 := vec 0 (Real.cos p.2) (-Real.sin p.2)

/-- The full real Fréchet derivative of the raw vector. -/
def rawTangent (p : Base) : Base →L[ℝ] R3 :=
  ContinuousLinearMap.pi
    ![Real.cos p.1 • ContinuousLinearMap.fst ℝ ℝ ℝ,
      Real.cos p.2 • ContinuousLinearMap.snd ℝ ℝ ℝ,
      (-Real.sin p.1) • ContinuousLinearMap.fst ℝ ℝ ℝ +
        (-Real.sin p.2) • ContinuousLinearMap.snd ℝ ℝ ℝ]

lemma rawTangent_x (p : Base) : rawTangent p (1, 0) = rawDX p := by
  ext i
  fin_cases i <;> simp [rawTangent, rawDX, vec]

lemma rawTangent_y (p : Base) : rawTangent p (0, 1) = rawDY p := by
  ext i
  fin_cases i <;> simp [rawTangent, rawDY, vec]

lemma hasFDerivAt_raw (p : Base) :
    HasFDerivAt ChernLattice.Global.raw (rawTangent p) p := by
  rw [show ChernLattice.Global.raw = fun p i =>
    (![Real.sin p.1, Real.sin p.2, -1 + Real.cos p.1 + Real.cos p.2] : R3) i by rfl]
  apply hasFDerivAt_pi.mpr
  intro i
  fin_cases i
  · simpa [rawTangent] using
      (hasFDerivAt_fst (𝕜 := ℝ) (p := p)).sin
  · simpa [rawTangent] using
      (hasFDerivAt_snd (𝕜 := ℝ) (p := p)).sin
  · have hx := (hasFDerivAt_fst (𝕜 := ℝ) (p := p)).cos
    have hy := (hasFDerivAt_snd (𝕜 := ℝ) (p := p)).cos
    have h := ((hasFDerivAt_const (x := p) (c := (-1 : ℝ))).add hx).add hy
    have h0 : HasFDerivAt
        (((fun _ : Base => (-1 : ℝ)) + (fun p => Real.cos p.1)) +
          (fun p => Real.cos p.2))
        ((-Real.sin p.1) • ContinuousLinearMap.fst ℝ ℝ ℝ +
          (-Real.sin p.2) • ContinuousLinearMap.snd ℝ ℝ ℝ) p := by
      simpa using h
    have hm : HasFDerivAt
        (fun q : Base => -1 + Real.cos q.1 + Real.cos q.2)
        ((-Real.sin p.1) • ContinuousLinearMap.fst ℝ ℝ ℝ +
          (-Real.sin p.2) • ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
      h0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q ↦ rfl)
    simpa [rawTangent] using hm

lemma hasFDerivAt_radiusInv (p : Base) :
    HasFDerivAt (fun q ↦ (ChernLattice.Global.radius q)⁻¹)
      (fderiv ℝ (fun q ↦ (ChernLattice.Global.radius q)⁻¹) p) p := by
  have hc : ContDiff ℝ 1 (fun q ↦ (ChernLattice.Global.radius q)⁻¹) :=
    ChernLattice.Global.contDiff_radius.inv
      (fun q ↦ ChernLattice.Global.radius_ne_zero q)
  exact (hc.differentiable (by norm_num)).differentiableAt.hasFDerivAt

lemma hasFDerivAt_normalized_global (p : Base) :
    HasFDerivAt N
      ((ChernLattice.Global.radius p)⁻¹ • rawTangent p +
        (fderiv ℝ (fun q ↦ (ChernLattice.Global.radius q)⁻¹) p).smulRight
          (ChernLattice.Global.raw p)) p := by
  rw [show N = ChernLattice.Global.normalized from funext N_eq_differential]
  exact (hasFDerivAt_radiusInv p).smul (hasFDerivAt_raw p)

lemma fderiv_N_x_decomp (p : Base) :
    fderiv ℝ N p (1, 0) =
      (ChernLattice.Global.radius p)⁻¹ • rawDX p +
        (fderiv ℝ (fun q ↦ (ChernLattice.Global.radius q)⁻¹) p (1, 0)) •
          ChernLattice.Global.raw p := by
  have h := (hasFDerivAt_normalized_global p).fderiv
  rw [h]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    rawTangent_x]
  rfl

lemma fderiv_N_y_decomp (p : Base) :
    fderiv ℝ N p (0, 1) =
      (ChernLattice.Global.radius p)⁻¹ • rawDY p +
        (fderiv ℝ (fun q ↦ (ChernLattice.Global.radius q)⁻¹) p (0, 1)) •
          ChernLattice.Global.raw p := by
  have h := (hasFDerivAt_normalized_global p).fderiv
  rw [h]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    rawTangent_y]
  rfl

/-- Algebraic normalization identity for the determinant. -/
lemma triple_normalized (u v w : R3) (a b c : ℝ) :
    triple (a • u) (a • v + b • u) (a • w + c • u) = a ^ 3 * triple u v w := by
  simp only [triple, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

lemma triple_normalized_add_left (u v w : R3) (a b c : ℝ) :
    triple u (a • v + b • w) w = a * triple u v w := by
  simp only [triple, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

lemma triple_normalized_add_right (u v w : R3) (a b c : ℝ) :
    triple u v (a • u + b • w) = b * triple u v w := by
  simp only [triple, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- Raw trigonometric determinant and its explicit product formula. -/
def rawDelta (p : Base) : ℝ :=
  Real.cos p.1 + Real.cos p.2 - Real.cos p.1 * Real.cos p.2

lemma rawTriple_eq_rawDelta (p : Base) :
    triple (ChernLattice.Global.raw p) (rawDX p) (rawDY p) = rawDelta p := by
  have hx : Real.sin p.1 ^ 2 = 1 - Real.cos p.1 ^ 2 := by
    nlinarith [Real.sin_sq_add_cos_sq p.1]
  have hy : Real.sin p.2 ^ 2 = 1 - Real.cos p.2 ^ 2 := by
    nlinarith [Real.sin_sq_add_cos_sq p.2]
  simp only [triple, ChernLattice.Global.raw, rawDX, rawDY, rawDelta, vec,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.cons_val_two, Matrix.tail_cons]
  ring_nf
  rw [hx, hy]
  ring

lemma rawDelta_eq_one_sub_prod (p : Base) :
    rawDelta p = 1 - (1 - Real.cos p.1) * (1 - Real.cos p.2) := by
  simp only [rawDelta]
  ring

/-- Normalized orientation determinant. -/
def normTriple (p : Base) : ℝ :=
  triple (N p) (fderiv ℝ N p (1, 0)) (fderiv ℝ N p (0, 1))

lemma normTriple_eq_inv_cube_rawDelta (p : Base) :
    normTriple p = (ChernLattice.Global.radius p)⁻¹ ^ 3 * rawDelta p := by
  rw [normTriple, N_eq_differential p, fderiv_N_x_decomp, fderiv_N_y_decomp]
  exact triple_normalized (ChernLattice.Global.raw p) (rawDX p) (rawDY p)
    (ChernLattice.Global.radius p)⁻¹
    (fderiv ℝ (fun q ↦ (ChernLattice.Global.radius q)⁻¹) p (1, 0))
    (fderiv ℝ (fun q ↦ (ChernLattice.Global.radius q)⁻¹) p (0, 1)) |>.trans
      (by rw [rawTriple_eq_rawDelta])

lemma normTriple_ne_zero {p : Base} (hp : rawDelta p ≠ 0) : normTriple p ≠ 0 := by
  rw [normTriple_eq_inv_cube_rawDelta]
  exact mul_ne_zero (pow_ne_zero 3 (inv_ne_zero (ChernLattice.Global.radius_ne_zero p))) hp

lemma continuous_rawDelta : Continuous rawDelta := by
  exact ((Real.continuous_cos.comp continuous_fst).add
    (Real.continuous_cos.comp continuous_snd)).sub
      ((Real.continuous_cos.comp continuous_fst).mul
        (Real.continuous_cos.comp continuous_snd))

/-- Derivative of the Cartesian coordinate projection used by the graph
charts. -/
def dropTangent (i : Fin 3) : R3 →L[ℝ] (ℝ × ℝ) :=
  match i with
  | 0 => (ContinuousLinearMap.proj (R := ℝ) 1).prod
      (ContinuousLinearMap.proj (R := ℝ) 2)
  | 1 => (ContinuousLinearMap.proj (R := ℝ) 0).prod
      (ContinuousLinearMap.proj (R := ℝ) 2)
  | 2 => (ContinuousLinearMap.proj (R := ℝ) 0).prod
      (ContinuousLinearMap.proj (R := ℝ) 1)

lemma dropTangent_apply (i : Fin 3) (v : R3) : dropTangent i v = dropPair i v := by
  fin_cases i <;> rfl

lemma hasFDerivAt_dropPair (i : Fin 3) (v : R3) :
    HasFDerivAt (dropPair i) (dropTangent i) v := by
  fin_cases i
  · exact ((ContinuousLinearMap.proj (R := ℝ)
      (φ := fun _ : Fin 3 ↦ ℝ) 1 : R3 →L[ℝ] ℝ)).hasFDerivAt.prodMk
        ((ContinuousLinearMap.proj (R := ℝ)
          (φ := fun _ : Fin 3 ↦ ℝ) 2 : R3 →L[ℝ] ℝ)).hasFDerivAt
  · exact ((ContinuousLinearMap.proj (R := ℝ)
      (φ := fun _ : Fin 3 ↦ ℝ) 0 : R3 →L[ℝ] ℝ)).hasFDerivAt.prodMk
        ((ContinuousLinearMap.proj (R := ℝ)
          (φ := fun _ : Fin 3 ↦ ℝ) 2 : R3 →L[ℝ] ℝ)).hasFDerivAt
  · exact ((ContinuousLinearMap.proj (R := ℝ)
    (φ := fun _ : Fin 3 ↦ ℝ) 0 : R3 →L[ℝ] ℝ)).hasFDerivAt.prodMk
      ((ContinuousLinearMap.proj (R := ℝ)
        (φ := fun _ : Fin 3 ↦ ℝ) 1 : R3 →L[ℝ] ℝ)).hasFDerivAt

lemma hasFDerivAt_drop_N (i : Fin 3) (p : Base) :
    HasFDerivAt (fun q ↦ dropPair i (N q))
      ((dropTangent i).comp (fderiv ℝ N p)) p := by
  exact (hasFDerivAt_dropPair i (N p)).comp p
    ((contDiff_N (n := 1)).differentiable (by norm_num)).differentiableAt.hasFDerivAt

lemma fderiv_drop_N_apply (i : Fin 3) (p v : Base) :
    fderiv ℝ (fun q ↦ dropPair i (N q)) p v =
      dropPair i (fderiv ℝ N p v) := by
  rw [(hasFDerivAt_drop_N i p).fderiv]
  exact dropTangent_apply i _

lemma fderiv_N_combination (p v : Base) :
    fderiv ℝ N p v = v.1 • fderiv ℝ N p (1, 0) +
      v.2 • fderiv ℝ N p (0, 1) := by
  have hpair : v = v.1 • (1, 0) + v.2 • (0, 1) := by
    ext <;> simp
  calc
    fderiv ℝ N p v = fderiv ℝ N p (v.1 • (1, 0) + v.2 • (0, 1)) :=
      congrArg (fderiv ℝ N p) hpair
    _ = _ := by rw [map_add, map_smul, map_smul]

/- Tangency follows by differentiating the unit-norm identity. -/
lemma dot_N_fderiv (p v : Base) : dot (N p) (fderiv ℝ N p v) = 0 := by
  have hN := ((contDiff_N (n := 1)).differentiable (by norm_num)).differentiableAt
    (x := p) |>.hasFDerivAt
  have h0 := hasFDerivAt_pi'.mp hN 0
  have h1 := hasFDerivAt_pi'.mp hN 1
  have h2 := hasFDerivAt_pi'.mp hN 2
  have hn := ((h0.mul h0).add (h1.mul h1)).add (h2.mul h2)
  have hc0 : HasFDerivAt (fun _ : Base ↦ (1 : ℝ)) (0 : Base →L[ℝ] ℝ) p :=
    hasFDerivAt_const (x := p) (c := (1 : ℝ))
  have hc : HasFDerivAt (𝕜 := ℝ) (fun q ↦ normSq (N q)) 0 p := by
    exact hc0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q ↦ by
      change normSq (N q) = 1
      exact normalized_normSq (planeToTorus q))
  have hn' := hn.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q ↦ by
    change normSq (N q) = (N q 0 * N q 0 + N q 1 * N q 1) + N q 2 * N q 2
    simp only [GlobalPeriodic.normSq, pow_two])
  have hunique := hn'.unique hc
  have hv := congrArg (fun L : Base →L[ℝ] ℝ ↦ L v) hunique
  simp only [dot, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.proj_apply,
    ContinuousLinearMap.zero_apply, smul_eq_mul] at hv ⊢
  linear_combination (1 / 2 : ℝ) * hv

#print axioms ChernLattice.GlobalDegree.hasFDerivAt_raw
#print axioms ChernLattice.GlobalDegree.fderiv_N_x_decomp
#print axioms ChernLattice.GlobalDegree.normTriple_eq_inv_cube_rawDelta

end
end ChernLattice.GlobalDegree
