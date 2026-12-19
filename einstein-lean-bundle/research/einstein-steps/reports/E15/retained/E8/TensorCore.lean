import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.Calculus.FDeriv.Const
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Einstein's 1916 tensor core: Christoffel normalization and metric compatibility

This file uses arbitrary finite coordinate dimension.  `g` is the covariant
metric and `h` the contravariant metric, not a perturbation.  Einstein's Greek
indices 1, 2, 3, 4 are represented by zero-based `Fin 4`; all results also hold
in `Fin n`.

The coordinate derivative is genuine `fderiv`, in the direction of the indicated
coordinate basis vector.  No differentiability assumptions are needed below:
all theorems are algebraic consequences of symmetry and inversion of the already
selected values of `fderiv` (`fderiv` is defined to be zero where no derivative
exists).  Thus the proof makes no hidden claim about existence of derivatives.

Primary anchors: A. Einstein, *Die Grundlage der allgemeinen
Relativitätstheorie*, Annalen der Physik IV.49 (1916), §9 equations (21), (23),
§10 equations (26), (27), and the opening sentence of §12 (journal p. 799).
-/

namespace EinsteinSteps.E8

open scoped BigOperators

noncomputable section

/-- Coordinates in an arbitrary finite-dimensional real coordinate chart. -/
abbrev Coords (n : ℕ) := Fin n → ℝ

/-- The `i`-th coordinate derivative of a scalar coordinate function. -/
def coordDeriv {n : ℕ} (f : Coords n → ℝ) (x : Coords n) (i : Fin n) : ℝ :=
  fderiv ℝ f x (fun j => if j = i then 1 else 0)

/-- A symmetric covariant metric commutes with taking a coordinate derivative. -/
lemma coordDeriv_metric_symm {n : ℕ} (g : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i) (x : Coords n) (i j k : Fin n) :
    coordDeriv (fun y => g y i j) x k = coordDeriv (fun y => g y j i) x k := by
  unfold coordDeriv
  congr 2
  funext y
  exact hg y i j

/-- Einstein's first Christoffel bracket, equation (21):
`[μν,σ] = ½(∂_ν g_{μσ} + ∂_μ g_{νσ} - ∂_σ g_{μν})`. -/
def christoffelFirst {n : ℕ} (g : Coords n → Fin n → Fin n → ℝ)
    (x : Coords n) (μ ν σ : Fin n) : ℝ :=
  (1 / 2 : ℝ) *
    (coordDeriv (fun y => g y μ σ) x ν +
      coordDeriv (fun y => g y ν σ) x μ -
      coordDeriv (fun y => g y μ ν) x σ)

/-- Einstein's second Christoffel bracket, equation (23):
`{μν,τ} = ∑_σ h^{τσ}[μν,σ]`. -/
def christoffel {n : ℕ} (g h : Coords n → Fin n → Fin n → ℝ)
    (x : Coords n) (μ ν τ : Fin n) : ℝ :=
  ∑ σ, h x τ σ * christoffelFirst g x μ ν σ

