import Init.Data.Int

/-!
# E12: exact connection-normalization counterexamples

This module proves only two-dimensional integer coefficient algebra. The main
array `Coefficients` stores `Γ^λ_{μν}` in **upper-first** order `(λ,μ,ν)`.
`LowerLowerUpper` and `upperFirstOfLowerLowerUpper` explicitly adapt the order
used by the E8/E11 finite-coordinate modules; neither order is silently
identified with the other by an unwritten permutation.

There is no manifold, differentiability, or coordinate-transformation claim.
The identity metric and zero prescribed derivative isolate the logical
independence of torsion-freeness and metric compatibility.
-/

namespace PalomarEinstein.E12

inductive I2 where
  | zero
  | one
  deriving DecidableEq

open I2

/-- Upper-first storage `(λ,μ,ν)` of `Γ^λ_{μν}`. -/
abbrev Coefficients := I2 → I2 → I2 → Int

/-- E8/E11-compatible storage `(μ,ν,λ)` of `Γ^λ_{μν}`. -/
abbrev LowerLowerUpper := I2 → I2 → I2 → Int

abbrev Covariant2 := I2 → I2 → Int
abbrev Covariant2Derivative := I2 → I2 → I2 → Int

/-- Reindex lower-lower-upper data into this module's upper-first convention. -/
def upperFirstOfLowerLowerUpper (Γ : LowerLowerUpper) : Coefficients :=
  fun lam mu nu => Γ mu nu lam

def lowerLowerUpperOfUpperFirst (Γ : Coefficients) : LowerLowerUpper :=
  fun mu nu lam => Γ lam mu nu

theorem upperFirst_reindex_leftInverse (Γ : Coefficients) :
    upperFirstOfLowerLowerUpper (lowerLowerUpperOfUpperFirst Γ) = Γ := rfl

theorem lowerLowerUpper_reindex_leftInverse (Γ : LowerLowerUpper) :
    lowerLowerUpperOfUpperFirst (upperFirstOfLowerLowerUpper Γ) = Γ := rfl

/-- `T^λ_{μν} = Γ^λ_{μν} - Γ^λ_{νμ}`. -/
def torsion (Γ : Coefficients) (lam mu nu : I2) : Int :=
  Γ lam mu nu - Γ lam nu mu

def TorsionFree (Γ : Coefficients) : Prop :=
  ∀ lam mu nu, torsion Γ lam mu nu = 0

/-- Torsion-freeness directly in the E8/E11 argument order. -/
def LowerLowerUpperTorsionFree (Γ : LowerLowerUpper) : Prop :=
  ∀ mu nu lam, Γ mu nu lam = Γ nu mu lam

theorem torsionFree_reindex_iff (Γ : LowerLowerUpper) :
    TorsionFree (upperFirstOfLowerLowerUpper Γ) ↔
      LowerLowerUpperTorsionFree Γ := by
  constructor
  · intro h mu nu lam
    have ht := h lam mu nu
    exact Int.sub_eq_zero.mp ht
  · intro h lam mu nu
    unfold torsion upperFirstOfLowerLowerUpper
    rw [h mu nu lam, Int.sub_self]

/--
Einstein's covariant derivative of a covariant second-rank tensor (1916,
(27)) specialized to `g`, with upper-first coefficients:
`dg_σμν - Γ^τ_σμ g_τν - Γ^τ_σν g_μτ`.
-/
def metricResidual (Γ : Coefficients) (dg : Covariant2Derivative)
    (g : Covariant2) (sigma mu nu : I2) : Int :=
  dg sigma mu nu
    - (Γ zero sigma mu * g zero nu + Γ one sigma mu * g one nu)
    - (Γ zero sigma nu * g mu zero + Γ one sigma nu * g mu one)

/-- The same residual with coefficients explicitly stored lower-lower-upper. -/
def metricResidualLowerLowerUpper (Γ : LowerLowerUpper)
    (dg : Covariant2Derivative) (g : Covariant2) (sigma mu nu : I2) : Int :=
  metricResidual (upperFirstOfLowerLowerUpper Γ) dg g sigma mu nu

