import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# A counterexample for the 1916 §6 wording

The German 1916 text says on p. 784 that symmetric tensors of rank higher
than four do not exist in four dimensions.  That is false.  The following
component-level definitions exhibit a nonzero symmetric rank-five tensor and
prove the correct antisymmetric replacement.  This is a text-correction
lemma, not a claim about curvature or general relativity as a whole.
-/

namespace EinsteinSteps.E4

/-- Components of a rank-`n` array in `d` dimensions. -/
abbrev Components (n d : ℕ) := (Fin n → Fin d) → ℝ

/-- Equivariance under every permutation of index positions. -/
def Symmetric {n d : ℕ} (A : Components n d) : Prop :=
  ∀ (x : Fin n → Fin d) (pi : Equiv.Perm (Fin n)), A (x ∘ pi) = A x

/-- Sign reversal under each transposition of two distinct index positions. -/
def Alternating {n d : ℕ} (A : Components n d) : Prop :=
  ∀ (x : Fin n → Fin d) (i j : Fin n), i ≠ j →
    A (x ∘ Equiv.swap i j) = -A x

/-- A constant nonzero array is symmetric of every rank and dimension. -/
def nonzeroSymmetricRankFive : Components 5 4 := fun _ => 1

theorem nonzeroSymmetricRankFive_symmetric : Symmetric nonzeroSymmetricRankFive := by
  intro x pi
  rfl

theorem nonzeroSymmetricRankFive_nonzero :
    nonzeroSymmetricRankFive (fun _ => 0) = 1 := by
  norm_num [nonzeroSymmetricRankFive]

/-- Any alternating array vanishes on a repeated pair of index values. -/
theorem Alternating.eq_zero_of_repeated {n d : ℕ} {A : Components n d}
    (hA : Alternating A) {x : Fin n → Fin d} {i j : Fin n}
    (hij : i ≠ j) (hx : x i = x j) : A x = 0 := by
  have hxcomp : x ∘ Equiv.swap i j = x := by
    funext k
    by_cases hki : k = i
    · subst k
      simp [hx]
    by_cases hkj : k = j
    · subst k
      simp [hx]
    · simp [Equiv.swap_apply_of_ne_of_ne hki hkj]
  have h := hA x i j hij
  rw [hxcomp] at h
  linarith

/-- Correct form of the dimension-four assertion: every alternating rank-five
array vanishes, because five index positions cannot have four distinct values. -/
theorem alternating_rankFive_dimensionFour (A : Components 5 4)
    (hA : Alternating A) : A = fun _ => 0 := by
  funext x
  obtain ⟨i, j, hij, hx⟩ :=
    Fintype.exists_ne_map_eq_of_card_lt x (by norm_num)
  exact Alternating.eq_zero_of_repeated hA hij hx

#print axioms EinsteinSteps.E4.nonzeroSymmetricRankFive_symmetric
#print axioms EinsteinSteps.E4.nonzeroSymmetricRankFive_nonzero
#print axioms EinsteinSteps.E4.alternating_rankFive_dimensionFour

end EinsteinSteps.E4
