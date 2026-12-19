import PalomarEinstein.E8.Historical.TensorCore
import Mathlib.Data.Matrix.Mul
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Add

open scoped BigOperators Matrix

namespace PalomarEinstein.E8

open EinsteinSteps.E8

noncomputable section

/-- Algebraic inverse-jet lemma underlying covariant constancy of the inverse metric. -/
private lemma inverse_metric_matrix {n : ℕ}
    (C G H dG dH : Matrix (Fin n) (Fin n) ℝ)
    (hG : G.transpose = G) (hH : H.transpose = H)
    (hleft : H * G = 1)
    (hdinv : dH * G + H * dG = 0)
    (hmetric : dG = C * G + (C * G).transpose) :
    dH + C.transpose * H + (C.transpose * H).transpose = 0 := by
  have hright : G * H = 1 := by
    rw [← hG, ← hH, ← Matrix.transpose_mul, hleft]
    exact Matrix.transpose_one
  have hzero : (dH * G + H * dG) * H = 0 := by
    rw [hdinv]
    simp
  have hexpand : (dH * G + H * dG) * H = dH * (G * H) + H * dG * H := by
    noncomm_ring
  rw [hright, mul_one] at hexpand
  have hdH : dH = -(H * dG * H) := by
    rw [hexpand] at hzero
    exact eq_neg_of_add_eq_zero_left hzero
  rw [hdH, hmetric]
  simp only [Matrix.transpose_mul, Matrix.transpose_transpose,
    hG, hH]
  calc
    -(H * (C * G + G * C.transpose) * H) + C.transpose * H +
        (H * C) = 0 := by
      have heq : -(H * (C * G + G * C.transpose) * H) =
          -(H * C * (G * H)) - ((H * G) * C.transpose * H) := by
        noncomm_ring
      rw [heq, hright, hleft]
      simp


/-- Differentiating `h * g = I` with the genuine Fréchet product and sum rules. -/
lemma coordDeriv_inverse_contract {n : ℕ}
    (g h : Coords n → Fin n → Fin n → ℝ) (x : Coords n)
    (hgdiff : ∀ i j, DifferentiableAt ℝ (fun y => g y i j) x)
    (hhdiff : ∀ i j, DifferentiableAt ℝ (fun y => h y i j) x)
    (hinv : ∀ y α ν, ∑ τ, h y α τ * g y τ ν = if α = ν then 1 else 0)
    (α ν σ : Fin n) :
    (∑ τ, (coordDeriv (fun y => h y α τ) x σ * g x τ ν +
      h x α τ * coordDeriv (fun y => g y τ ν) x σ)) = 0 := by
  let v : Coords n := fun j => if j = σ then 1 else 0
  have hfun : (fun y => ∑ τ, h y α τ * g y τ ν) =
      (fun _ : Coords n => if α = ν then 1 else 0) := by
    funext y
    exact hinv y α ν
  have hzero : fderiv ℝ (fun y => ∑ τ, h y α τ * g y τ ν) x v = 0 := by
    rw [hfun, fderiv_const_apply]
    rfl
  rw [fderiv_fun_sum] at hzero
  · simp_rw [fderiv_fun_mul (hhdiff _ _) (hgdiff _ _)] at hzero
    simpa only [v, coordDeriv, FunLike.coe_sum, Finset.sum_apply, add_apply,
      smul_apply, smul_eq_mul, mul_comm, add_comm] using hzero
  · intro τ _
    exact (hhdiff α τ).mul (hgdiff τ ν)

