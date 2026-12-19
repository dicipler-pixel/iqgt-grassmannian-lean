import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# A concrete off-diagonal factor-two fixture

This is a genuine finite-coordinate `fderiv` calculation for the Riemannian
metric `g(x,y) = [[1,2x],[2x,1]]`.  Invertibility is assumed only through the
explicit nonvanishing determinant `1 - 4*x^2 ≠ 0`; positive-definiteness is not
silently inferred from that algebraic hypothesis.  On the stronger domain
`|2*x| < 1`, the leading minors make it positive definite.

The main values are `Γ^0_00 = -4*x/(1-4*x^2)` and
`Γ^1_00 = 2/(1-4*x^2)`.  Omitting the `1/2` in the first-kind bracket doubles
both values.  No arbitrary-dimensional manifold assertion is made.
-/

namespace PalomarEinstein.E12.OffDiagonal

open scoped BigOperators

noncomputable section

abbrev Point := Fin 2 → ℝ

/-- Coordinate direction used in `coordDeriv`. -/
def direction (i : Fin 2) : Point := fun j => if j = i then 1 else 0

/-- The genuine coordinate derivative, not a supplied array of derivatives. -/
def coordDeriv (f : Point → ℝ) (x : Point) (i : Fin 2) : ℝ :=
  fderiv ℝ f x (direction i)

/-- `g(x,y) = [[1,2*x],[2*x,1]]`. -/
def metric (x : Point) : Matrix (Fin 2) (Fin 2) ℝ
  | 0, 0 => 1
  | 0, 1 => 2 * x 0
  | 1, 0 => 2 * x 0
  | 1, 1 => 1

def det (x : Point) : ℝ := 1 - 4 * (x 0) ^ 2

/-- The explicit inverse, valid when `det x ≠ 0`. -/
def inverse (x : Point) : Matrix (Fin 2) (Fin 2) ℝ
  | 0, 0 => 1 / det x
  | 0, 1 => -(2 * x 0) / det x
  | 1, 0 => -(2 * x 0) / det x
  | 1, 1 => 1 / det x

lemma hasFDerivAt_metric_00 (x : Point) :
    HasFDerivAt (fun y => metric y 0 0) (0 : Point →L[ℝ] ℝ) x := by
  simpa [metric] using (hasFDerivAt_const (𝕜 := ℝ) (x := x) (c := (1 : ℝ)))

lemma hasFDerivAt_metric_11 (x : Point) :
    HasFDerivAt (fun y => metric y 1 1) (0 : Point →L[ℝ] ℝ) x := by
  simpa [metric] using (hasFDerivAt_const (𝕜 := ℝ) (x := x) (c := (1 : ℝ)))

lemma hasFDerivAt_metric_01 (x : Point) :
    HasFDerivAt (fun y => metric y 0 1)
      ((2 : ℝ) • ContinuousLinearMap.proj (R := ℝ)
        (φ := fun _ : Fin 2 => ℝ) 0) x := by
  simpa [metric] using
    (hasFDerivAt_apply (𝕜 := ℝ) (0 : Fin 2) x).const_mul (2 : ℝ)

lemma hasFDerivAt_metric_10 (x : Point) :
    HasFDerivAt (fun y => metric y 1 0)
      ((2 : ℝ) • ContinuousLinearMap.proj (R := ℝ)
        (φ := fun _ : Fin 2 => ℝ) 0) x := by
  simpa [metric] using
    (hasFDerivAt_apply (𝕜 := ℝ) (0 : Fin 2) x).const_mul (2 : ℝ)

lemma coordDeriv_metric_00 (x : Point) (k : Fin 2) :
    coordDeriv (fun y => metric y 0 0) x k = 0 := by
  unfold coordDeriv
  rw [(hasFDerivAt_metric_00 x).fderiv]
  rfl

lemma coordDeriv_metric_11 (x : Point) (k : Fin 2) :
    coordDeriv (fun y => metric y 1 1) x k = 0 := by
  unfold coordDeriv
  rw [(hasFDerivAt_metric_11 x).fderiv]
  rfl

lemma coordDeriv_metric_01 (x : Point) (k : Fin 2) :
    coordDeriv (fun y => metric y 0 1) x k = if k = 0 then 2 else 0 := by
  unfold coordDeriv
  rw [(hasFDerivAt_metric_01 x).fderiv]
  by_cases hk : k = 0 <;> simp [direction, hk, eq_comm]

