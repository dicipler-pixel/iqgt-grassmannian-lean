import ChernProjector
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Matrix.Normed

/-! # Real-curve derivative certificate at a critical value of `w`

The hypothesis `HasDerivAt x 0 t`, `HasDerivAt y 0 t` is exactly the
real-coordinate consequence of a vanishing complex differential after the
ordinary chain rule.  No elliptic-function or periodicity theorem is asserted.
-/

namespace ChernLattice

open Complex
open scoped Matrix Matrix.Norms.Elementwise

noncomputable section

/-- Real-coordinate form of `affineH`; matrix entries use only real rational
functions and constant complex coefficients. -/
def realH (x y : ℝ) : M2 :=
  !![(((1 - x * x - y * y) / (1 + x * x + y * y) : ℝ) : ℂ),
      (2 : ℂ) * ((x / (1 + x * x + y * y) : ℝ) : ℂ) -
        (2 * Complex.I) * ((y / (1 + x * x + y * y) : ℝ) : ℂ);
      (2 : ℂ) * ((x / (1 + x * x + y * y) : ℝ) : ℂ) +
        (2 * Complex.I) * ((y / (1 + x * x + y * y) : ℝ) : ℂ),
      (((x * x + y * y - 1) / (1 + x * x + y * y) : ℝ) : ℂ)]

/-- The real-coordinate point in `ℂ`. -/
def complexPoint (x y : ℝ) : ℂ := ⟨x, y⟩

lemma complexPoint_eq (x y : ℝ) :
    ({ re := x, im := y } : ℂ) = (x : ℂ) + Complex.I * (y : ℂ) := by
  apply Complex.ext <;> simp

lemma realH_eq_affine (x y : ℝ) : realH x y = affineH (complexPoint x y) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [realH, affineH, complexPoint, Complex.normSq_apply,
      complexPoint_eq] <;> ring

lemma hasDerivAt_realH_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) :
    HasDerivAt (fun u => realH (x u) (y u)) 0 t := by
  have hD0 : HasDerivAt
      ((fun _ : ℝ => (1 : ℝ)) + (fun i => x i * x i) + (fun i => y i * y i)) 0 t := by
    apply HasDerivAt.congr_deriv (g' := (0 : ℝ))
    · exact ((hasDerivAt_const t (1 : ℝ)).add (hx.fun_mul hx)).add (hy.fun_mul hy)
    · simp
  have hD : HasDerivAt (fun u => 1 + x u * x u + y u * y u) 0 t :=
    hD0.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => rfl)
  have hN000 : HasDerivAt
      ((fun _ : ℝ => (1 : ℝ)) - (fun i => x i * x i) - (fun i => y i * y i)) 0 t := by
    apply HasDerivAt.congr_deriv (g' := (0 : ℝ))
    · exact ((hasDerivAt_const t (1 : ℝ)).sub (hx.fun_mul hx)).sub (hy.fun_mul hy)
    · simp
  have hN00 : HasDerivAt (fun u => 1 - x u * x u - y u * y u) 0 t :=
    hN000.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => rfl)
  have hN110 : HasDerivAt
      ((fun i => x i * x i) + (fun i => y i * y i) - (fun _ : ℝ => (1 : ℝ))) 0 t := by
    apply HasDerivAt.congr_deriv (g' := (0 : ℝ))
    · exact ((hx.fun_mul hx).add (hy.fun_mul hy)).sub (hasDerivAt_const t (1 : ℝ))
    · simp
  have hN11 : HasDerivAt (fun u => x u * x u + y u * y u - 1) 0 t :=
    hN110.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => rfl)
  have hDpos : (0 : ℝ) < 1 + x t * x t + y t * y t :=
    add_pos_of_pos_of_nonneg
      (add_pos_of_pos_of_nonneg zero_lt_one (mul_self_nonneg (x t)))
      (mul_self_nonneg (y t))
  have hQ00 : HasDerivAt
      (fun u => (1 - x u * x u - y u * y u) / (1 + x u * x u + y u * y u)) 0 t := by
    simpa using hN00.fun_div hD hDpos.ne'
  have hQ11 : HasDerivAt
      (fun u => (x u * x u + y u * y u - 1) / (1 + x u * x u + y u * y u)) 0 t := by
    simpa using hN11.fun_div hD hDpos.ne'
  have hQx : HasDerivAt (fun u => x u / (1 + x u * x u + y u * y u)) 0 t := by
    simpa using hx.fun_div hD hDpos.ne'
  have hQy : HasDerivAt (fun u => y u / (1 + x u * x u + y u * y u)) 0 t := by
    simpa using hy.fun_div hD hDpos.ne'
  have h00C : HasDerivAt (fun u =>
      (((1 - x u * x u - y u * y u) / (1 + x u * x u + y u * y u) : ℝ) : ℂ)) 0 t := by
    simpa using hQ00.ofReal_comp
  have h11C : HasDerivAt (fun u =>
      (((x u * x u + y u * y u - 1) / (1 + x u * x u + y u * y u) : ℝ) : ℂ)) 0 t := by
    simpa using hQ11.ofReal_comp
  have h010 : HasDerivAt
      ((fun i => (2 : ℂ) * ((x i / (1 + x i * x i + y i * y i) : ℝ) : ℂ)) -
        (fun i => (2 * Complex.I) * ((y i / (1 + x i * x i + y i * y i) : ℝ) : ℂ))) 0 t := by
    apply HasDerivAt.congr_deriv (g' := (0 : ℂ))
    · exact (HasDerivAt.const_mul (2 : ℂ) hQx.ofReal_comp).sub
        (HasDerivAt.const_mul (2 * Complex.I) hQy.ofReal_comp)
    · simp
  have h01 : HasDerivAt (fun u =>
      (2 : ℂ) * ((x u / (1 + x u * x u + y u * y u) : ℝ) : ℂ) -
        (2 * Complex.I) * ((y u / (1 + x u * x u + y u * y u) : ℝ) : ℂ)) 0 t :=
    h010.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => rfl)
  have h100 : HasDerivAt
      ((fun i => (2 : ℂ) * ((x i / (1 + x i * x i + y i * y i) : ℝ) : ℂ)) +
        (fun i => (2 * Complex.I) * ((y i / (1 + x i * x i + y i * y i) : ℝ) : ℂ))) 0 t := by
    apply HasDerivAt.congr_deriv (g' := (0 : ℂ))
    · exact (HasDerivAt.const_mul (2 : ℂ) hQx.ofReal_comp).add
        (HasDerivAt.const_mul (2 * Complex.I) hQy.ofReal_comp)
    · simp
  have h10 : HasDerivAt (fun u =>
      (2 : ℂ) * ((x u / (1 + x u * x u + y u * y u) : ℝ) : ℂ) +
        (2 * Complex.I) * ((y u / (1 + x u * x u + y u * y u) : ℝ) : ℂ)) 0 t :=
    h100.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => rfl)
  apply hasDerivAt_pi.mpr
  intro i
  apply hasDerivAt_pi.mpr
  intro j
  fin_cases i <;> fin_cases j
  · simpa [realH] using h00C
  · simpa [realH] using h01
  · simpa [realH] using h10
  · simpa [realH] using h11C

