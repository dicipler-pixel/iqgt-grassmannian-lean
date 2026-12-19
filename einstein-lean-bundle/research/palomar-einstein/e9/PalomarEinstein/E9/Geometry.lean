import PalomarEinstein.E9.Historical.Curvature
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith

/-!
# Geometric consequences of the finite curvature conventions

These results concern finite component arrays.  They do not assert coordinate
transformation laws or existence of normal coordinates.  The two-dimensional
trace formula is included because its sign fixes the relationship between the
source convention and a Gaussian-curvature computation.
-/

namespace PalomarEinstein.E9

open PalomarEinstein.E9.Historical

open scoped BigOperators

universe u

variable {ι : Type u} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
/-- Lowering preserves antisymmetry in the final pair. -/
theorem lower_antisymm_last (g : ι → ι → ℝ) (B : ι → ι → ι → ι → ℝ)
    (hB : ∀ ρ μ σ τ, B ρ μ σ τ = -B ρ μ τ σ) (lam μ σ τ : ι) :
    lower g B lam μ σ τ = -lower g B lam μ τ σ := by
  unfold lower
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro ρ _
  rw [hB]
  ring

omit [DecidableEq ι] in
/-- The algebraic first Bianchi identity remains valid after lowering. -/
theorem lower_first_bianchi (g : ι → ι → ℝ) (Γ : ι → ι → ι → ℝ)
    (dΓ : ι → ι → ι → ι → ℝ)
    (hΓ : ∀ μ σ ρ, Γ μ σ ρ = Γ σ μ ρ)
    (hdΓ : ∀ μ σ ρ τ, dΓ μ σ ρ τ = dΓ σ μ ρ τ) (lam μ σ τ : ι) :
    lower g (eq43 Γ dΓ) lam μ σ τ + lower g (eq43 Γ dΓ) lam σ τ μ +
      lower g (eq43 Γ dΓ) lam τ μ σ = 0 := by
  unfold lower
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro ρ _
  calc
    g lam ρ * eq43 Γ dΓ ρ μ σ τ + g lam ρ * eq43 Γ dΓ ρ σ τ μ +
        g lam ρ * eq43 Γ dΓ ρ τ μ σ =
        g lam ρ * (eq43 Γ dΓ ρ μ σ τ + eq43 Γ dΓ ρ σ τ μ +
          eq43 Γ dΓ ρ τ μ σ) := by ring
    _ = 0 := by rw [eq43_first_bianchi Γ dΓ hΓ hdΓ]; ring

/-- In two dimensions, with the identity inverse metric, the source-convention
scalar trace is `-2 * R 0 1 0 1`.  Only the two antisymmetries are needed for
the contraction; pair symmetry is not an additional hypothesis. -/
theorem scalar_delta_two_dim (R : Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ)
    (hfirst : ∀ l m s t, R l m s t = -R m l s t)
    (hlast : ∀ l m s t, R l m s t = -R l m t s) :
    scalar delta R = -2 * R 0 1 0 1 := by
  have hf (l s t : Fin 2) : R l l s t = 0 := by
    linarith [hfirst l l s t]
  have hl (l m s : Fin 2) : R l m s s = 0 := by
    linarith [hlast l m s s]
  have h₁ : R 1 0 0 1 = -R 0 1 0 1 := by
    linarith [hfirst 0 1 0 1]
  have h₂ : R 0 1 1 0 = -R 0 1 0 1 := by
    linarith [hlast 0 1 0 1]
  norm_num [scalar, ricci, delta, Fin.sum_univ_two, hf, hl, h₁, h₂]
  ring

end PalomarEinstein.E9
