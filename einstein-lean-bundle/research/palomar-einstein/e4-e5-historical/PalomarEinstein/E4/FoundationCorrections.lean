import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Symmetric versus alternating rank in four dimensions

The German 1916 §6 wording on p. 784 claims nonexistence of symmetric tensors
of rank greater than four.  A constant nonzero rank-five real array refutes
that literal component statement.  The correct dimension argument applies to
alternating arrays.  These are finite component lemmas, not manifold tensor
constructions or a claim about all of general relativity.
-/

namespace PalomarEinstein.E4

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

/-- Over the reals, an array both symmetric and alternating at two distinct
positions must vanish.  This separates the two source notions directly. -/
theorem symmetric_and_alternating_rankFive_eq_zero {d : ℕ}
    (A : Components 5 d) (hS : Symmetric A) (hA : Alternating A) :
    A = fun _ => 0 := by
  funext x
  have hs := hS x (Equiv.swap (0 : Fin 5) 1)
  have ha := hA x (0 : Fin 5) 1 (by norm_num)
  rw [hs] at ha
  linarith

/-- The exhibited nonzero symmetric rank-five array is not alternating. -/
theorem nonzeroSymmetricRankFive_not_alternating :
    ¬ Alternating nonzeroSymmetricRankFive := by
  intro hA
  have hzero := symmetric_and_alternating_rankFive_eq_zero
    nonzeroSymmetricRankFive nonzeroSymmetricRankFive_symmetric hA
  have hentry := congrFun hzero (fun _ => 0)
  norm_num [nonzeroSymmetricRankFive] at hentry

/-- Correct dimension-four assertion: every alternating rank-five array
vanishes, since five positions cannot have four pairwise distinct values. -/
theorem alternating_rankFive_dimensionFour (A : Components 5 4)
    (hA : Alternating A) : A = fun _ => 0 := by
  funext x
  obtain ⟨i, j, hij, hx⟩ :=
    Fintype.exists_ne_map_eq_of_card_lt x (by norm_num)
  exact Alternating.eq_zero_of_repeated hA hij hx

#print axioms PalomarEinstein.E4.nonzeroSymmetricRankFive_symmetric
#print axioms PalomarEinstein.E4.nonzeroSymmetricRankFive_nonzero
#print axioms PalomarEinstein.E4.symmetric_and_alternating_rankFive_eq_zero
#print axioms PalomarEinstein.E4.nonzeroSymmetricRankFive_not_alternating
#print axioms PalomarEinstein.E4.alternating_rankFive_dimensionFour

end PalomarEinstein.E4
