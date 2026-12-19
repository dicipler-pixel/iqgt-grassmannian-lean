import PalomarEinstein.E7.LaterUnified
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
# Focused regression controls for the E7 finite algebra

These are proved counterexamples and exact numerical fixtures.  They do
not extend the historical scope of `LaterUnified`: the rectangular
controls explain why both dual identities are needed, and the `ZMod 2`
control explains why the real nil-torsion argument cannot be transferred
to characteristic two.  No `native_decide` is used.
-/

namespace PalomarEinstein.E7.Controls

open scoped BigOperators
open PalomarEinstein.E7

section LeftIdentityOnly

/-- A one-coordinate, two-frame-column array `J = [1,0]`. -/
def wideJ : Matrix (Fin 1) (Fin 2) ℝ
  | 0, 0 => 1
  | _, _ => 0

/-- A one-coordinate, two-frame-column array `H = [1,1]`. -/
def wideH : Matrix (Fin 1) (Fin 2) ℝ
  | _, _ => 1

/-- The left dual identity holds: `JHᵀ = [1]`. -/
theorem wideJ_wideH_left_identity : wideJ * wideH.transpose = 1 := by
  ext i j
  fin_cases i
  fin_cases j
  norm_num [wideJ, wideH, Matrix.mul_apply, Fin.sum_univ_two]

/-- But the two frame metrics multiply to `[2]`, not `[1]`. -/
theorem wideH_wideJ_metric_product_entry :
    (frameMetric wideH * frameMetric wideJ) 0 0 = 2 := by
  norm_num [frameMetric, wideJ, wideH, Matrix.mul_apply, Fin.sum_univ_two]

theorem wideH_wideJ_metric_product_not_identity :
    frameMetric wideH * frameMetric wideJ ≠ 1 := by
  intro h
  have hentry := congrFun (congrFun h (0 : Fin 1)) (0 : Fin 1)
  rw [wideH_wideJ_metric_product_entry] at hentry
  norm_num at hentry

/-- Inhabitation of the hypothesis and negated conclusion rules out the
unrestricted one-sided rectangular wrapper. -/
theorem left_dual_identity_not_sufficient :
    wideJ * wideH.transpose = 1 ∧
      frameMetric wideH * frameMetric wideJ ≠ 1 :=
  ⟨wideJ_wideH_left_identity, wideH_wideJ_metric_product_not_identity⟩

end LeftIdentityOnly

section RightIdentityOnly

/-- A two-coordinate, one-frame-column array `J = [1,0]ᵀ`. -/
def tallFrame : Matrix (Fin 2) (Fin 1) ℝ
  | 0, 0 => 1
  | _, _ => 0

/-- With `H = J`, the right dual identity `JᵀH = [1]` holds. -/
theorem tallFrame_right_identity :
    tallFrame.transpose * tallFrame = 1 := by
  ext i j
  fin_cases i
  fin_cases j
  norm_num [tallFrame, Matrix.mul_apply, Fin.sum_univ_two]

/-- The `(1,1)` entry of the product of the two frame metrics is zero. -/
theorem tallFrame_metric_product_entry :
    (frameMetric tallFrame * frameMetric tallFrame) 1 1 = 0 := by
  norm_num [frameMetric, tallFrame, Matrix.mul_apply, Fin.sum_univ_two]

theorem tallFrame_metric_product_not_identity :
    frameMetric tallFrame * frameMetric tallFrame ≠ 1 := by
  intro h
  have hentry := congrFun (congrFun h (1 : Fin 2)) (1 : Fin 2)
  rw [tallFrame_metric_product_entry] at hentry
  norm_num at hentry

/-- The right identity alone is likewise insufficient in a rectangular
setting. -/
theorem right_dual_identity_not_sufficient :
    tallFrame.transpose * tallFrame = 1 ∧
      frameMetric tallFrame * frameMetric tallFrame ≠ 1 :=
  ⟨tallFrame_right_identity, tallFrame_metric_product_not_identity⟩

end RightIdentityOnly

section ConstantRotationControl

/-- A nonorthogonal one-dimensional scaling, deliberately not called a
rotation in any theorem hypothesis. -/
def scalingTwo : Matrix (Fin 1) (Fin 1) ℝ := fun _ _ => 2