lemma coordDeriv_metric_10 (x : Point) (k : Fin 2) :
    coordDeriv (fun y => metric y 1 0) x k = if k = 0 then 2 else 0 := by
  unfold coordDeriv
  rw [(hasFDerivAt_metric_10 x).fderiv]
  by_cases hk : k = 0 <;> simp [direction, hk, eq_comm]

/-- All eight metric-derivative components extracted from `fderiv`. -/
def metricDeriv (x : Point) (rho mu nu : Fin 2) : ℝ :=
  coordDeriv (fun y => metric y mu nu) x rho

lemma metricDeriv_eq (x : Point) (rho mu nu : Fin 2) :
    metricDeriv x rho mu nu =
      if (mu = 0 ∧ nu = 1) ∨ (mu = 1 ∧ nu = 0) then
        (if rho = 0 then 2 else 0) else 0 := by
  fin_cases rho <;> fin_cases mu <;> fin_cases nu <;>
    simp [metricDeriv, coordDeriv_metric_00, coordDeriv_metric_11,
      coordDeriv_metric_01, coordDeriv_metric_10]

/-- Einstein's (21), specialized to this metric. -/
noncomputable def firstKind (x : Point) (mu nu sigma : Fin 2) : ℝ :=
  (1 / 2 : ℝ) *
    (metricDeriv x mu nu sigma + metricDeriv x nu mu sigma -
      metricDeriv x sigma mu nu)

/-- The same formula with Einstein's `1/2` omitted, retained only as a negative
normalization control. -/
def unhalvedFirstKind (x : Point) (mu nu sigma : Fin 2) : ℝ :=
  metricDeriv x mu nu sigma + metricDeriv x nu mu sigma -
    metricDeriv x sigma mu nu

/-- Einstein's (23): the inverse raises the last first-kind index. -/
def secondKind (x : Point) (mu nu tau : Fin 2) : ℝ :=
  ∑ sigma, inverse x tau sigma * firstKind x mu nu sigma

/-- The deliberately unhalved second-kind analogue. -/
def unhalvedSecondKind (x : Point) (mu nu tau : Fin 2) : ℝ :=
  ∑ sigma, inverse x tau sigma * unhalvedFirstKind x mu nu sigma

lemma firstKind_001 (x : Point) : firstKind x 0 0 1 = 2 := by
  norm_num [firstKind, metricDeriv_eq]

lemma unhalvedFirstKind_001 (x : Point) : unhalvedFirstKind x 0 0 1 = 4 := by
  norm_num [unhalvedFirstKind, metricDeriv_eq]

lemma firstKind_001_eq_half_unhalved (x : Point) :
    firstKind x 0 0 1 = (1 / 2 : ℝ) * unhalvedFirstKind x 0 0 1 := by
  rw [firstKind_001, unhalvedFirstKind_001]
  norm_num

