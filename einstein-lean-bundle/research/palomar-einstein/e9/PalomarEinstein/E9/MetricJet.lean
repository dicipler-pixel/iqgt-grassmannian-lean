import PalomarEinstein.E9.Historical.CurvatureExamples
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# A genuine `fderiv` jet for the two-dimensional fixture

This module closes one narrow gap in the coefficient-level presentation: the
second derivative table `toyH` is extracted from the explicit polynomial metric
`(x₀,x₁) ↦ dx₀² + (1+x₀²)dx₁²`.  First derivatives at the origin are computed
as well, so the zero Christoffel array is recovered from equation (21).

This is not an existence proof for normal coordinates, and no general metric
field or arbitrary coordinate-chart theorem is asserted.
-/

namespace PalomarEinstein.E9

open PalomarEinstein.E9.Historical

open scoped BigOperators

noncomputable section

/-- Coordinates for the explicit two-dimensional polynomial model. -/
abbrev ToyCoords := Fin 2 → ℝ

/-- Coordinate basis vector in the product chart. -/
def coordBasis (a : Fin 2) : ToyCoords := fun j => if j = a then 1 else 0

/-- A genuine Fréchet coordinate derivative in a finite product chart. -/
def coordDeriv (f : ToyCoords → ℝ) (x : ToyCoords) (a : Fin 2) : ℝ :=
  fderiv ℝ f x (coordBasis a)

/-- Iterated coordinate derivative: first `a`, then `b`. -/
def secondCoordDeriv (g : ToyCoords → Fin 2 → Fin 2 → ℝ)
    (x : ToyCoords) (a b i j : Fin 2) : ℝ :=
  coordDeriv (fun y => coordDeriv (fun z => g z i j) y a) x b

/-- The nontrivial metric component `1 + x₀²`. -/
def toyScalar (x : ToyCoords) : ℝ := 1 + (x 0)^2

/-- The explicit metric `dx₀² + (1+x₀²)dx₁²`. -/
def toyMetric (x : ToyCoords) (i j : Fin 2) : ℝ :=
  if i = 0 ∧ j = 0 then 1 else if i = 1 ∧ j = 1 then toyScalar x else 0

@[simp] theorem toyMetric_00 (x : ToyCoords) : toyMetric x 0 0 = 1 := by
  norm_num [toyMetric]

@[simp] theorem toyMetric_01 (x : ToyCoords) : toyMetric x 0 1 = 0 := by
  norm_num [toyMetric]

@[simp] theorem toyMetric_10 (x : ToyCoords) : toyMetric x 1 0 = 0 := by
  norm_num [toyMetric]

@[simp] theorem toyMetric_11 (x : ToyCoords) : toyMetric x 1 1 = toyScalar x := by
  norm_num [toyMetric]

/-- The polynomial metric is symmetric in its two covariant indices. -/
theorem toyMetric_symm (x : ToyCoords) (i j : Fin 2) :
    toyMetric x i j = toyMetric x j i := by
  fin_cases i <;> fin_cases j <;> simp

/-- At the selected normal point the covariant metric is exactly `delta`. -/
theorem toyMetric_zero_eq_delta (i j : Fin 2) : toyMetric 0 i j = delta i j := by
  fin_cases i <;> fin_cases j <;> norm_num [delta, toyScalar]

/-- The explicit two-by-two determinant is the positive scalar `1+x₀²`. -/
theorem toyMetric_det (x : ToyCoords) :
    toyMetric x 0 0 * toyMetric x 1 1 - toyMetric x 0 1 * toyMetric x 1 0 =
      toyScalar x := by
  simp

/-- The toy `log √det` argument above is everywhere strictly positive. -/
theorem toyMetric_det_pos (x : ToyCoords) :
    0 < toyMetric x 0 0 * toyMetric x 1 1 - toyMetric x 0 1 * toyMetric x 1 0 := by
  rw [toyMetric_det]
  unfold toyScalar
  positivity

/-- Derivative of the nontrivial scalar metric component. -/
theorem hasFDerivAt_toyScalar (x : ToyCoords) : HasFDerivAt toyScalar
    ((2 * x 0) • (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) 0)) x := by
  convert ((hasFDerivAt_apply (𝕜 := ℝ) 0 x).pow 2).const_add 1 using 1
  · rfl
  · ext v
    norm_num

