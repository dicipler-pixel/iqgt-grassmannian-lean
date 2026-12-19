import PalomarEinstein.E8.Historical.TensorCore

open scoped BigOperators

namespace PalomarEinstein.E8

open EinsteinSteps.E8

noncomputable section

private lemma contract_of_inverse_transpose_at {n : ℕ}
    (A B : Fin n → Fin n → ℝ) (C : Fin n → ℝ)
    (hinv : ∀ α ν, ∑ τ, A τ α * B τ ν = if α = ν then 1 else 0) (ν : Fin n) :
    (∑ τ, (∑ α, A τ α * C α) * B τ ν) = C ν := by
  classical
  calc
    (∑ τ, (∑ α, A τ α * C α) * B τ ν) =
        ∑ τ, ∑ α, (A τ α * C α) * B τ ν := by
      apply Finset.sum_congr rfl
      intro τ _
      rw [Finset.sum_mul]
    _ = ∑ α, ∑ τ, (A τ α * C α) * B τ ν := Finset.sum_comm
    _ = ∑ α, ∑ τ, C α * (A τ α * B τ ν) := by
      apply Finset.sum_congr rfl
      intro α _
      apply Finset.sum_congr rfl
      intro τ _
      ring
    _ = ∑ α, C α * (∑ τ, A τ α * B τ ν) := by
      simp only [Finset.mul_sum]
    _ = ∑ α, C α * (if α = ν then 1 else 0) := by
      apply Finset.sum_congr rfl
      intro α _
      rw [hinv]
    _ = C ν := by simp

/-- The lowering/right-inverse identity needs the inverse only at the selected point. -/
theorem christoffel_mul_metric_at {n : ℕ}
    (g h : Coords n → Fin n → Fin n → ℝ) (x : Coords n)
    (hh : ∀ τ σ, h x τ σ = h x σ τ)
    (hinv : ∀ α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (μ ν σ : Fin n) :
    (∑ τ, christoffel g h x μ ν τ * g x τ σ) = christoffelFirst g x μ ν σ := by
  apply contract_of_inverse_transpose_at
  intro α ν'
  rw [← hinv α ν']
  apply Finset.sum_congr rfl
  intro τ _
  rw [hh τ α]

/-- The transposed metric factor at one point; unlike the global retained theorem,
this is directly applicable on a nondegenerate coordinate domain. -/
theorem christoffel_mul_metric_right_at {n : ℕ}
    (g h : Coords n → Fin n → Fin n → ℝ) (x : Coords n)
    (hg : ∀ i j, g x i j = g x j i)
    (hh : ∀ τ σ, h x τ σ = h x σ τ)
    (hinv : ∀ α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (μ ν σ : Fin n) :
    (∑ τ, christoffel g h x μ ν τ * g x σ τ) = christoffelFirst g x μ ν σ := by
  calc
    (∑ τ, christoffel g h x μ ν τ * g x σ τ) =
        ∑ τ, christoffel g h x μ ν τ * g x τ σ := by
      apply Finset.sum_congr rfl
      intro τ _
      rw [hg σ τ]
    _ = christoffelFirst g x μ ν σ := christoffel_mul_metric_at g h x hh hinv μ ν σ

/-- Metricity with the inverse hypotheses localized at the selected point.
The metric itself remains symmetric as a function: pointwise symmetry alone
would not imply symmetry of its coordinate derivatives. No differentiability
is asserted; the statement uses selected values of `fderiv`. -/
theorem covariant_metric_eq_zero_at {n : ℕ}
    (g h : Coords n → Fin n → Fin n → ℝ) (x : Coords n)
    (hg : ∀ y i j, g y i j = g y j i)
    (hh : ∀ i j, h x i j = h x j i)
    (hinv : ∀ α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (μ ν σ : Fin n) :
    covariant02 (christoffel g h) g x μ ν σ = 0 := by
  unfold covariant02
  rw [christoffel_mul_metric_at g h x hh hinv,
    christoffel_mul_metric_right_at g h x (hg x) hh hinv]
  unfold christoffelFirst
  rw [← coordDeriv_metric_symm g hg x μ ν σ]
  ring


end
end PalomarEinstein.E8
