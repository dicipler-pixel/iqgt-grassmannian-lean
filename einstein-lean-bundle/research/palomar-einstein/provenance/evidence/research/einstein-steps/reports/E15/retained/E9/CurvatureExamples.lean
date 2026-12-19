import Curvature
import Mathlib.Algebra.BigOperators.Fin

/-!
# An independent two-dimensional normalization example

At the origin of coordinates `(x₀,x₁)`, consider metric derivative data
`g₀₀ = 1`, `g₁₁ = 1 + x₀²`, `g₀₁ = 0`.  Only the second derivative
`∂₀²g₁₁ = 2` survives at the origin, and all first-kind Christoffel symbols
vanish there.  The example is intentionally indefinite-signature agnostic:
it tests the index and sign conventions of equations (43) and (44).
-/

namespace EinsteinSteps.Curvature

open scoped BigOperators

/-- Kronecker delta. -/
def delta {ι : Type*} [DecidableEq ι] (i j : ι) : ℝ :=
  if i = j then 1 else 0

/-- The only nonzero second metric derivative at the sample point. -/
noncomputable def toyH : Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ :=
  fun a b i j => if a = 0 ∧ b = 0 ∧ i = 1 ∧ j = 1 then 2 else 0

/-- The Levi-Civita connection vanishes at the sample point. -/
def toyGamma : Fin 2 → Fin 2 → Fin 2 → ℝ :=
  fun _ _ _ => 0

/-- Differentiated mixed Christoffel symbols, obtained by raising
`secondChristoffel toyH` with the inverse metric `delta`. -/
noncomputable def toyDGamma : Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ :=
  fun μ σ ρ τ => ∑ α, delta ρ α * secondChristoffel toyH τ μ σ α

/-- First logarithmic determinant derivatives vanish at the sample point. -/
def toyL : Fin 2 → ℝ := fun _ => 0

/-- The sole nonzero second derivative of `log √(det g)` at the sample point. -/
def toyQ : Fin 2 → Fin 2 → ℝ :=
  fun μ ν => if μ = 0 ∧ ν = 0 then 1 else 0

theorem toyH_comm : ∀ a b i j, toyH a b i j = toyH b a i j := by
  intro a b i j
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    norm_num [toyH]

theorem toyH_metric : ∀ a b i j, toyH a b i j = toyH a b j i := by
  intro a b i j
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    norm_num [toyH]

theorem delta_inverse (lam α : Fin 2) :
    (∑ ρ, delta lam ρ * delta ρ α) = if lam = α then 1 else 0 := by
  fin_cases lam <;> fin_cases α <;> norm_num [delta, Fin.sum_univ_two]

/-- Direct computation of the mixed (43) component `B⁰_{101}`. -/
theorem toy_eq43_B0101 : eq43 toyGamma toyDGamma 0 1 0 1 = -1 := by
  norm_num [eq43, toyGamma, toyDGamma, secondChristoffel, toyH, delta,
    Fin.sum_univ_two]

/-- Direct computation of the source-convention Ricci components. -/
theorem toy_contract43_00 : contract43 toyGamma toyDGamma 0 0 = 1 := by
  norm_num [contract43, eq43, toyGamma, toyDGamma, secondChristoffel, toyH,
    delta, Fin.sum_univ_two]

/-- The general raise/trace theorem also returns the direct (44) contraction. -/
theorem toy_ricci_lower_eq43_00 :
    ricci delta (lower delta (eq43 toyGamma toyDGamma)) 0 0 = 1 := by
  rw [ricci_lower_eq43 delta delta toyGamma toyDGamma delta_inverse]
  exact toy_contract43_00

theorem toy_contract43_11 : contract43 toyGamma toyDGamma 1 1 = 1 := by
  norm_num [contract43, eq43, toyGamma, toyDGamma, secondChristoffel, toyH,
    delta, Fin.sum_univ_two]

theorem toy_contract43_01 : contract43 toyGamma toyDGamma 0 1 = 0 := by
  norm_num [contract43, eq43, toyGamma, toyDGamma, secondChristoffel, toyH,
    delta, Fin.sum_univ_two]

/-- Lowering the same (43) component with `g₀₀ = 1` gives `R₀₁₀₁ = -1`. -/
theorem toy_normalRiemann_0101 : normalRiemann toyH 0 1 0 1 = -1 := by
  norm_num [normalRiemann, toyH]

theorem toy_ricci_00 : ricci delta (normalRiemann toyH) 0 0 = 1 := by
  norm_num [ricci, delta, normalRiemann, toyH, Fin.sum_univ_two]

theorem toy_ricci_11 : ricci delta (normalRiemann toyH) 1 1 = 1 := by
  norm_num [ricci, delta, normalRiemann, toyH, Fin.sum_univ_two]

theorem toy_scalar : scalar delta (normalRiemann toyH) = 2 := by
  norm_num [scalar, ricci, delta, normalRiemann, toyH, Fin.sum_univ_two]

/-- Conditions needed for the full (44) split in the sample. -/
theorem toy_trace : ∀ α, (∑ ρ, toyGamma α ρ ρ) = toyL α := by
  intro α
  simp [toyGamma, toyL]

theorem toy_second : ∀ μ ν, (∑ ρ, toyDGamma μ ρ ρ ν) = toyQ ν μ := by
  intro μ ν
  fin_cases μ <;> fin_cases ν <;>
    norm_num [toyDGamma, secondChristoffel, toyH, toyQ, delta, Fin.sum_univ_two]

theorem toy_Qcomm : ∀ μ ν, toyQ μ ν = toyQ ν μ := by
  intro μ ν
  fin_cases μ <;> fin_cases ν <;> norm_num [toyQ]

theorem toy_Gamma_symm : ∀ μ σ ρ, toyGamma μ σ ρ = toyGamma σ μ ρ := by
  intros
  rfl

/-- The example checks all three contracted components against the (44) split. -/
theorem toy_eq44_00 :
    contract43 toyGamma toyDGamma 0 0 =
      einsteinR toyGamma toyDGamma 0 0 + einsteinS toyGamma toyL toyQ 0 0 := by
  exact eq44_contraction toyGamma toyDGamma toyL toyQ toy_Gamma_symm
    toy_trace toy_second toy_Qcomm 0 0

theorem toy_eq44_11 :
    contract43 toyGamma toyDGamma 1 1 =
      einsteinR toyGamma toyDGamma 1 1 + einsteinS toyGamma toyL toyQ 1 1 := by
  exact eq44_contraction toyGamma toyDGamma toyL toyQ toy_Gamma_symm
    toy_trace toy_second toy_Qcomm 1 1

/-- Independent lowering route through the general theorem. -/
theorem toy_lower_eq43 :
    lower delta (eq43 toyGamma toyDGamma) 0 1 0 1 = -1 := by
  rw [lower_eq43_normal delta delta toyGamma toyDGamma toyH]
  · exact toy_normalRiemann_0101
  · intros
    rfl
  · intros
    rfl
  · exact delta_inverse
  · exact toyH_comm
  · exact toyH_metric

end EinsteinSteps.Curvature
