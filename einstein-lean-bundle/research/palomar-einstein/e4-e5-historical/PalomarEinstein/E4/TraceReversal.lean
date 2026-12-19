import PalomarEinstein.E4.Contraction
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum

/-!
# The trace correction of 25 November 1915

The historical source equation (2a)/(6), repeated as 1916 equation (53), is
kept distinct from the modern trace-reversed display.  These theorems prove
only their finite-matrix equivalence.  `B` is an abstract covariant matrix;
its curvature decomposition and covariant differential identities are outside
this module.  No trace-free-matter, metric-symmetry, or signature hypothesis is
used; the inverse identity and dimension four are essential.
-/

namespace PalomarEinstein.E4

open scoped BigOperators Matrix
open Matrix

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Einstein's matter source `Tᵢⱼ - (1/2) gᵢⱼ T`. -/
def traceAdjustedSource (h g T : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  T - (1 / 2 : ℝ) • contract h T • g

/-- The modern geometric side `Bᵢⱼ - (1/2) gᵢⱼ B`. -/
def traceReversed (h g B : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  B - (1 / 2 : ℝ) • contract h B • g

/-- The general-dimensional trace formula.  The `(2-n)/2` factor makes the
special role of dimension four explicit rather than hiding it in arithmetic. -/
theorem contract_traceAdjustedSource_dim {h g : Matrix ι ι ℝ}
    (hg : h * g = 1) (T : Matrix ι ι ℝ) :
    contract h (traceAdjustedSource h g T) =
      ((2 - (Fintype.card ι : ℝ)) / 2) * contract h T := by
  simp [traceAdjustedSource, hg]
  ring

/-- Contraction of the adjusted source in dimension four gives `-T`. -/
theorem contract_traceAdjustedSource {h g : Tensor4} (hg : h * g = 1)
    (T : Tensor4) : contract h (traceAdjustedSource h g T) = -contract h T := by
  have ht := contract_traceAdjustedSource_dim hg T
  norm_num at ht ⊢
  exact ht

/-- The scalar normalization forced by the November 25 source equation. -/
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

/-- The modern trace-reversed form implies the November source equation. -/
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

/-- Public key result: source normalization and modern trace reversal are
exactly equivalent in four dimensions under `h * g = 1`. -/
theorem november25_iff_modernTraceReversed {h g : Tensor4} (hg : h * g = 1)
    (B T : Tensor4) (kappa : ℝ) :
    B = -kappa • traceAdjustedSource h g T ↔
      traceReversed h g B = -kappa • T := by
  constructor
  · exact november25_to_modernTraceReversed hg B T kappa
  · exact modernTraceReversed_to_november25 hg B T kappa

#print axioms PalomarEinstein.E4.contract_traceAdjustedSource_dim
#print axioms PalomarEinstein.E4.november25_to_modernTraceReversed
#print axioms PalomarEinstein.E4.modernTraceReversed_to_november25
#print axioms PalomarEinstein.E4.november25_iff_modernTraceReversed

end
end PalomarEinstein.E4