/-- All first coordinate derivatives of the nontrivial metric component. -/
theorem coordDeriv_toyScalar (x : ToyCoords) (a : Fin 2) :
    coordDeriv toyScalar x a = if a = 0 then 2 * x 0 else 0 := by
  rw [coordDeriv, (hasFDerivAt_toyScalar x).fderiv]
  fin_cases a <;> norm_num [coordBasis]

/-- Constant metric components have zero coordinate derivative. -/
theorem coordDeriv_const (c : ℝ) (x : ToyCoords) (a : Fin 2) :
    coordDeriv (fun _ : ToyCoords => c) x a = 0 := by
  simp [coordDeriv]

/-- Every first metric derivative vanishes at the origin. -/
theorem coordDeriv_toyMetric_zero (a i j : Fin 2) :
    coordDeriv (fun z => toyMetric z i j) 0 a = 0 := by
  fin_cases i <;> fin_cases j
  · simp [coordDeriv_const]
  · simp [coordDeriv_const]
  · simp [coordDeriv_const]
  · change coordDeriv (fun z : ToyCoords => toyMetric z (1 : Fin 2) 1) 0 a = 0
    have hm : (fun z : ToyCoords => toyMetric z 1 1) = toyScalar := by
      funext z
      exact toyMetric_11 z
    rw [hm, coordDeriv_toyScalar]
    simp

/-- The second derivative of a constant metric component vanishes. -/
theorem secondCoordDeriv_toyMetric_const (x : ToyCoords) (a b : Fin 2)
    (i j : Fin 2) (c : ℝ) (h : ∀ z, toyMetric z i j = c) :
    secondCoordDeriv toyMetric x a b i j = 0 := by
  unfold secondCoordDeriv
  have hfun : (fun y => coordDeriv (fun z => toyMetric z i j) y a) =
      (fun _ : ToyCoords => (0 : ℝ)) := by
    funext y
    simp_rw [h]
    exact coordDeriv_const c y a
  rw [hfun]
  exact coordDeriv_const 0 x b

/-- First `a`, then `b`, for the nontrivial scalar component. -/
theorem secondCoordDeriv_toyScalar (x : ToyCoords) (a b : Fin 2) :
    coordDeriv (fun y => coordDeriv toyScalar y a) x b =
      if a = 0 ∧ b = 0 then 2 else 0 := by
  have hfun (a : Fin 2) : (fun y => coordDeriv toyScalar y a) =
      (fun y => if a = 0 then 2 * y 0 else 0) := by
    funext y
    exact coordDeriv_toyScalar y a
  rw [hfun]
  fin_cases a
  · simp only [Fin.isValue, Fin.zero_eta, ↓reduceIte]
    have hderiv (y : ToyCoords) : HasFDerivAt (fun z : ToyCoords => 2 * z 0)
        ((2 : ℝ) • (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) 0)) y :=
      (hasFDerivAt_apply (𝕜 := ℝ) 0 y).const_mul 2
    rw [coordDeriv, (hderiv x).fderiv]
    fin_cases b <;> norm_num [coordBasis]
  · simp only [Fin.isValue, Fin.mk_one]
    exact coordDeriv_const 0 x b

/-- The second derivative table of the explicit metric is exactly `toyH`. -/
theorem secondCoordDeriv_toyMetric (x : ToyCoords) (a b i j : Fin 2) :
    secondCoordDeriv toyMetric x a b i j = toyH a b i j := by
  fin_cases i <;> fin_cases j
  · change secondCoordDeriv toyMetric x a b (0 : Fin 2) 0 = toyH a b 0 0
    rw [secondCoordDeriv_toyMetric_const x a b 0 0 1 (fun z => toyMetric_00 z)]
    norm_num [toyH]
  · change secondCoordDeriv toyMetric x a b (0 : Fin 2) 1 = toyH a b 0 1
    rw [secondCoordDeriv_toyMetric_const x a b 0 1 0 (fun z => toyMetric_01 z)]
    norm_num [toyH]
  · change secondCoordDeriv toyMetric x a b (1 : Fin 2) 0 = toyH a b 1 0
    rw [secondCoordDeriv_toyMetric_const x a b 1 0 0 (fun z => toyMetric_10 z)]
    norm_num [toyH]
  · unfold secondCoordDeriv
    change coordDeriv (fun y => coordDeriv (fun z => toyMetric z (1 : Fin 2) 1) y a) x b =
      toyH a b 1 1
    have hm : (fun z : ToyCoords => toyMetric z 1 1) = toyScalar := by
      funext z
      exact toyMetric_11 z
    simp_rw [hm]
    rw [secondCoordDeriv_toyScalar]
    fin_cases a <;> fin_cases b <;> norm_num [toyH]