/-- Scaling the frame by two scales its Euclidean frame metric by four;
thus orthogonal `D` cannot be dropped from rotation invariance. -/
theorem nonorthogonal_rotation_control :
    frameMetric (rotateFrame scalingTwo (1 : Matrix (Fin 1) (Fin 1) ℝ)) 0 0 = 4 := by
  norm_num [frameMetric, rotateFrame, scalingTwo, Matrix.mul_apply]

end ConstantRotationControl

section CharacteristicTwoControl

/-- The constant-one array over `ZMod 2`, where symmetry and
antisymmetry coincide. -/
def characteristicTwoArray : Fin 1 → Fin 1 → Fin 1 → ZMod 2 := fun _ _ _ => 1

/-- Both permutation hypotheses and nonzero-ness hold simultaneously in
characteristic two.  Kernel `decide`, not `native_decide`, evaluates this
small finite fixture. -/
theorem characteristic_two_obstructs_elimination :
    (∀ μ ν α, characteristicTwoArray μ ν α = characteristicTwoArray ν μ α) ∧
    (∀ μ ν α, characteristicTwoArray μ ν α = -characteristicTwoArray μ α ν) ∧
    characteristicTwoArray 0 0 0 ≠ 0 := by
  decide

end CharacteristicTwoControl

section LinearizedConnectionControls

/-- A scalar fixture with `G = -1`. -/
def fixtureG : Fin 1 → Fin 1 → Fin 1 → ℝ := fun _ _ _ => -1

/-- A scalar derivative fixture with `dg = 2`. -/
def fixtureDg : Fin 1 → Fin 1 → Fin 1 → ℝ := fun _ _ _ => 2

/-- The fixture satisfies the exact encoded hypothesis (10b). -/
theorem fixture_linearized_compatibility :
    ∀ μ ν α, fixtureDg μ ν α + fixtureG ν μ α + fixtureG μ α ν = 0 := by
  intros
  norm_num [fixtureG, fixtureDg]

/-- Equation (14) has the displayed negative sign and factor `1/2`. -/
theorem fixture_linearized_formula :
    fixtureG 0 0 0 =
      -(fixtureDg 0 0 0 + fixtureDg 0 0 0 - fixtureDg 0 0 0) / 2 := by
  norm_num [fixtureG, fixtureDg]

/-- Reversing the outer sign is false on a fixture satisfying (10b). -/
theorem fixture_linearized_wrong_sign :
    fixtureG 0 0 0 ≠
      (fixtureDg 0 0 0 + fixtureDg 0 0 0 - fixtureDg 0 0 0) / 2 := by
  norm_num [fixtureG, fixtureDg]

/-- Omitting the factor `1/2` is false on the same fixture. -/
theorem fixture_linearized_missing_half :
    fixtureG 0 0 0 ≠
      -(fixtureDg 0 0 0 + fixtureDg 0 0 0 - fixtureDg 0 0 0) := by
  norm_num [fixtureG, fixtureDg]

end LinearizedConnectionControls

section NonsymmetricDecompositionControl

/-- Off-diagonal entries `2` and `4` make the half-normalization visible. -/
def decompositionFixture : Matrix (Fin 2) (Fin 2) ℝ
  | 0, 0 => 0
  | 0, 1 => 2
  | 1, 0 => 4
  | 1, 1 => 0

/-- Exact symmetric/antisymmetric entries, including transposition order. -/
theorem decomposition_half_parts :
    symmetricPart decompositionFixture 0 1 = 3 ∧
      antisymmetricPart decompositionFixture 0 1 = -1 ∧
      antisymmetricPart decompositionFixture 1 0 = 1 := by
  norm_num [symmetricPart, antisymmetricPart, decompositionFixture]

end NonsymmetricDecompositionControl

#print axioms wideJ_wideH_left_identity
#print axioms wideH_wideJ_metric_product_entry
#print axioms wideH_wideJ_metric_product_not_identity
#print axioms left_dual_identity_not_sufficient
#print axioms tallFrame_right_identity
#print axioms tallFrame_metric_product_entry
#print axioms tallFrame_metric_product_not_identity
#print axioms right_dual_identity_not_sufficient
#print axioms nonorthogonal_rotation_control
#print axioms characteristic_two_obstructs_elimination
#print axioms fixture_linearized_compatibility
#print axioms fixture_linearized_formula
#print axioms fixture_linearized_wrong_sign
#print axioms fixture_linearized_missing_half
#print axioms decomposition_half_parts

end PalomarEinstein.E7.Controls
