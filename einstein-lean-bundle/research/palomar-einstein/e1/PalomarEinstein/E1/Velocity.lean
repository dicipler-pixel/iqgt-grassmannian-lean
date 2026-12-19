import PalomarEinstein.E1.Kinematics

/-!
# Collinear velocity addition and boost composition

All proves the signed closure and composition results omitted from the accepted
historical E1 module. Every closure theorem assumes both inputs lie in `|·| < 1`.
-/

namespace PalomarEinstein.E1

noncomputable section

/-- Collinear velocity composition in normalized units. -/
def addVelocity (v w : ℝ) : ℝ := (v + w) / (1 + v * w)

lemma admissible_mul_bounds {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    -1 < v * w ∧ v * w < 1 := by
  rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
  rcases abs_lt.mp hw with ⟨hwlo, hwhi⟩
  have hpp : 0 < (1 + v) * (1 + w) := mul_pos (by linarith) (by linarith)
  have hpm : 0 < (1 + v) * (1 - w) := mul_pos (by linarith) (by linarith)
  have hmp : 0 < (1 - v) * (1 + w) := mul_pos (by linarith) (by linarith)
  have hmm : 0 < (1 - v) * (1 - w) := mul_pos (by linarith) (by linarith)
  constructor <;> nlinarith

lemma addVelocity_denom_pos {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    0 < 1 + v * w := by
  have h := admissible_mul_bounds hv hw
  linarith [h.1]

@[simp] theorem addVelocity_comm (v w : ℝ) :
    addVelocity v w = addVelocity w v := by
  simp only [addVelocity]
  ring

/-- Two signed sublight collinear velocities compose to a sublight velocity. -/
theorem addVelocity_admissible {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    Admissible (addVelocity v w) := by
  have hd := addVelocity_denom_pos hv hw
  have hpp : 0 < (1 + v) * (1 + w) := by
    rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
    rcases abs_lt.mp hw with ⟨hwlo, hwhi⟩
    exact mul_pos (by linarith) (by linarith)
  have hmm : 0 < (1 - v) * (1 - w) := by
    rcases abs_lt.mp hv with ⟨hvlo, hvhi⟩
    rcases abs_lt.mp hw with ⟨hwlo, hwhi⟩
    exact mul_pos (by linarith) (by linarith)
  apply abs_lt.mpr
  constructor
  · apply (lt_div_iff₀ hd).2
    nlinarith
  · apply (div_lt_iff₀ hd).2
    nlinarith

/-- Composition with normalized light speed on the left leaves light speed fixed.
The nonzero-denominator hypothesis cannot be omitted: `1 + w = 0` at `w = -1`. -/
theorem addVelocity_light_left {w : ℝ} (hd : 1 + w ≠ 0) :
    addVelocity 1 w = 1 := by
  simp only [addVelocity]
  field_simp [hd]

@[simp] theorem addVelocity_zero_left (w : ℝ) : addVelocity 0 w = w := by
  simp [addVelocity]

@[simp] theorem addVelocity_zero_right (v : ℝ) : addVelocity v 0 = v := by
  rw [addVelocity_comm, addVelocity_zero_left]

/-- Exact rational identity behind the composition of gamma factors. -/
lemma one_sub_addVelocity_sq {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    1 - addVelocity v w ^ 2 =
      (1 - v ^ 2) * (1 - w ^ 2) / (1 + v * w) ^ 2 := by
  have hd := addVelocity_denom_pos hv hw
  simp only [addVelocity]
  field_simp [hd.ne']
  ring

/-- Positive square roots transform with the positive velocity denominator. -/
lemma sqrt_addVelocity {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    Real.sqrt (1 - addVelocity v w ^ 2) =
      Real.sqrt (1 - v ^ 2) * Real.sqrt (1 - w ^ 2) / (1 + v * w) := by
  have hd := addVelocity_denom_pos hv hw
  rw [one_sub_addVelocity_sq hv hw]
  rw [Real.sqrt_div (mul_nonneg (one_sub_sq_pos hv).le (one_sub_sq_pos hw).le)]
  rw [Real.sqrt_mul (one_sub_sq_pos hv).le, Real.sqrt_sq hd.le]

/-- The Lorentz factor of a sum includes exactly the coupling denominator. -/
lemma lorentzGamma_addVelocity {v w : ℝ} (hv : Admissible v) (hw : Admissible w) :
    lorentzGamma (addVelocity v w) =
      lorentzGamma v * lorentzGamma w * (1 + v * w) := by
  have hd := addVelocity_denom_pos hv hw
  simp only [lorentzGamma]
  rw [sqrt_addVelocity hv hw]
  field_simp [sqrt_one_sub_sq_ne_zero hv, sqrt_one_sub_sq_ne_zero hw, hd.ne']

/-- New composition law: parallel boosts compose with Einstein velocity addition. -/
theorem boostX_comp {v w : ℝ} (hv : Admissible v) (hw : Admissible w) (a : Vec4) :
    boostX v (boostX w a) = boostX (addVelocity v w) a := by
  have hd := addVelocity_denom_pos hv hw
  have hdcomm : 1 + w * v ≠ 0 := by simpa [mul_comm] using hd.ne'
  apply Vec4.ext
  · simp only [boostX, boostWith]
    rw [lorentzGamma_addVelocity hv hw]
    simp only [addVelocity]
    field_simp [hd.ne', hdcomm]
    ring
  · simp only [boostX, boostWith]
    rw [lorentzGamma_addVelocity hv hw]
    simp only [addVelocity]
    field_simp [hd.ne', hdcomm]
    ring
  · rfl
  · rfl

/-- Signed velocity addition is associative on the sublight interval. -/
theorem addVelocity_assoc {v w u : ℝ} (hv : Admissible v) (hw : Admissible w)
    (hu : Admissible u) :
    addVelocity (addVelocity v w) u = addVelocity v (addVelocity w u) := by
  have hvw := addVelocity_admissible hv hw
  have hwu := addVelocity_admissible hw hu
  have hdvw := addVelocity_denom_pos hv hw
  have hdwu := addVelocity_denom_pos hw hu
  have hdleft := addVelocity_denom_pos hvw hu
  have hdright := addVelocity_denom_pos hv hwu
  simp only [addVelocity] at hdleft hdright ⊢
  field_simp [hdleft.ne', hdright.ne', hdvw.ne', hdwu.ne']
  ring

/-- Additive inverses in velocity space require only signed sublight admissibility. -/
theorem addVelocity_neg_self {v : ℝ} (_hv : Admissible v) : addVelocity v (-v) = 0 := by
  -- The physical reading uses `_hv`; Lean's totalized division is not used at its poles.
  simp only [addVelocity]
  rw [show v + -v = 0 by ring, zero_div]

end
end PalomarEinstein.E1
