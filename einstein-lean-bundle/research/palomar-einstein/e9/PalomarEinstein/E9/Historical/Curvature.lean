import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
# Einstein's 1916 curvature conventions

This file uses Einstein's equation (43), not an anonymous modern sign convention.
For a connection `Γ μ σ ρ = {μσ \choose ρ}`, `dΓ μ σ ρ τ` is the
`x τ`-derivative of `Γ μ σ ρ`.  Einstein's mixed tensor is

`B ρ μ σ τ = -∂_τ Γ μ σ ρ + ∂_σ Γ μ τ ρ
              - Γ μ σ α Γ α τ ρ + Γ μ τ α Γ α σ ρ`.

The Ricci contraction is in the fourth and first indices, exactly as in (44).
No Riemannian (positive-definite) assumption is made: `g` and `h` are arbitrary
covariant and contravariant component arrays, with inverse assumptions stated
where needed.
-/

namespace PalomarEinstein.E9.Historical

open scoped BigOperators

universe u

variable {ι : Type u} [Fintype ι] [DecidableEq ι]

/-- Einstein's 1916 equation (43). -/
def eq43 (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ)
    (ρ μ σ τ : ι) : ℝ :=
  -dΓ μ σ ρ τ + dΓ μ τ ρ σ
    - (∑ α, Γ μ σ α * Γ α τ ρ)
    + (∑ α, Γ μ τ α * Γ α σ ρ)

/-- Lower the upper index of a (0,3)-plus-(1,0) tensor with `g`. -/
def lower (g : ι → ι → ℝ) (B : ι → ι → ι → ι → ℝ)
    (lam μ σ τ : ι) : ℝ :=
  ∑ ρ, g lam ρ * B ρ μ σ τ

/-- The finite Kronecker delta, used for explicit inverse-metric hypotheses. -/
def delta (i j : ι) : ℝ := if i = j then 1 else 0

/-- The identity array is a two-sided inverse to itself. -/
theorem delta_mul_delta (lam α : ι) :
    (∑ ρ, delta lam ρ * delta ρ α) = if lam = α then 1 else 0 := by
  classical
  by_cases h : lam = α
  · subst α
    simp [delta]
  · simp [delta, h]

/-- Christoffel symbol of the first kind, Einstein's equation (21).
`dg τ μ ν` is the `x τ`-derivative of `g μ ν`. -/
noncomputable def christoffelFirst (dg : ι → ι → ι → ℝ) (μ ν σ : ι) : ℝ :=
  (dg ν μ σ + dg μ ν σ - dg σ μ ν) / 2

/-- Second covariant derivative data for the metric: `H a b i j` denotes
`∂_a ∂_b g i j`. -/
noncomputable def secondChristoffel (H : ι → ι → ι → ι → ℝ)
    (τ μ ν σ : ι) : ℝ :=
  (H τ ν μ σ + H τ μ ν σ - H τ σ μ ν) / 2

/-- Fully covariant curvature at a normal point, obtained by lowering (43)
and expanding (21).  All quadratic connection terms vanish there. -/
noncomputable def normalRiemann (H : ι → ι → ι → ι → ℝ)
    (lam μ σ τ : ι) : ℝ :=
  (H μ σ lam τ + H lam τ μ σ - H lam σ μ τ - H μ τ lam σ) / 2

/-- Source-convention Ricci tensor: `R μ ν = B^α_{μνα}`. -/
def ricci (h : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ) (μ ν : ι) : ℝ :=
  ∑ α, ∑ lam, h α lam * R lam μ ν α

/-- Scalar curvature obtained by contracting the source-convention Ricci tensor. -/
def scalar (h : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ) : ℝ :=
  ∑ μ, ∑ ν, h μ ν * ricci h R μ ν