/-- Covariant derivative of a contravariant second-rank tensor, in the same
component convention as `covariant02`. -/
def covariant20 {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (A : Coords n → Fin n → Fin n → ℝ) (x : Coords n) (μ ν σ : Fin n) : ℝ :=
  coordDeriv (fun y => A y μ ν) x σ +
    (∑ τ, Γ x τ σ μ * A x τ ν) +
    (∑ τ, Γ x τ σ ν * A x μ τ)

theorem covariant_inverse_eq_zero {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g h : Coords n → Fin n → Fin n → ℝ) (x : Coords n)
    (hg : ∀ i j, g x i j = g x j i)
    (hh : ∀ i j, h x i j = h x j i)
    (hΓ : ∀ μ ν τ, Γ x μ ν τ = Γ x ν μ τ)
    (hmetric : ∀ μ ν σ, covariant02 Γ g x μ ν σ = 0)
    (hinv : ∀ y α ν, ∑ τ, h y α τ * g y τ ν = if α = ν then 1 else 0)
    (hgdiff : ∀ i j, DifferentiableAt ℝ (fun y => g y i j) x)
    (hhdiff : ∀ i j, DifferentiableAt ℝ (fun y => h y i j) x)
    (μ ν σ : Fin n) :
    covariant20 Γ h x μ ν σ = 0 := by
  let C : Matrix (Fin n) (Fin n) ℝ := fun ρ τ => Γ x σ ρ τ
  let G : Matrix (Fin n) (Fin n) ℝ := fun ρ τ => g x ρ τ
  let H : Matrix (Fin n) (Fin n) ℝ := fun ρ τ => h x ρ τ
  let dG : Matrix (Fin n) (Fin n) ℝ := fun ρ τ => coordDeriv (fun y => g y ρ τ) x σ
  let dH : Matrix (Fin n) (Fin n) ℝ := fun ρ τ => coordDeriv (fun y => h y ρ τ) x σ
  have hG : G.transpose = G := by
    ext ρ τ
    exact hg τ ρ
  have hH : H.transpose = H := by
    ext ρ τ
    exact hh τ ρ
  have hleft : H * G = 1 := by
    ext ρ τ
    change (∑ κ, h x ρ κ * g x κ τ) = if ρ = τ then 1 else 0
    exact hinv x ρ τ
  have hmetricM : dG = C * G + (C * G).transpose := by
    ext ρ τ
    have hm := hmetric ρ τ σ
    unfold covariant02 at hm
    have hs : (∑ κ, Γ x σ τ κ * g x κ ρ) = ∑ κ, Γ x σ τ κ * g x ρ κ := by
      apply Finset.sum_congr rfl
      intro κ _
      rw [hg ρ κ]
    change coordDeriv (fun y => g y ρ τ) x σ =
      (∑ κ, Γ x σ ρ κ * g x κ τ) + ∑ κ, Γ x σ τ κ * g x κ ρ
    rw [hs]
    linear_combination hm
  have hdinvM : dH * G + H * dG = 0 := by
    ext ρ τ
    change (∑ κ, coordDeriv (fun y => h y ρ κ) x σ * g x κ τ) +
      (∑ κ, h x ρ κ * coordDeriv (fun y => g y κ τ) x σ) = 0
    rw [← Finset.sum_add_distrib]
    exact coordDeriv_inverse_contract g h x hgdiff hhdiff hinv ρ τ σ
  have hmain := inverse_metric_matrix C G H dG dH hG hH hleft hdinvM hmetricM
  have hc := congrFun (congrFun hmain μ) ν
  have hfirst : (∑ τ, Γ x τ σ μ * h x τ ν) = (C.transpose * H) μ ν := by
    change (∑ τ, Γ x τ σ μ * h x τ ν) = ∑ τ, Γ x σ τ μ * h x τ ν
    apply Finset.sum_congr rfl
    intro τ _
    rw [hΓ τ σ μ]
  have hsecond : (∑ τ, Γ x τ σ ν * h x μ τ) =
      (C.transpose * H).transpose μ ν := by
    change (∑ τ, Γ x τ σ ν * h x μ τ) = ∑ τ, Γ x σ τ ν * h x τ μ
    apply Finset.sum_congr rfl
    intro τ _
    rw [hΓ τ σ ν, hh τ μ]
  change dH μ ν + (∑ τ, Γ x τ σ μ * h x τ ν) +
    (∑ τ, Γ x τ σ ν * h x μ τ) = 0
  rw [hfirst, hsecond]
  change dH μ ν + (C.transpose * H) μ ν + (C.transpose * H).transpose μ ν = 0 at hc
  exact hc

/-- In particular, the Christoffel connection makes the inverse metric parallel. -/
theorem christoffel_covariant_inverse_eq_zero {n : ℕ}
    (g h : Coords n → Fin n → Fin n → ℝ) (x : Coords n)
    (hg : ∀ y i j, g y i j = g y j i)
    (hh : ∀ y i j, h y i j = h y j i)
    (hinv : ∀ y α ν, ∑ τ, h y α τ * g y τ ν = if α = ν then 1 else 0)
    (hgdiff : ∀ i j, DifferentiableAt ℝ (fun y => g y i j) x)
    (hhdiff : ∀ i j, DifferentiableAt ℝ (fun y => h y i j) x)
    (μ ν σ : Fin n) :
    covariant20 (christoffel g h) h x μ ν σ = 0 := by
  apply covariant_inverse_eq_zero (christoffel g h) g h x (hg x) (hh x)
    (fun μ ν τ => christoffel_lower_symmetric g h hg x μ ν τ)
    (fun μ ν σ => covariant_metric_eq_zero g h hg hh hinv x μ ν σ)
    hinv hgdiff hhdiff μ ν σ


end
end PalomarEinstein.E8