/-- Function-level form of the exact second-jet extraction. -/
theorem secondCoordDeriv_toyMetric_eq (x : ToyCoords) :
    secondCoordDeriv toyMetric x = toyH := by
  funext a b i j
  exact secondCoordDeriv_toyMetric x a b i j

/-- Symmetry of the extracted second coordinate derivatives. -/
theorem secondCoordDeriv_toyMetric_comm (x : ToyCoords) :
    ∀ a b i j, secondCoordDeriv toyMetric x a b i j =
      secondCoordDeriv toyMetric x b a i j := by
  intro a b i j
  rw [secondCoordDeriv_toyMetric, secondCoordDeriv_toyMetric]
  exact toyH_comm a b i j

/-- Metric-index symmetry of the extracted second coordinate derivatives. -/
theorem secondCoordDeriv_toyMetric_metric (x : ToyCoords) :
    ∀ a b i j, secondCoordDeriv toyMetric x a b i j =
      secondCoordDeriv toyMetric x a b j i := by
  intro a b i j
  rw [secondCoordDeriv_toyMetric, secondCoordDeriv_toyMetric]
  exact toyH_metric a b i j

/-- The first-kind Christoffel symbols computed from the actual metric jet
vanish at the origin. -/
theorem toyMetric_christoffelFirst_zero (μ ν σ : Fin 2) :
    christoffelFirst (fun τ i j => coordDeriv (fun z => toyMetric z i j) 0 τ)
      μ ν σ = 0 := by
  simp [christoffelFirst, coordDeriv_toyMetric_zero]

/-- Consequently the zero array `toyGamma` is the metric connection obtained
by raising equation (21) with the identity inverse at the origin. -/
theorem toyGamma_eq_metric_christoffel (μ ν ρ : Fin 2) :
    toyGamma μ ν ρ =
      ∑ α, delta ρ α * christoffelFirst
        (fun τ i j => coordDeriv (fun z => toyMetric z i j) 0 τ) μ ν α := by
  simp [toyGamma, toyMetric_christoffelFirst_zero]

/-- The retained coefficient `toyDGamma` is the raising of the newly extracted
analytic second jet. -/
theorem toyDGamma_eq_analytic_secondJet (μ σ ρ τ : Fin 2) :
    toyDGamma μ σ ρ τ =
      ∑ α, delta ρ α * secondChristoffel
        (secondCoordDeriv toyMetric 0) τ μ σ α := by
  unfold toyDGamma
  apply Finset.sum_congr rfl
  intro α _
  rw [secondCoordDeriv_toyMetric_eq]

/-- Analytic version of the retained lowering check. -/
theorem toy_lower_eq43_analytic :
    lower delta (eq43 toyGamma toyDGamma) 0 1 0 1 =
      normalRiemann (secondCoordDeriv toyMetric 0) 0 1 0 1 := by
  rw [lower_eq43_normal delta delta toyGamma toyDGamma
    (secondCoordDeriv toyMetric 0)]
  · intros
    rfl
  · intro μ σ ρ τ
    exact toyDGamma_eq_analytic_secondJet μ σ ρ τ
  · exact delta_inverse
  · exact secondCoordDeriv_toyMetric_comm 0
  · exact secondCoordDeriv_toyMetric_metric 0

/-- The genuinely differentiated metric has the same nonzero normal-point
component as the coefficient fixture. -/
theorem analytic_normalRiemann_0101 :
    normalRiemann (secondCoordDeriv toyMetric 0) 0 1 0 1 = -1 := by
  rw [secondCoordDeriv_toyMetric_eq]
  exact toy_normalRiemann_0101

/-- Its source-convention scalar trace at the origin is `2`. -/
theorem analytic_toy_scalar : scalar delta (normalRiemann (secondCoordDeriv toyMetric 0)) = 2 := by
  rw [secondCoordDeriv_toyMetric_eq]
  exact toy_scalar

end
end PalomarEinstein.E9