/-- The two pieces on the right of Einstein's equation (44).
`Q μ ν = ∂_μ ∂_ν log √(-g)` and `L α = ∂_α log √(-g)`. -/
def einsteinR (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ)
    (μ ν : ι) : ℝ :=
  -(∑ α, dΓ μ ν α α) + (∑ α, ∑ β, Γ μ α β * Γ ν β α)

/-- The determinant-dependent piece `S` in Einstein's equation (44). -/
def einsteinS (Γ : ι → ι → ι → ℝ) (L : ι → ℝ) (Q : ι → ι → ℝ)
    (μ ν : ι) : ℝ :=
  Q μ ν - ∑ α, Γ μ ν α * L α

omit [DecidableEq ι] in
/-- Antisymmetry of (43) in its last two indices needs no metric or torsion
hypothesis. -/
theorem eq43_antisymm_last (Γ : ι → ι → ι → ℝ)
    (dΓ : ι → ι → ι → ι → ℝ) (ρ μ σ τ : ι) :
    eq43 Γ dΓ ρ μ σ τ = -eq43 Γ dΓ ρ μ τ σ := by
  simp only [eq43]
  ring

omit [DecidableEq ι] in
/-- Algebraic (first) Bianchi identity for (43), for a symmetric connection.
The derivative hypothesis is precisely the derivative of lower-index symmetry. -/
theorem eq43_first_bianchi (Γ : ι → ι → ι → ℝ)
    (dΓ : ι → ι → ι → ι → ℝ)
    (hΓ : ∀ μ σ ρ, Γ μ σ ρ = Γ σ μ ρ)
    (hdΓ : ∀ μ σ ρ τ, dΓ μ σ ρ τ = dΓ σ μ ρ τ)
    (ρ μ σ τ : ι) :
    eq43 Γ dΓ ρ μ σ τ + eq43 Γ dΓ ρ σ τ μ + eq43 Γ dΓ ρ τ μ σ = 0 := by
  simp only [eq43, hΓ, hdΓ]
  ring

omit [Fintype ι] [DecidableEq ι] in
/-- Expanding the derivatives of Einstein's first-kind Christoffel symbols
at a normal point gives the second-metric-derivative formula. -/
theorem normalRiemann_eq_secondChristoffel (H : ι → ι → ι → ι → ℝ)
    (hcomm : ∀ a b i j, H a b i j = H b a i j)
    (hmetric : ∀ a b i j, H a b i j = H a b j i)
    (lam μ σ τ : ι) :
    normalRiemann H lam μ σ τ =
      -secondChristoffel H τ μ σ lam + secondChristoffel H σ μ τ lam := by
  simp only [normalRiemann, secondChristoffel, hcomm, hmetric]
  ring

/-- Contract Einstein's mixed tensor (43) in its first and fourth indices. -/
def contract43 (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ)
    (μ ν : ι) : ℝ :=
  ∑ ρ, eq43 Γ dΓ ρ μ ν ρ