theorem metricResidual_reindex (Γ : LowerLowerUpper)
    (dg : Covariant2Derivative) (g : Covariant2) (sigma mu nu : I2) :
    metricResidualLowerLowerUpper Γ dg g sigma mu nu =
      dg sigma mu nu
        - (Γ sigma mu zero * g zero nu + Γ sigma mu one * g one nu)
        - (Γ sigma nu zero * g mu zero + Γ sigma nu one * g mu one) := rfl

def MetricCompatible (Γ : Coefficients) (dg : Covariant2Derivative)
    (g : Covariant2) : Prop :=
  ∀ sigma mu nu, metricResidual Γ dg g sigma mu nu = 0

def zeroDerivative : Covariant2Derivative := fun _ _ _ => 0

def euclideanMetric : Covariant2
  | zero, zero => 1
  | one, one => 1
  | _, _ => 0

/-- Torsion-free but not metric-compatible: only `Γ^0_01 = Γ^0_10 = 1`. -/
def torsionFreeNonmetric : Coefficients
  | zero, zero, one => 1
  | zero, one, zero => 1
  | _, _, _ => 0

/-- Torsioned but metric-compatible: only `Γ^0_01 = 1`, `Γ^1_00 = -1`. -/
def torsionedButMetric : Coefficients
  | zero, zero, one => 1
  | one, zero, zero => -1
  | _, _, _ => 0

theorem torsionFreeNonmetric_torsionFree : TorsionFree torsionFreeNonmetric := by
  intro lam mu nu
  cases lam <;> cases mu <;> cases nu <;> rfl

theorem torsionFreeNonmetric_residual :
    metricResidual torsionFreeNonmetric zeroDerivative euclideanMetric zero zero one = -1 := by
  rfl

theorem torsionFreeNonmetric_residual_100 :
    metricResidual torsionFreeNonmetric zeroDerivative euclideanMetric one zero zero = -2 := by
  rfl

theorem torsionFreeNonmetric_not_metricCompatible :
    ¬ MetricCompatible torsionFreeNonmetric zeroDerivative euclideanMetric := by
  intro h
  have hz := h zero zero one
  rw [torsionFreeNonmetric_residual] at hz
  contradiction

theorem torsionedButMetric_torsion : torsion torsionedButMetric zero zero one = 1 := by
  rfl

theorem torsionedButMetric_not_torsionFree : ¬ TorsionFree torsionedButMetric := by
  intro h
  have hz := h zero zero one
  rw [torsionedButMetric_torsion] at hz
  contradiction

theorem torsionedButMetric_metricCompatible :
    MetricCompatible torsionedButMetric zeroDerivative euclideanMetric := by
  intro sigma mu nu
  cases sigma <;> cases mu <;> cases nu <;> rfl

/-- A torsion-free hypothesis alone cannot prove metric compatibility. -/
theorem torsionFree_does_not_imply_metricCompatible :
    ∃ Γ : Coefficients, TorsionFree Γ ∧
      ¬ MetricCompatible Γ zeroDerivative euclideanMetric :=
  ⟨torsionFreeNonmetric, torsionFreeNonmetric_torsionFree,
    torsionFreeNonmetric_not_metricCompatible⟩

/-- Metric compatibility alone cannot prove torsion-freeness. -/
theorem metricCompatible_does_not_imply_torsionFree :
    ∃ Γ : Coefficients, MetricCompatible Γ zeroDerivative euclideanMetric ∧
      ¬ TorsionFree Γ :=
  ⟨torsionedButMetric, torsionedButMetric_metricCompatible,
    torsionedButMetric_not_torsionFree⟩

/-! ### Off-diagonal factor-two arithmetic

For `g_00 = g_11 = 1`, `g_01 = g_10 = 2x`, Einstein's (21) gives
`2[00,1] = ∂_0g_01 + ∂_0g_01 - ∂_1g_00 = 2+2-0 = 4`, hence `[00;1] = 2`.
The integer-valued `twiceFirstKind` avoids silently treating twice the bracket
as the bracket itself.
-/