/-- Einstein's equation (26), for a covariant vector. -/
def covariantCovector {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (A : Coords n → Fin n → ℝ) (x : Coords n) (μ ν : Fin n) : ℝ :=
  coordDeriv (fun y => A y μ) x ν - ∑ τ, Γ x μ ν τ * A x τ

/-- Einstein's equation (27), for a covariant second-rank tensor. -/
def covariant02 {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (A : Coords n → Fin n → Fin n → ℝ) (x : Coords n) (μ ν σ : Fin n) : ℝ :=
  coordDeriv (fun y => A y μ ν) x σ -
    (∑ τ, Γ x σ μ τ * A x τ ν) -
    (∑ τ, Γ x σ ν τ * A x μ τ)

/-- Lower the upper connection index with the covariant metric. -/
def lowered {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g : Coords n → Fin n → Fin n → ℝ)
    (x : Coords n) (μ ν σ : Fin n) : ℝ :=
  ∑ τ, Γ x μ ν τ * g x τ σ

private lemma contract_of_inverse_transpose {n : ℕ}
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

private lemma uncontract_of_inverse_right {n : ℕ}
    (A B : Fin n → Fin n → ℝ) (C : Fin n → ℝ)
    (hinv : ∀ τ ρ, ∑ σ, A τ σ * B ρ σ = if τ = ρ then 1 else 0) (τ : Fin n) :
    (∑ σ, A τ σ * (∑ ρ, C ρ * B ρ σ)) = C τ := by
  classical
  calc
    (∑ σ, A τ σ * (∑ ρ, C ρ * B ρ σ)) =
        ∑ σ, ∑ ρ, A τ σ * (C ρ * B ρ σ) := by
      apply Finset.sum_congr rfl
      intro σ _
      rw [Finset.mul_sum]
    _ = ∑ ρ, ∑ σ, A τ σ * (C ρ * B ρ σ) := Finset.sum_comm
    _ = ∑ ρ, ∑ σ, C ρ * (A τ σ * B ρ σ) := by
      apply Finset.sum_congr rfl
      intro ρ _
      apply Finset.sum_congr rfl
      intro σ _
      ring
    _ = ∑ ρ, C ρ * (∑ σ, A τ σ * B ρ σ) := by
      simp only [Finset.mul_sum]
    _ = ∑ ρ, C ρ * (if τ = ρ then 1 else 0) := by
      apply Finset.sum_congr rfl
      intro ρ _
      rw [hinv]
    _ = C τ := by simp

/-- The contraction implicit in Einstein's equations (21) and (23).
The inverse hypothesis is the usual `h^{ατ}g_{τν}=δ^α_ν`; symmetry of `h`
converts it to the orientation needed in the contraction. -/
theorem christoffel_mul_metric {n : ℕ} (g h : Coords n → Fin n → Fin n → ℝ)
    (hh : ∀ x τ σ, h x τ σ = h x σ τ)
    (hinv : ∀ x α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (x : Coords n) (μ ν σ : Fin n) :
    (∑ τ, christoffel g h x μ ν τ * g x τ σ) = christoffelFirst g x μ ν σ := by
  apply contract_of_inverse_transpose
  intro α ν'
  rw [← hinv x α ν']
  apply Finset.sum_congr rfl
  intro τ _
  rw [hh x τ α]

/-- The first Christoffel bracket is symmetric in its two subscripts,
using symmetry of the covariant metric. -/
theorem christoffelFirst_lower_symmetric {n : ℕ} (g : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i) (x : Coords n) (μ ν σ : Fin n) :
    christoffelFirst g x μ ν σ = christoffelFirst g x ν μ σ := by
  unfold christoffelFirst
  rw [← coordDeriv_metric_symm g hg x μ ν σ]
  ring

/-- The second Christoffel bracket is symmetric in its two subscripts. -/
theorem christoffel_lower_symmetric {n : ℕ} (g h : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i) (x : Coords n) (μ ν τ : Fin n) :
    christoffel g h x μ ν τ = christoffel g h x ν μ τ := by
  unfold christoffel
  apply Finset.sum_congr rfl
  intro σ _
  rw [christoffelFirst_lower_symmetric g hg x μ ν σ]

/-- The same contraction with the metric factor on the other side of its
subscript, using symmetry of the metric. -/
theorem christoffel_mul_metric_right {n : ℕ} (g h : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (hh : ∀ x τ σ, h x τ σ = h x σ τ)
    (hinv : ∀ x α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (x : Coords n) (μ ν σ : Fin n) :
    (∑ τ, christoffel g h x μ ν τ * g x σ τ) = christoffelFirst g x μ ν σ := by
  calc
    (∑ τ, christoffel g h x μ ν τ * g x σ τ) =
        ∑ τ, christoffel g h x μ ν τ * g x τ σ := by
      apply Finset.sum_congr rfl
      intro τ _
      rw [hg x σ τ]
    _ = christoffelFirst g x μ ν σ := christoffel_mul_metric g h hh hinv x μ ν σ

/-- Einstein's opening assertion of §12: the covariant derivative (extension)
of the covariant fundamental tensor vanishes identically. -/
theorem covariant_metric_eq_zero {n : ℕ} (g h : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (hh : ∀ x i j, h x i j = h x j i)
    (hinv : ∀ x α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (x : Coords n) (μ ν σ : Fin n) :
    covariant02 (christoffel g h) g x μ ν σ = 0 := by
  unfold covariant02
  rw [christoffel_mul_metric g h hh hinv,
    christoffel_mul_metric_right g h hg hh hinv]
  unfold christoffelFirst
  rw [← coordDeriv_metric_symm g hg x μ ν σ]
  ring

/-- Einstein's equation (36): the antisymmetric extension of a covector is its
ordinary curl.  Only torsion-freeness is used, not metricity. -/
theorem covariant_covector_antisymm {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (A : Coords n → Fin n → ℝ)
    (hΓ : ∀ x μ ν τ, Γ x μ ν τ = Γ x ν μ τ)
    (x : Coords n) (μ ν : Fin n) :
    covariantCovector Γ A x μ ν - covariantCovector Γ A x ν μ =
      coordDeriv (fun y => A y μ) x ν - coordDeriv (fun y => A y ν) x μ := by
  have hs : (∑ τ, Γ x ν μ τ * A x τ) = ∑ τ, Γ x μ ν τ * A x τ := by
    apply Finset.sum_congr rfl
    intro τ _
    rw [hΓ x ν μ τ]
  unfold covariantCovector
  rw [hs]
  ring

/-- In particular, equation (36) holds for Einstein's Christoffel connection. -/
theorem christoffel_covector_antisymm {n : ℕ}
    (g h : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (A : Coords n → Fin n → ℝ) (x : Coords n) (μ ν : Fin n) :
    covariantCovector (christoffel g h) A x μ ν -
        covariantCovector (christoffel g h) A x ν μ =
      coordDeriv (fun y => A y μ) x ν - coordDeriv (fun y => A y ν) x μ :=
  covariant_covector_antisymm (christoffel g h) A
    (fun x μ ν τ => christoffel_lower_symmetric g h hg x μ ν τ) x μ ν

/-- The sum of the two cyclically related first brackets recovers the metric
derivative, with Einstein's factor `1/2` intact. -/
theorem christoffelFirst_pair {n : ℕ} (g : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i) (x : Coords n) (μ ν σ : Fin n) :
    christoffelFirst g x σ μ ν + christoffelFirst g x σ ν μ =
      coordDeriv (fun y => g y μ ν) x σ := by
  unfold christoffelFirst
  rw [← coordDeriv_metric_symm g hg x μ ν σ]
  ring

/-- Metric compatibility, expressed using the lowered connection. -/
lemma metric_compatible_lowered {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (x : Coords n) (μ ν σ : Fin n)
    (hmetric : covariant02 Γ g x μ ν σ = 0) :
    coordDeriv (fun y => g y μ ν) x σ =
      lowered Γ g x σ μ ν + lowered Γ g x σ ν μ := by
  unfold covariant02 at hmetric
  have hs : (∑ τ, Γ x σ ν τ * g x μ τ) =
      ∑ τ, Γ x σ ν τ * g x τ μ := by
    apply Finset.sum_congr rfl
    intro τ _
    rw [hg x μ τ]
  rw [hs] at hmetric
  unfold lowered
  calc
    coordDeriv (fun y => g y μ ν) x σ =
        (coordDeriv (fun y => g y μ ν) x σ -
          (∑ τ, Γ x σ μ τ * g x τ ν) -
          (∑ τ, Γ x σ ν τ * g x τ μ)) +
        (∑ τ, Γ x σ μ τ * g x τ ν) +
        (∑ τ, Γ x σ ν τ * g x τ μ) := by ring
    _ = _ := by rw [hmetric]; ring

/-- Torsion-freeness remains visible after lowering the connection. -/
lemma lowered_symmetric {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g : Coords n → Fin n → Fin n → ℝ)
    (hΓ : ∀ x μ ν τ, Γ x μ ν τ = Γ x ν μ τ)
    (x : Coords n) (μ ν σ : Fin n) :
    lowered Γ g x μ ν σ = lowered Γ g x ν μ σ := by
  unfold lowered
  apply Finset.sum_congr rfl
  intro τ _
  rw [hΓ x μ ν τ]

/-- Koszul elimination: torsion-freeness and metric compatibility force the
lowered connection to be Einstein's first Christoffel bracket. -/
theorem lowered_eq_christoffelFirst {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (hΓ : ∀ x μ ν τ, Γ x μ ν τ = Γ x ν μ τ)
    (hmetric : ∀ x μ ν σ, covariant02 Γ g x μ ν σ = 0)
    (x : Coords n) (μ ν σ : Fin n) :
    lowered Γ g x μ ν σ = christoffelFirst g x μ ν σ := by
  have hν := metric_compatible_lowered Γ g hg x μ σ ν (hmetric x μ σ ν)
  have hμ := metric_compatible_lowered Γ g hg x ν σ μ (hmetric x ν σ μ)
  have hσ := metric_compatible_lowered Γ g hg x μ ν σ (hmetric x μ ν σ)
  rw [lowered_symmetric Γ g hΓ x ν μ σ,
    lowered_symmetric Γ g hΓ x ν σ μ] at hν
  rw [lowered_symmetric Γ g hΓ x μ σ ν] at hμ
  unfold christoffelFirst
  linear_combination
    (-1 / 2 : ℝ) * hν - (1 / 2 : ℝ) * hμ + (1 / 2 : ℝ) * hσ

/-- Raise a lowered connection back to its original upper index. -/
lemma raise_lowered {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g h : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (hinv : ∀ x α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (x : Coords n) (μ ν τ : Fin n) :
    (∑ σ, h x τ σ * lowered Γ g x μ ν σ) = Γ x μ ν τ := by
  unfold lowered
  apply uncontract_of_inverse_right
  intro τ' ρ
  calc
    (∑ σ, h x τ' σ * g x ρ σ) = ∑ σ, h x τ' σ * g x σ ρ := by
      apply Finset.sum_congr rfl
      intro σ _
      rw [hg x ρ σ]
    _ = if τ' = ρ then 1 else 0 := hinv x τ' ρ

/-- Uniqueness of the Levi-Civita/Christoffel normalization in this finite
coordinate model.  This is a Lean strengthening of the apparatus used by
Einstein, not a claim that §§9--12 contain this uniqueness proof verbatim. -/
theorem eq_christoffel_of_torsionFree_metricCompatible {n : ℕ}
    (Γ : Coords n → Fin n → Fin n → Fin n → ℝ)
    (g h : Coords n → Fin n → Fin n → ℝ)
    (hg : ∀ x i j, g x i j = g x j i)
    (hΓ : ∀ x μ ν τ, Γ x μ ν τ = Γ x ν μ τ)
    (hmetric : ∀ x μ ν σ, covariant02 Γ g x μ ν σ = 0)
    (hinv : ∀ x α ν, ∑ τ, h x α τ * g x τ ν = if α = ν then 1 else 0)
    (x : Coords n) (μ ν τ : Fin n) :
    Γ x μ ν τ = christoffel g h x μ ν τ := by
  unfold christoffel
  calc
    Γ x μ ν τ = ∑ σ, h x τ σ * lowered Γ g x μ ν σ :=
      (raise_lowered Γ g h hg hinv x μ ν τ).symm
    _ = ∑ σ, h x τ σ * christoffelFirst g x μ ν σ := by
      apply Finset.sum_congr rfl
      intro σ _
      rw [lowered_eq_christoffelFirst Γ g hg hΓ hmetric]

/-- Einstein's special-relativistic constant metric in (4), with signature
`(-,-,-,+)` in zero-based `Fin 4` coordinates. -/
def einsteinMinkowski : Coords 4 → Fin 4 → Fin 4 → ℝ :=
  fun _ μ ν => if μ = ν then (if μ = 3 then 1 else -1) else 0

theorem einsteinMinkowski_diagonal :
    einsteinMinkowski 0 0 0 = -1 ∧ einsteinMinkowski 0 1 1 = -1 ∧
      einsteinMinkowski 0 2 2 = -1 ∧ einsteinMinkowski 0 3 3 = 1 := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- The first bracket vanishes for every constant metric, independently of
signature and of any differentiability assumption. -/
theorem christoffelFirst_const {n : ℕ} (g₀ : Fin n → Fin n → ℝ)
    (x : Coords n) (μ ν σ : Fin n) :
    christoffelFirst (fun _ => g₀) x μ ν σ = 0 := by
  unfold christoffelFirst coordDeriv
  rw [fderiv_const_apply, fderiv_const_apply, fderiv_const_apply]
  simp

/-- Consequently the second bracket also vanishes for a constant metric. -/
theorem christoffel_const {n : ℕ} (g₀ : Fin n → Fin n → ℝ)
    (h : Coords n → Fin n → Fin n → ℝ) (x : Coords n) (μ ν τ : Fin n) :
    christoffel (fun _ => g₀) h x μ ν τ = 0 := by
  simp [christoffel, christoffelFirst_const]

/-- The flat control for Einstein's `(-,-,-,+)` convention. -/
theorem einsteinMinkowski_christoffel
    (h : Coords 4 → Fin 4 → Fin 4 → ℝ) (x : Coords 4) (μ ν τ : Fin 4) :
    christoffel (fun _ μ ν => einsteinMinkowski 0 μ ν) h x μ ν τ = 0 := by
  apply christoffel_const

#print axioms EinsteinSteps.E8.christoffel_mul_metric
#print axioms EinsteinSteps.E8.christoffelFirst_lower_symmetric
#print axioms EinsteinSteps.E8.christoffel_lower_symmetric
#print axioms EinsteinSteps.E8.christoffel_mul_metric_right
#print axioms EinsteinSteps.E8.covariant_metric_eq_zero
#print axioms EinsteinSteps.E8.covariant_covector_antisymm
#print axioms EinsteinSteps.E8.christoffel_covector_antisymm
#print axioms EinsteinSteps.E8.christoffelFirst_pair
#print axioms EinsteinSteps.E8.metric_compatible_lowered
#print axioms EinsteinSteps.E8.lowered_eq_christoffelFirst
#print axioms EinsteinSteps.E8.raise_lowered
#print axioms EinsteinSteps.E8.eq_christoffel_of_torsionFree_metricCompatible
#print axioms EinsteinSteps.E8.einsteinMinkowski_diagonal
#print axioms EinsteinSteps.E8.christoffelFirst_const
#print axioms EinsteinSteps.E8.christoffel_const
#print axioms EinsteinSteps.E8.einsteinMinkowski_christoffel

end
end EinsteinSteps.E8