theorem inverse_mul_metric (x : Point) (hd : det x ≠ 0) :
    inverse x * metric x = 1 := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  have hd'' : 1 - (x 0) ^ 2 * 4 ≠ 0 := by
    rw [mul_comm ((x 0) ^ 2) 4]
    exact hd'
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [inverse, metric, det, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (try field_simp [hd'']) <;> ring

theorem metric_mul_inverse (x : Point) (hd : det x ≠ 0) :
    metric x * inverse x = 1 := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  have hd'' : 1 - (x 0) ^ 2 * 4 ≠ 0 := by
    rw [mul_comm ((x 0) ^ 2) 4]
    exact hd'
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [inverse, metric, det, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (try field_simp [hd'']) <;> ring

lemma secondKind_000 (x : Point) (hd : det x ≠ 0) :
    secondKind x 0 0 0 = -(4 * x 0) / det x := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  simp [secondKind, firstKind, inverse, metricDeriv_eq, Fin.sum_univ_two]
  field_simp [hd']
  ring

lemma secondKind_100 (x : Point) (hd : det x ≠ 0) :
    secondKind x 0 0 1 = 2 / det x := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  simp [secondKind, firstKind, inverse, metricDeriv_eq, Fin.sum_univ_two]
  field_simp [hd']
  ring

/-- A single exhaustive coefficient theorem, avoiding an incomplete list of
public component lemmas. -/
theorem secondKind_eq (x : Point) (hd : det x ≠ 0) (mu nu tau : Fin 2) :
    secondKind x mu nu tau =
      if mu = 0 ∧ nu = 0 ∧ tau = 0 then -(4 * x 0) / det x
      else if mu = 0 ∧ nu = 0 ∧ tau = 1 then 2 / det x
      else 0 := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  fin_cases mu <;> fin_cases nu <;> fin_cases tau <;>
    simp [secondKind, firstKind, inverse, metricDeriv_eq, Fin.sum_univ_two,
      det] <;>
    (try field_simp [hd']) <;> ring

lemma unhalvedSecondKind_000 (x : Point) (hd : det x ≠ 0) :
    unhalvedSecondKind x 0 0 0 = -(8 * x 0) / det x := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  simp [unhalvedSecondKind, unhalvedFirstKind, inverse, metricDeriv_eq,
    Fin.sum_univ_two]
  field_simp [hd']
  ring

lemma unhalvedSecondKind_100 (x : Point) (hd : det x ≠ 0) :
    unhalvedSecondKind x 0 0 1 = 4 / det x := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  simp [unhalvedSecondKind, unhalvedFirstKind, inverse, metricDeriv_eq,
    Fin.sum_univ_two]
  field_simp [hd']
  ring

/-- At the origin the inverse is the identity, so the factor-two discrepancy
cannot be blamed on a hidden inverse-matrix factor. -/
theorem origin_secondKind :
    secondKind (fun _ => 0) 0 0 1 = 2 ∧
      unhalvedSecondKind (fun _ => 0) 0 0 1 = 4 := by
  have hd : det (fun _ => 0) ≠ 0 := by norm_num [det]
  rw [secondKind_100 _ hd, unhalvedSecondKind_100 _ hd]
  norm_num [det]

/-- Einstein's (27) specialized to this finite metric. -/
def metricResidual (x : Point) (sigma mu nu : Fin 2) : ℝ :=
  metricDeriv x sigma mu nu -
    (∑ tau, secondKind x sigma mu tau * metric x tau nu) -
    (∑ tau, secondKind x sigma nu tau * metric x mu tau)

/-- All eight covariant-metric residuals vanish for the correctly halved
formula, with only the explicit nondegeneracy hypothesis. -/
theorem metricResidual_eq_zero (x : Point) (hd : det x ≠ 0)
    (sigma mu nu : Fin 2) : metricResidual x sigma mu nu = 0 := by
  have hd' : 1 - 4 * (x 0) ^ 2 ≠ 0 := by simpa [det] using hd
  fin_cases sigma <;> fin_cases mu <;> fin_cases nu <;>
    simp [metricResidual, metricDeriv_eq, metric, Fin.sum_univ_two,
      secondKind_eq _ hd, det] <;>
    (try field_simp [hd']) <;> ring

/-- On `|2*x|<1`, both Sylvester leading minors are positive. -/
theorem positive_definite_minors {a : ℝ} (ha : |2 * a| < 1) :
    0 < 1 ∧ 0 < 1 - 4 * a ^ 2 := by
  have hs : (2 * a) ^ 2 < 1 := (sq_lt_one_iff_abs_lt_one (2 * a)).2 ha
  constructor
  · norm_num
  · nlinarith

#print axioms hasFDerivAt_metric_00
#print axioms hasFDerivAt_metric_11
#print axioms hasFDerivAt_metric_01
#print axioms hasFDerivAt_metric_10
#print axioms coordDeriv_metric_00
#print axioms coordDeriv_metric_11
#print axioms coordDeriv_metric_01
#print axioms coordDeriv_metric_10
#print axioms metricDeriv_eq
#print axioms firstKind_001
#print axioms unhalvedFirstKind_001
#print axioms firstKind_001_eq_half_unhalved
#print axioms inverse_mul_metric
#print axioms metric_mul_inverse
#print axioms secondKind_000
#print axioms secondKind_100
#print axioms secondKind_eq
#print axioms unhalvedSecondKind_000
#print axioms unhalvedSecondKind_100
#print axioms origin_secondKind
#print axioms metricResidual_eq_zero
#print axioms positive_definite_minors

end
end PalomarEinstein.E12.OffDiagonal
