import Mathlib.Analysis.InnerProductSpace.Basic

open scoped InnerProductSpace

namespace IQGT

noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The unscaled residual after subtracting the components along `v` and `x`.
The normalization is chosen so that the main identity has no divisions. -/
def residual (v x w : E) : E :=
  ⟪v, v⟫ • w - ⟪v, w⟫ • v - ⟪x, w⟫ • x

lemma inner_v_residual (v x w : E) (hvx : ⟪v, x⟫ = 0) :
    ⟪v, residual v x w⟫ = 0 := by
  simp only [residual, inner_sub_right, real_inner_smul_right, hvx]
  ring

lemma inner_x_residual (v x w : E) (hvx : ⟪v, x⟫ = 0)
    (hxx : ⟪x, x⟫ = ⟪v, v⟫) :
    ⟪x, residual v x w⟫ = 0 := by
  have hxv : ⟪x, v⟫ = 0 := by
    rw [real_inner_comm v x]
    exact hvx
  simp only [residual, inner_sub_right, real_inner_smul_right, hxv, hxx]
  ring

/-- Exact residual form of the compatible-complex-structure Gram deficit.
With `x = JΠ v`, the final inner product is `Ω(v,w)/2`. -/
theorem inner_residual_residual (v x w : E) (hvx : ⟪v, x⟫ = 0)
    (hxx : ⟪x, x⟫ = ⟪v, v⟫) :
    ⟪residual v x w, residual v x w⟫ =
      ⟪v, v⟫ * (⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 - ⟪x, w⟫ ^ 2) := by
  have hv : ⟪v, residual v x w⟫ = 0 := inner_v_residual v x w hvx
  have hx : ⟪x, residual v x w⟫ = 0 := inner_x_residual v x w hvx hxx
  have hzv : ⟪residual v x w, v⟫ = 0 := by
    rw [real_inner_comm v (residual v x w)]
    exact hv
  have hzx : ⟪residual v x w, x⟫ = 0 := by
    rw [real_inner_comm x (residual v x w)]
    exact hx
  calc
    ⟪residual v x w, residual v x w⟫ =
        ⟪residual v x w, ⟪v, v⟫ • w⟫ := by
      change ⟪residual v x w,
        ⟪v, v⟫ • w - ⟪v, w⟫ • v - ⟪x, w⟫ • x⟫ = _
      simp only [inner_sub_right, real_inner_smul_right, hzv, hzx, mul_zero, sub_zero]
    _ = ⟪v, v⟫ * ⟪residual v x w, w⟫ := by
      rw [real_inner_smul_right]
    _ = ⟪v, v⟫ * (⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 - ⟪x, w⟫ ^ 2) := by
      congr 1
      simp only [residual, inner_sub_left, real_inner_smul_left]
      ring

/-- The squared compatible-curvature term is bounded by the real metric Gram
determinant whenever `v` is nonzero. This is the nonsquare-root sharp bound. -/
theorem curvature_sq_le_gram (v x w : E) (hvx : ⟪v, x⟫ = 0)
    (hxx : ⟪x, x⟫ = ⟪v, v⟫) (hv : v ≠ 0) :
    ⟪x, w⟫ ^ 2 ≤ ⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 := by
  have hr : 0 < ⟪v, v⟫ := by
    exact lt_of_le_of_ne real_inner_self_nonneg (inner_self_ne_zero.mpr hv).symm
  have hnonneg : 0 ≤ ⟪v, v⟫ *
      (⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 - ⟪x, w⟫ ^ 2) := by
    rw [← inner_residual_residual v x w hvx hxx]
    exact real_inner_self_nonneg
  have hk := nonneg_of_mul_nonneg_right hnonneg hr
  linarith

/-- Equality in the squared bound is exactly vanishing of the residual. -/
theorem curvature_sq_eq_gram_iff (v x w : E) (hvx : ⟪v, x⟫ = 0)
    (hxx : ⟪x, x⟫ = ⟪v, v⟫) (hv : v ≠ 0) :
    ⟪x, w⟫ ^ 2 = ⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 ↔ residual v x w = 0 := by
  have hr : ⟪v, v⟫ ≠ 0 := inner_self_ne_zero.mpr hv
  rw [← inner_self_eq_zero (𝕜 := ℝ), inner_residual_residual v x w hvx hxx]
  constructor
  · intro h
    rw [h]
    simp
  · intro h
    have hz : ⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 - ⟪x, w⟫ ^ 2 = 0 := by
      exact (mul_eq_zero.mp h).resolve_left hr
    linarith

/-- The squared bound also covers the zero first tangent. In that case the
same-norm hypothesis forces the complex partner to vanish as well. -/
theorem curvature_sq_le_gram_all (v x w : E) (hvx : ⟪v, x⟫ = 0)
    (hxx : ⟪x, x⟫ = ⟪v, v⟫) :
    ⟪x, w⟫ ^ 2 ≤ ⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 := by
  by_cases hv : v = 0
  · subst v
    have hx0 : ⟪x, x⟫ = 0 := by simpa using hxx
    have hx : x = 0 := inner_self_eq_zero.mp hx0
    subst x
    simp
  · exact curvature_sq_le_gram v x w hvx hxx hv

/-- All-case equality criterion. If `v = 0`, both sides are automatic and the
residual also vanishes; this does not represent an arbitrary `w` in the span
of the zero vectors `v` and `x`. -/
theorem curvature_sq_eq_gram_iff_all (v x w : E) (hvx : ⟪v, x⟫ = 0)
    (hxx : ⟪x, x⟫ = ⟪v, v⟫) :
    ⟪x, w⟫ ^ 2 = ⟪v, v⟫ * ⟪w, w⟫ - ⟪v, w⟫ ^ 2 ↔ residual v x w = 0 := by
  by_cases hv : v = 0
  · subst v
    have hx0 : ⟪x, x⟫ = 0 := by simpa using hxx
    have hx : x = 0 := inner_self_eq_zero.mp hx0
    subst x
    simp [residual]
  · exact curvature_sq_eq_gram_iff v x w hvx hxx hv

#print axioms IQGT.inner_residual_residual
#print axioms IQGT.curvature_sq_le_gram
#print axioms IQGT.curvature_sq_eq_gram_iff
#print axioms IQGT.curvature_sq_le_gram_all
#print axioms IQGT.curvature_sq_eq_gram_iff_all

end
end IQGT