def twiceFirstKind (dmu_gnu_sigma dnu_gmu_sigma dsigma_gmu_nu : Int) : Int :=
  dmu_gnu_sigma + dnu_gmu_sigma - dsigma_gmu_nu

def unhalvedFirstKind (dmu_gnu_sigma dnu_gmu_sigma dsigma_gmu_nu : Int) : Int :=
  dmu_gnu_sigma + dnu_gmu_sigma - dsigma_gmu_nu

theorem offDiagonal_twice_first_kind : twiceFirstKind 2 2 0 = 4 := by
  rfl

theorem offDiagonal_missing_half :
    unhalvedFirstKind 2 2 0 = 4 ∧ 2 * 2 = unhalvedFirstKind 2 2 0 := by
  exact ⟨rfl, rfl⟩

theorem offDiagonal_values_distinct : (2 : Int) ≠ unhalvedFirstKind 2 2 0 := by
  decide

/-! ### Exact index ranges and the 1916 signature -/

def mixedDeltaAt (i j : Nat) : Int := if i = j then 1 else 0

def spatialDeltaTrace : Int :=
  mixedDeltaAt 0 0 + mixedDeltaAt 1 1 + mixedDeltaAt 2 2

def spacetimeDeltaTrace : Int := spatialDeltaTrace + mixedDeltaAt 3 3

theorem spatial_delta_trace : spatialDeltaTrace = 3 := by
  rfl

theorem spacetime_delta_trace : spacetimeDeltaTrace = 4 := by
  rfl

/-- Coordinate differential ordered as `(x₁,x₂,x₃,x₄)`, with time fourth. -/
structure Differential4 where
  x1 : Int
  x2 : Int
  x3 : Int
  x4 : Int

/-- Einstein's 1916 (1): `-dX₁²-dX₂²-dX₃²+dX₄²` (signature `---+`). -/
def interval1916 (v : Differential4) : Int :=
  -v.x1 ^ 2 - v.x2 ^ 2 - v.x3 ^ 2 + v.x4 ^ 2

/-- The distinct overall-sign convention used in other historical layers. -/
def intervalPlusMinus (v : Differential4) : Int :=
  v.x1 ^ 2 + v.x2 ^ 2 + v.x3 ^ 2 - v.x4 ^ 2

def unitX1 : Differential4 := ⟨1, 0, 0, 0⟩
def unitX4 : Differential4 := ⟨0, 0, 0, 1⟩

theorem interval1916_spatial : interval1916 unitX1 = -1 := by
  rfl

theorem interval1916_time : interval1916 unitX4 = 1 := by
  rfl

theorem intervalPlusMinus_spatial : intervalPlusMinus unitX1 = 1 := by
  rfl

/-- Overall sign reversal is explicit, not silently identified with `---+`. -/
theorem intervalPlusMinus_time : intervalPlusMinus unitX4 = -1 := by
  rfl

#print axioms upperFirst_reindex_leftInverse
#print axioms lowerLowerUpper_reindex_leftInverse
#print axioms torsionFree_reindex_iff
#print axioms metricResidual_reindex
#print axioms torsionFreeNonmetric_torsionFree
#print axioms torsionFreeNonmetric_residual
#print axioms torsionFreeNonmetric_residual_100
#print axioms torsionFreeNonmetric_not_metricCompatible
#print axioms torsionedButMetric_torsion
#print axioms torsionedButMetric_not_torsionFree
#print axioms torsionedButMetric_metricCompatible
#print axioms torsionFree_does_not_imply_metricCompatible
#print axioms metricCompatible_does_not_imply_torsionFree
#print axioms offDiagonal_twice_first_kind
#print axioms offDiagonal_missing_half
#print axioms offDiagonal_values_distinct
#print axioms spatial_delta_trace
#print axioms spacetime_delta_trace
#print axioms interval1916_spatial
#print axioms interval1916_time
#print axioms intervalPlusMinus_spatial
#print axioms intervalPlusMinus_time

end PalomarEinstein.E12
