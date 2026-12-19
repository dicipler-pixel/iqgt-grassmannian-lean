import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Finite inverse-metric contraction

This is a finite-component algebraic foundation, not a manifold or covariance
construction.  `h * g = 1` is the only invertibility hypothesis used.  Matrix
indices are zero-based implementation indices; no signature is assumed.
-/

namespace PalomarEinstein.E4

open scoped BigOperators Matrix
open Matrix

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Contraction `hⁱʲ Aⱼᵢ`; `h` is the contravariant inverse metric. -/
def contract (h A : Matrix ι ι ℝ) : ℝ := Matrix.trace (h * A)

omit [DecidableEq ι] in
@[simp] theorem contract_add (h A C : Matrix ι ι ℝ) :
    contract h (A + C) = contract h A + contract h C := by
  simp [contract, Matrix.mul_add]

omit [DecidableEq ι] in
@[simp] theorem contract_sub (h A C : Matrix ι ι ℝ) :
    contract h (A - C) = contract h A - contract h C := by
  simp [contract, Matrix.mul_sub]

omit [DecidableEq ι] in
@[simp] theorem contract_neg (h A : Matrix ι ι ℝ) :
    contract h (-A) = -contract h A := by
  simp [contract]

@[simp] theorem contract_smul (c : ℝ) (h A : Matrix ι ι ℝ) :
    contract h (c • A) = c * contract h A := by
  simp [contract]

/-- In finite dimension, contraction of a metric with a supplied left inverse
is the matrix dimension.  No positive-definiteness or symmetry is needed. -/
@[simp] theorem contract_of_inverse {h g : Matrix ι ι ℝ} (hg : h * g = 1) :
    contract h g = (Fintype.card ι : ℝ) := by
  simp [contract, hg]

/-- The literal component order `∑ᵢⱼ hⁱʲ Aᵢⱼ` used by the printed
matter scalar.  Keeping this separate from `contract h A = hⁱʲAⱼᵢ` makes the
inverse-metric symmetry needed for the historical identification visible. -/
def componentContraction (h A : Matrix ι ι ℝ) : ℝ :=
  ∑ i, ∑ j, h i j * A i j

omit [DecidableEq ι] in
/-- If the inverse metric is symmetric, trace-form and literal component-order
contraction agree.  Without this assumption, the matrix theorem is still valid
for its explicitly defined contraction but must not be relabelled as the
printed scalar for arbitrary arrays. -/
theorem contract_eq_componentContraction_of_symm {h A : Matrix ι ι ℝ}
    (hh : ∀ i j, h i j = h j i) :
    contract h A = componentContraction h A := by
  classical
  simp only [contract, componentContraction, Matrix.trace]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [hh]

abbrev Tensor4 := Matrix (Fin 4) (Fin 4) ℝ

@[simp] theorem contract_of_inverse_four {h g : Tensor4} (hg : h * g = 1) :
    contract h g = 4 := by
  simpa using contract_of_inverse hg

#print axioms PalomarEinstein.E4.contract_of_inverse
#print axioms PalomarEinstein.E4.contract_eq_componentContraction_of_symm
#print axioms PalomarEinstein.E4.contract_of_inverse_four

end
end PalomarEinstein.E4