lemma hasDerivAt_affineH_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) :
    HasDerivAt (fun u => affineH (complexPoint (x u) (y u))) 0 t := by
  simpa only [← realH_eq_affine] using hasDerivAt_realH_zero hx hy

lemma hasDerivAt_affineProj_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) :
    HasDerivAt (fun u => affineProj (complexPoint (x u) (y u))) 0 t := by
  have hH := hasDerivAt_affineH_zero hx hy
  apply hasDerivAt_pi.mpr
  intro i
  apply hasDerivAt_pi.mpr
  intro j
  have hij : HasDerivAt
      (fun u => affineH (complexPoint (x u) (y u)) i j) 0 t :=
    hasDerivAt_pi.mp (hasDerivAt_pi.mp hH i) j
  simpa only [affineProj, Matrix.smul_apply, Matrix.add_apply, Matrix.zero_apply,
    Pi.add_apply, Pi.zero_apply, smul_eq_mul, zero_add, add_zero, mul_zero] using
    (HasDerivAt.fun_const_smul (2 : ℂ)⁻¹
      ((hasDerivAt_const t ((1 : M2) i j)).add hij))

lemma hasDerivAt_affineComplProj_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) :
    HasDerivAt (fun u => affineComplProj (complexPoint (x u) (y u))) 0 t := by
  have hH := hasDerivAt_affineH_zero hx hy
  apply hasDerivAt_pi.mpr
  intro i
  apply hasDerivAt_pi.mpr
  intro j
  have hij : HasDerivAt
      (fun u => affineH (complexPoint (x u) (y u)) i j) 0 t :=
    hasDerivAt_pi.mp (hasDerivAt_pi.mp hH i) j
  simpa only [affineComplProj, Matrix.smul_apply, Matrix.sub_apply, Matrix.zero_apply,
    Pi.sub_apply, Pi.zero_apply, smul_eq_mul, zero_sub, sub_zero, mul_zero] using
    (HasDerivAt.fun_const_smul (2 : ℂ)⁻¹
      ((hasDerivAt_const t ((1 : M2) i j)).sub hij))

/-- Zero derivative of the actual homogeneous selected projector in the affine
chart `(w,1)`. -/
lemma hasDerivAt_proj_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) :
    HasDerivAt (fun u => proj (complexPoint (x u) (y u)) 1) 0 t := by
  simpa only [← affineProj_eq] using hasDerivAt_affineProj_zero hx hy

lemma deriv_proj_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) :
    deriv (fun u => proj (complexPoint (x u) (y u)) 1) t = 0 :=
  (hasDerivAt_proj_zero hx hy).deriv

/-- Projector quantum metric on matrix tangents, with the same `1/2` trace
normalization used in the finished QGT evidence. -/
def projectorMetric (A B : M2) : ℝ := (Matrix.trace (A * B)).re / 2

lemma projectorMetric_zero_left (B : M2) : projectorMetric 0 B = 0 := by
  simp [projectorMetric]

lemma projectorMetric_zero_right (A : M2) : projectorMetric A 0 = 0 := by
  simp [projectorMetric]

/-- At zero `w`-derivative, the selected-projector tangent is literally zero;
hence the entire corresponding pulled-back metric row vanishes. -/
lemma ramification_metric_row_zero {x y : ℝ → ℝ} {t : ℝ}
    (hx : HasDerivAt x 0 t) (hy : HasDerivAt y 0 t) (B : M2) :
    projectorMetric (deriv (fun u => proj (complexPoint (x u) (y u)) 1) t) B = 0 := by
  rw [deriv_proj_zero hx hy, projectorMetric_zero_left]

#print axioms ChernLattice.hasDerivAt_realH_zero
#print axioms ChernLattice.hasDerivAt_affineH_zero
#print axioms ChernLattice.hasDerivAt_affineProj_zero
#print axioms ChernLattice.hasDerivAt_affineComplProj_zero
#print axioms ChernLattice.hasDerivAt_proj_zero
#print axioms ChernLattice.deriv_proj_zero
#print axioms ChernLattice.ramification_metric_row_zero

end
end ChernLattice