omit [DecidableEq ι] in
/-- Einstein's contraction (44), including its often-omitted determinant term.
The two trace identities say respectively
`Γ^ρ_{αρ} = ∂_α log √(-g)` and
`∂_ν Γ^ρ_{μρ} = ∂_ν ∂_μ log √(-g)`. -/
theorem eq44_contraction (Γ : ι → ι → ι → ℝ)
    (dΓ : ι → ι → ι → ι → ℝ) (L : ι → ℝ) (Q : ι → ι → ℝ)
    (hΓ : ∀ μ σ ρ, Γ μ σ ρ = Γ σ μ ρ)
    (htrace : ∀ α, (∑ ρ, Γ α ρ ρ) = L α)
    (hsecond : ∀ μ ν, (∑ ρ, dΓ μ ρ ρ ν) = Q ν μ)
    (hQcomm : ∀ μ ν, Q μ ν = Q ν μ) (μ ν : ι) :
    contract43 Γ dΓ μ ν = einsteinR Γ dΓ μ ν + einsteinS Γ L Q μ ν := by
  have hd : (∑ ρ, dΓ μ ρ ρ ν) = Q μ ν :=
    (hsecond μ ν).trans (hQcomm ν μ)
  have hl : (∑ ρ, ∑ α, Γ μ ν α * Γ α ρ ρ) =
      ∑ α, Γ μ ν α * L α := by
    calc
      (∑ ρ, ∑ α, Γ μ ν α * Γ α ρ ρ) =
          ∑ α, ∑ ρ, Γ μ ν α * Γ α ρ ρ := Finset.sum_comm
      _ = ∑ α, Γ μ ν α * (∑ ρ, Γ α ρ ρ) := by
        apply Finset.sum_congr rfl
        intro α _
        rw [Finset.mul_sum]
      _ = ∑ α, Γ μ ν α * L α := by
        apply Finset.sum_congr rfl
        intro α _
        rw [htrace]
  have hp : (∑ ρ, ∑ α, Γ μ ρ α * Γ α ν ρ) =
      ∑ α, ∑ β, Γ μ α β * Γ ν β α := by
    apply Finset.sum_congr rfl
    intro ρ _
    apply Finset.sum_congr rfl
    intro α _
    rw [hΓ α ν ρ]
  simp only [contract43, eq43, einsteinR, einsteinS,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_neg_distrib]
  rw [hd, hl, hp]
  ring

omit [DecidableEq ι] in
/-- In unimodular coordinates the determinant-dependent part vanishes. -/
theorem einsteinS_eq_zero_of_unimodular (Γ : ι → ι → ι → ℝ)
    (L : ι → ℝ) (Q : ι → ι → ℝ)
    (hL : ∀ α, L α = 0) (hQ : ∀ μ ν, Q μ ν = 0) (μ ν : ι) :
    einsteinS Γ L Q μ ν = 0 := by
  simp [einsteinS, hL, hQ]

/-- Lower a differentiated mixed Christoffel symbol at a normal point.
Here `h` is the contravariant inverse metric.  The second hypothesis is the
product-rule raising relation after the first-kind symbols have vanished. -/
theorem lower_dGamma_normal (g h : ι → ι → ℝ)
    (dΓ H : ι → ι → ι → ι → ℝ)
    (hd : ∀ μ σ ρ τ, dΓ μ σ ρ τ =
      ∑ α, h ρ α * secondChristoffel H τ μ σ α)
    (hinv : ∀ lam α, (∑ ρ, g lam ρ * h ρ α) =
      if lam = α then 1 else 0)
    (lam μ σ τ : ι) :
    (∑ ρ, g lam ρ * dΓ μ σ ρ τ) = secondChristoffel H τ μ σ lam := by
  classical
  calc
    (∑ ρ, g lam ρ * dΓ μ σ ρ τ) =
        ∑ ρ, ∑ α, g lam ρ * (h ρ α * secondChristoffel H τ μ σ α) := by
      apply Finset.sum_congr rfl
      intro ρ _
      rw [hd, Finset.mul_sum]
    _ = ∑ α, ∑ ρ, g lam ρ * (h ρ α * secondChristoffel H τ μ σ α) :=
      Finset.sum_comm
    _ = ∑ α, (∑ ρ, g lam ρ * h ρ α) * secondChristoffel H τ μ σ α := by
      apply Finset.sum_congr rfl
      intro α _
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro ρ _
      ring
    _ = secondChristoffel H τ μ σ lam := by
      simp [hinv]

