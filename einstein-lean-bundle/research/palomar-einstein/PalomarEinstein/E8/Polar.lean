import PalomarEinstein.E8.TensorCore
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Mul

open scoped BigOperators
namespace PalomarEinstein.E8

open EinsteinSteps.E8

noncomputable section

def polarMetric : Coords 2 → Fin 2 → Fin 2 → ℝ :=
  fun x i j => if i = j then (if i = 0 then 1 else (x 0) ^ 2) else 0

def polarInvMetric : Coords 2 → Fin 2 → Fin 2 → ℝ :=
  fun x i j => if i = j then (if i = 0 then 1 else (x 0) ^ 2)⁻¹ else 0

lemma polar_radius_sq_deriv_zero (x : Coords 2) :
    coordDeriv (fun y : Coords 2 => y 0 ^ 2) x 0 = 2 * x 0 := by
  unfold coordDeriv
  have h := ((hasFDerivAt_apply (𝕜 := ℝ) (0 : Fin 2) x).pow 2)
  rw [h.fderiv]
  norm_num

lemma polar_radius_sq_deriv_one (x : Coords 2) :
    coordDeriv (fun y : Coords 2 => y 0 ^ 2) x 1 = 0 := by
  unfold coordDeriv
  have h := ((hasFDerivAt_apply (𝕜 := ℝ) (0 : Fin 2) x).pow 2)
  rw [h.fderiv]
  norm_num [ContinuousLinearMap.proj_apply]

lemma polar_inverse (x : Coords 2) (hr : x 0 ≠ 0) (i j : Fin 2) :
    ∑ k, polarInvMetric x i k * polarMetric x k j = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [polarMetric, polarInvMetric, hr]

lemma polar_first_011 (x : Coords 2) :
    christoffelFirst polarMetric x 0 1 1 = x 0 := by
  have h0 := polar_radius_sq_deriv_zero x
  have h1 := polar_radius_sq_deriv_one x
  norm_num [christoffelFirst, polarMetric, coordDeriv] at *
  rw [h0]
  ring

lemma polar_first_110 (x : Coords 2) :
    christoffelFirst polarMetric x 1 1 0 = -x 0 := by
  have h0 := polar_radius_sq_deriv_zero x
  have h1 := polar_radius_sq_deriv_one x
  norm_num [christoffelFirst, polarMetric, coordDeriv] at *
  rw [h0]
  ring

lemma polar_second_011 (x : Coords 2) (hr : x 0 ≠ 0) :
    christoffel polarMetric polarInvMetric x 0 1 1 = (x 0)⁻¹ := by
  rw [christoffel, Fin.sum_univ_two]
  norm_num [polarInvMetric, polar_first_011]
  field_simp

lemma polar_second_110 (x : Coords 2) :
    christoffel polarMetric polarInvMetric x 1 1 0 = -x 0 := by
  rw [christoffel, Fin.sum_univ_two]
  norm_num [polarInvMetric, polar_first_110]

lemma polar_first_010 (x : Coords 2) :
    christoffelFirst polarMetric x 0 1 0 = 0 := by
  have h0 := polar_radius_sq_deriv_zero x
  have h1 := polar_radius_sq_deriv_one x
  norm_num [christoffelFirst, polarMetric, coordDeriv] at *

lemma polarMetric_symmetric (x : Coords 2) (i j : Fin 2) :
    polarMetric x i j = polarMetric x j i := by
  fin_cases i <;> fin_cases j <;> simp [polarMetric]

lemma polarInvMetric_symmetric (x : Coords 2) (i j : Fin 2) :
    polarInvMetric x i j = polarInvMetric x j i := by
  fin_cases i <;> fin_cases j <;> simp [polarInvMetric]

lemma polar_covariant_metric_eq_zero (x : Coords 2) (hr : x 0 ≠ 0)
    (μ ν σ : Fin 2) :
    covariant02 (christoffel polarMetric polarInvMetric) polarMetric x μ ν σ = 0 := by
  exact covariant_metric_eq_zero_at polarMetric polarInvMetric x
    polarMetric_symmetric (polarInvMetric_symmetric x) (polar_inverse x hr) μ ν σ

lemma polar_wrong_raising (x : Coords 2) :
    christoffel polarMetric polarMetric x 0 1 1 = (x 0) ^ 3 := by
  rw [christoffel, Fin.sum_univ_two]
  norm_num [polarMetric, polar_first_010, polar_first_011]
  ring


end
end PalomarEinstein.E8
