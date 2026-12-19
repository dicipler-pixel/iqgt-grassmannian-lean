import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Curvature-contraction interface controls

The accepted E9 declaration uses the source-convention contraction
`∑ α λ, h α λ * R λ μ ν α`.  The accepted E10 Ricci-derivative declaration uses
`∑ a c, u a c * D e a b c d`.  This module proves the exact relation between
those two orders.  It does not claim that either lane chose a wrong sign:
rather, an integration wrapper must not silently instantiate E10's curvature
with E9's curvature while also identifying their Ricci tensors.
-/

namespace PalomarEinstein.E12.Conventions

open scoped BigOperators

universe u

variable {ι : Type u} [Fintype ι] [DecidableEq ι]

/-- Literal index order of accepted E9's `EinsteinSteps.Curvature.ricci`. -/
def sourceRicci (h : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ)
    (mu nu : ι) : ℝ :=
  ∑ alpha, ∑ lam, h alpha lam * R lam mu nu alpha

/-- Undifferentiated form of accepted E10's `ricciDerivative` contraction. -/
def contractedRicci (u : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ)
    (mu nu : ι) : ℝ :=
  ∑ a, ∑ c, u a c * R a mu c nu

omit [DecidableEq ι] in
/--
For the same curvature data, E9's source Ricci is minus E10's contraction.
Only last-pair antisymmetry and symmetry of the inverse metric are used.
-/
theorem sourceRicci_eq_neg_contractedRicci
    (u : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ)
    (hu : ∀ a c, u a c = u c a)
    (hlast : ∀ a b c d, R a b c d = -R a b d c)
    (mu nu : ι) :
    sourceRicci u R mu nu = -contractedRicci u R mu nu := by
  unfold sourceRicci contractedRicci
  have hrewrite :
      (∑ alpha, ∑ lam, u alpha lam * R lam mu nu alpha) =
        ∑ alpha, ∑ lam, -(u alpha lam * R lam mu alpha nu) := by
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro c hc
    rw [hlast]
    ring
  rw [hrewrite]
  simp only [Finset.sum_neg_distrib]
  congr 1
  let F : ι → ι → ℝ := fun a c => u a c * R c mu a nu
  change (∑ a, ∑ c, F a c) = ∑ a, ∑ c, u a c * R a mu c nu
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a ha
  apply Finset.sum_congr rfl
  intro c hc
  dsimp [F]
  rw [hu c a]

/-- Euclidean two-metric used for a concrete sign certificate. -/
def euclidean2 : Fin 2 → Fin 2 → ℝ := fun i j => if i = j then 1 else 0

/-- Constant-unit-curvature fixture in all-covariant form. -/
def constantCurvature2 (a b c d : Fin 2) : ℝ :=
  euclidean2 a c * euclidean2 b d - euclidean2 a d * euclidean2 b c

/-- E10's contraction gives the usual two-dimensional value `+1` on this
fixture. -/
theorem contractedRicci_constantCurvature2 (mu nu : Fin 2) :
    contractedRicci euclidean2 constantCurvature2 mu nu =
      if mu = nu then 1 else 0 := by
  fin_cases mu <;> fin_cases nu <;>
    norm_num [contractedRicci, constantCurvature2, euclidean2,
      Fin.sum_univ_two]

/-- E9's source contraction gives the literal opposite value on the same
fixture.  This is an interface convention, not a numerical inconsistency. -/
theorem sourceRicci_constantCurvature2 (mu nu : Fin 2) :
    sourceRicci euclidean2 constantCurvature2 mu nu =
      -(if mu = nu then 1 else 0) := by
  fin_cases mu <;> fin_cases nu <;>
    norm_num [sourceRicci, constantCurvature2, euclidean2,
      Fin.sum_univ_two]

/-- Direct counterexample to the unqualified equality of the two public Ricci
conventions. -/
theorem ricci_conventions_not_unconditionally_equal :
    sourceRicci euclidean2 constantCurvature2 0 0 ≠
      contractedRicci euclidean2 constantCurvature2 0 0 := by
  rw [sourceRicci_constantCurvature2, contractedRicci_constantCurvature2]
  norm_num

#print axioms sourceRicci_eq_neg_contractedRicci
#print axioms contractedRicci_constantCurvature2
#print axioms sourceRicci_constantCurvature2
#print axioms ricci_conventions_not_unconditionally_equal

end PalomarEinstein.E12.Conventions
