import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The trace correction of 25 November 1915

This file proves only the finite-dimensional algebraic step relating the
source form in Einstein's 25 November 1915 equations (2a)/(6), repeated in
his 1916 review equation (53), to the modern trace-reversed rewriting.  The
1916 equation (53) is NOT the modern trace-reversed display.  This file is
not a formalization of curvature, covariant differentiation, or covariance.

Conventions. `g` is the covariant metric, while `h` is a separately named
contravariant inverse metric, satisfying `h * g = 1`.  A covariant rank-two
array is represented by a real `4 × 4` matrix.  Contraction with `h` is the
trace of `h * A`.  No metric signature is needed for this algebraic identity.
-/

namespace EinsteinSteps.E4

open scoped BigOperators Matrix
open Matrix

abbrev Tensor4 := Matrix (Fin 4) (Fin 4) ℝ

/-- Contraction `hⁱʲ Aⱼᵢ`; `h` is the inverse metric, not the metric. -/
def contract (h A : Tensor4) : ℝ := Matrix.trace (h * A)

/-- Einstein's matter source `Tᵢⱼ - (1/2) gᵢⱼ T` with `T = hⁱʲTⱼᵢ`. -/
noncomputable def traceAdjustedSource (h g T : Tensor4) : Tensor4 :=
  T - (1 / 2 : ℝ) • contract h T • g

/-- The trace-reversed geometric side `Bᵢⱼ - (1/2) gᵢⱼ B`. -/
noncomputable def traceReversed (h g B : Tensor4) : Tensor4 :=
  B - (1 / 2 : ℝ) • contract h B • g

@[simp] theorem contract_add (h A C : Tensor4) :
    contract h (A + C) = contract h A + contract h C := by
  simp [contract, Matrix.mul_add]

@[simp] theorem contract_sub (h A C : Tensor4) :
    contract h (A - C) = contract h A - contract h C := by
  simp [contract, Matrix.mul_sub]

@[simp] theorem contract_neg (h A : Tensor4) :
    contract h (-A) = -contract h A := by
  simp [contract]

@[simp] theorem contract_smul (h A : Tensor4) (c : ℝ) :
    contract h (c • A) = c * contract h A := by
  simp [contract]

@[simp] theorem contract_of_inverse {h g : Tensor4} (hg : h * g = 1) :
    contract h g = 4 := by
  simp [contract, hg]

/-- Contraction of the adjusted source in dimension four gives `-T`. -/
theorem contract_traceAdjustedSource {h g : Tensor4} (hg : h * g = 1)
    (T : Tensor4) :
    contract h (traceAdjustedSource h g T) = -contract h T := by
  simp [traceAdjustedSource, hg]
  ring

/-- The scalar curvature normalization forced by the November 25 source
equation: `B = -κ(T - gT/2)` implies `B = κT` after contraction. -/
theorem scalar_of_november25 {h g : Tensor4} (hg : h * g = 1)
    (B T : Tensor4) (kappa : ℝ)
    (hB : B = -kappa • traceAdjustedSource h g T) :
    contract h B = kappa * contract h T := by
  rw [hB, contract_smul, contract_traceAdjustedSource hg]
  ring

/-- November 25 equations (2a)/(6) imply the modern trace-reversed form. -/
theorem november25_to_modernTraceReversed {h g : Tensor4} (hg : h * g = 1)
    (B T : Tensor4) (kappa : ℝ)
    (hB : B = -kappa • traceAdjustedSource h g T) :
    traceReversed h g B = -kappa • T := by
  have hs := scalar_of_november25 hg B T kappa hB
  rw [traceReversed, hs, hB, traceAdjustedSource]
  module

/-- The modern trace-reversed form implies November 25 equations (2a)/(6).
The 1916 equation (53) has the November source normalization, not this
modern reversed form.  Dimension four enters through `contract h g = 4`. -/
theorem modernTraceReversed_to_november25 {h g : Tensor4} (hg : h * g = 1)
    (B T : Tensor4) (kappa : ℝ)
    (hE : traceReversed h g B = -kappa • T) :
    B = -kappa • traceAdjustedSource h g T := by
  have htr := congrArg (contract h) hE
  have hs : contract h B = kappa * contract h T := by
    simp [traceReversed, hg] at htr
    linear_combination -htr
  rw [traceReversed, hs] at hE
  rw [traceAdjustedSource]
  calc
    B = (B - (1 / 2 : ℝ) • (kappa * contract h T) • g) +
        (1 / 2 : ℝ) • (kappa * contract h T) • g := by abel
    _ = -kappa • T + (1 / 2 : ℝ) • (kappa * contract h T) • g := by rw [hE]
    _ = -kappa • (T - (1 / 2 : ℝ) • contract h T • g) := by module

/-- Einstein's published source normalization and its modern trace-reversed
rewriting are equivalent, given only an inverse metric and four dimensions.
No trace-free-matter hypothesis occurs. -/
theorem november25_iff_modernTraceReversed {h g : Tensor4} (hg : h * g = 1)
    (B T : Tensor4) (kappa : ℝ) :
    B = -kappa • traceAdjustedSource h g T ↔
      traceReversed h g B = -kappa • T := by
  constructor
  · exact november25_to_modernTraceReversed hg B T kappa
  · exact modernTraceReversed_to_november25 hg B T kappa

#print axioms EinsteinSteps.E4.november25_iff_modernTraceReversed

end EinsteinSteps.E4