/-- At a point where the connection vanishes, lowering Einstein's (43) gives
the usual second-metric-derivative expression. -/
theorem lower_eq43_normal (g h : ι → ι → ℝ)
    (Γ : ι → ι → ι → ℝ) (dΓ H : ι → ι → ι → ι → ℝ)
    (hΓzero : ∀ μ σ ρ, Γ μ σ ρ = 0)
    (hd : ∀ μ σ ρ τ, dΓ μ σ ρ τ =
      ∑ α, h ρ α * secondChristoffel H τ μ σ α)
    (hinv : ∀ lam α, (∑ ρ, g lam ρ * h ρ α) =
      if lam = α then 1 else 0)
    (hcomm : ∀ a b i j, H a b i j = H b a i j)
    (hmetric : ∀ a b i j, H a b i j = H a b j i)
    (lam μ σ τ : ι) :
    lower g (eq43 Γ dΓ) lam μ σ τ = normalRiemann H lam μ σ τ := by
  have hd1 := lower_dGamma_normal g h dΓ H hd hinv lam μ σ τ
  have hd2 := lower_dGamma_normal g h dΓ H hd hinv lam μ τ σ
  calc
    lower g (eq43 Γ dΓ) lam μ σ τ =
        -(∑ ρ, g lam ρ * dΓ μ σ ρ τ) + (∑ ρ, g lam ρ * dΓ μ τ ρ σ) := by
      simp only [lower, eq43, hΓzero, mul_zero, Finset.sum_const_zero,
        sub_zero, add_zero, mul_add, mul_neg, Finset.sum_add_distrib,
        Finset.sum_neg_distrib]
    _ = -secondChristoffel H τ μ σ lam + secondChristoffel H σ μ τ lam := by
      rw [hd1, hd2]
    _ = normalRiemann H lam μ σ τ :=
      (normalRiemann_eq_secondChristoffel H hcomm hmetric lam μ σ τ).symm

omit [Fintype ι] [DecidableEq ι] in
/-- The fully covariant normal-point tensor is antisymmetric in the first pair. -/
theorem normalRiemann_antisymm_first (H : ι → ι → ι → ι → ℝ)
    (lam μ σ τ : ι) :
    normalRiemann H lam μ σ τ = -normalRiemann H μ lam σ τ := by
  simp only [normalRiemann]
  ring

omit [Fintype ι] [DecidableEq ι] in
/-- The fully covariant normal-point tensor is antisymmetric in the last pair. -/
theorem normalRiemann_antisymm_last (H : ι → ι → ι → ι → ℝ)
    (lam μ σ τ : ι) :
    normalRiemann H lam μ σ τ = -normalRiemann H lam μ τ σ := by
  simp only [normalRiemann]
  ring

omit [Fintype ι] [DecidableEq ι] in
/-- Algebraic Bianchi identity of the fully covariant normal-point tensor. -/
theorem normalRiemann_first_bianchi (H : ι → ι → ι → ι → ℝ)
    (hcomm : ∀ a b i j, H a b i j = H b a i j)
    (hmetric : ∀ a b i j, H a b i j = H a b j i)
    (lam μ σ τ : ι) :
    normalRiemann H lam μ σ τ + normalRiemann H lam σ τ μ
      + normalRiemann H lam τ μ σ = 0 := by
  simp only [normalRiemann, hcomm, hmetric]
  ring

omit [Fintype ι] [DecidableEq ι] in
/-- Pair symmetry of the fully covariant normal-point tensor. -/
theorem normalRiemann_pair_symm (H : ι → ι → ι → ι → ℝ)
    (hcomm : ∀ a b i j, H a b i j = H b a i j)
    (hmetric : ∀ a b i j, H a b i j = H a b j i)
    (lam μ σ τ : ι) :
    normalRiemann H lam μ σ τ = normalRiemann H σ τ lam μ := by
  simp only [normalRiemann, hcomm, hmetric]
  ring

/-- Raising a lowered tensor and contracting gives back the mixed contraction.
The hypothesis is the other inverse-metric identity `h g = δ`. -/
theorem ricci_lower (g h : ι → ι → ℝ) (B : ι → ι → ι → ι → ℝ)
    (hinv_hg : ∀ α ρ, (∑ lam, h α lam * g lam ρ) = if α = ρ then 1 else 0)
    (μ ν : ι) :
    ricci h (lower g B) μ ν = ∑ ρ, B ρ μ ν ρ := by
  unfold ricci lower
  calc
    (∑ α, ∑ lam, h α lam * (∑ ρ, g lam ρ * B ρ μ ν α)) =
        ∑ α, ∑ ρ, (∑ lam, h α lam * g lam ρ) * B ρ μ ν α := by
      apply Finset.sum_congr rfl
      intro α _
      calc
        (∑ lam, h α lam * (∑ ρ, g lam ρ * B ρ μ ν α)) =
            ∑ lam, ∑ ρ, h α lam * (g lam ρ * B ρ μ ν α) := by
          apply Finset.sum_congr rfl
          intro lam _
          rw [Finset.mul_sum]
        _ = ∑ ρ, ∑ lam, h α lam * (g lam ρ * B ρ μ ν α) := Finset.sum_comm
        _ = ∑ ρ, (∑ lam, h α lam * g lam ρ) * B ρ μ ν α := by
          apply Finset.sum_congr rfl
          intro ρ _
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro lam _
          ring
    _ = ∑ ρ, B ρ μ ν ρ := by
      simp [hinv_hg]

/-- The abstract Ricci definition agrees exactly with contraction of (43). -/
theorem ricci_lower_eq43 (g h : ι → ι → ℝ)
    (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ)
    (hinv_hg : ∀ α ρ, (∑ lam, h α lam * g lam ρ) = if α = ρ then 1 else 0)
    (μ ν : ι) :
    ricci h (lower g (eq43 Γ dΓ)) μ ν = contract43 Γ dΓ μ ν := by
  exact ricci_lower g h (eq43 Γ dΓ) hinv_hg μ ν

omit [Fintype ι] [DecidableEq ι] in
/-- A rotation consequence of pair symmetry and the two antisymmetries. -/
theorem curvature_rotate (R : ι → ι → ι → ι → ℝ)
    (hfirst : ∀ l m s t, R l m s t = -R m l s t)
    (hlast : ∀ l m s t, R l m s t = -R l m t s)
    (hpair : ∀ l m s t, R l m s t = R s t l m)
    (l m s t : ι) : R l m s t = R t s m l := by
  calc
    R l m s t = -R l m t s := hlast l m s t
    _ = R m l t s := (hfirst m l t s).symm
    _ = R t s m l := (hpair t s m l).symm

omit [DecidableEq ι] in
/-- Symmetry of the source-convention Ricci contraction. -/
theorem ricci_symm (h : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ)
    (hh : ∀ i j, h i j = h j i)
    (hfirst : ∀ l m s t, R l m s t = -R m l s t)
    (hlast : ∀ l m s t, R l m s t = -R l m t s)
    (hpair : ∀ l m s t, R l m s t = R s t l m)
    (μ ν : ι) : ricci h R μ ν = ricci h R ν μ := by
  unfold ricci
  conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro α _
  apply Finset.sum_congr rfl
  intro lam _
  rw [hh, curvature_rotate R hfirst hlast hpair]

omit [DecidableEq ι] in
/-- Specialization of Ricci symmetry to `normalRiemann`. -/
theorem ricci_normalRiemann_symm (h : ι → ι → ℝ)
    (H : ι → ι → ι → ι → ℝ)
    (hh : ∀ i j, h i j = h j i)
    (hcomm : ∀ a b i j, H a b i j = H b a i j)
    (hmetric : ∀ a b i j, H a b i j = H a b j i)
    (μ ν : ι) : ricci h (normalRiemann H) μ ν = ricci h (normalRiemann H) ν μ := by
  apply ricci_symm
  · exact hh
  · exact normalRiemann_antisymm_first H
  · exact normalRiemann_antisymm_last H
  · exact normalRiemann_pair_symm H hcomm hmetric

end PalomarEinstein.E9.Historical
