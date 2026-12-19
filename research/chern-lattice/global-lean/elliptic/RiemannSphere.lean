import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Analysis.Complex.Basic

/-! # The inversion homeomorphism of the topological Riemann sphere -/

namespace ChernLattice.Global

open Filter Function Set Topology
open scoped Topology OnePoint

noncomputable section

/-- Inversion in the finite chart, with the correct value at zero. -/
def riemannInvFinite (z : ℂ) : OnePoint ℂ := by
  classical
  exact if z = 0 then ∞ else ((z⁻¹ : ℂ) : OnePoint ℂ)

/-- Inversion on the one-point compactification of `ℂ`, exchanging zero and
infinity. -/
def riemannInv (x : OnePoint ℂ) : OnePoint ℂ :=
  x.elim ((0 : ℂ) : OnePoint ℂ) riemannInvFinite

@[simp] theorem riemannInv_infty : riemannInv (∞ : OnePoint ℂ) = ((0 : ℂ) : OnePoint ℂ) := rfl

@[simp] theorem riemannInv_zero : riemannInv ((0 : ℂ) : OnePoint ℂ) = ∞ := by
  simp [riemannInv, riemannInvFinite]

@[simp] theorem riemannInv_coe_of_ne {z : ℂ} (hz : z ≠ 0) :
    riemannInv (z : OnePoint ℂ) = ((z⁻¹ : ℂ) : OnePoint ℂ) := by
  simp [riemannInv, riemannInvFinite, hz]

@[simp] theorem riemannInvFinite_zero : riemannInvFinite 0 = ∞ := by
  simp [riemannInvFinite]

@[simp] theorem riemannInvFinite_of_ne {z : ℂ} (hz : z ≠ 0) :
    riemannInvFinite z = ((z⁻¹ : ℂ) : OnePoint ℂ) := by
  simp [riemannInvFinite, hz]

@[simp] theorem riemannInv_coe_zero : riemannInv ((0 : ℂ) : OnePoint ℂ) = ∞ :=
  riemannInv_zero

/-- Continuity of finite-chart inversion, including its zero pole. -/
theorem continuous_riemannInvFinite : Continuous riemannInvFinite := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z = 0
  · subst z
    rw [continuousAt_iff_punctured_nhds, riemannInvFinite_zero]
    have hb := tendsto_inv₀_nhdsNE_zero (α := ℂ)
    rw [Metric.cobounded_eq_cocompact, ← Filter.coclosedCompact_eq_cocompact] at hb
    apply OnePoint.tendsto_coe_infty.comp hb |>.congr'
    filter_upwards [self_mem_nhdsWithin] with w hw
    exact (riemannInvFinite_of_ne hw).symm
  · have hc : ContinuousAt (fun w : ℂ ↦ ((w⁻¹ : ℂ) : OnePoint ℂ)) z :=
      OnePoint.continuous_coe.continuousAt.comp (continuousAt_inv₀ hz)
    apply hc.congr_of_eventuallyEq
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds hz] with w hw
    exact riemannInvFinite_of_ne hw

/-- Riemann-sphere inversion is continuous at infinity and at every finite
point, hence globally continuous. -/
theorem continuous_riemannInv : Continuous riemannInv := by
  rw [OnePoint.continuous_iff]
  constructor
  · change Tendsto riemannInvFinite (coclosedCompact ℂ) (𝓝 ((0 : ℂ) : OnePoint ℂ))
    have hb : Tendsto (fun z : ℂ ↦ z⁻¹) (coclosedCompact ℂ) (𝓝 0) := by
      rw [Filter.coclosedCompact_eq_cocompact, ← Metric.cobounded_eq_cocompact]
      exact tendsto_inv₀_cobounded
    have hc := (OnePoint.continuous_coe.tendsto (0 : ℂ)).comp hb
    apply hc.congr'
    filter_upwards [isCompact_singleton.compl_mem_coclosedCompact_of_isClosed
      isClosed_singleton] with z hz
    exact (riemannInvFinite_of_ne hz).symm
  · exact continuous_riemannInvFinite

/-- Inversion is an involutive homeomorphism of the topological Riemann
sphere. -/
def riemannInvHomeomorph : OnePoint ℂ ≃ₜ OnePoint ℂ where
  toFun := riemannInv
  invFun := riemannInv
  left_inv x := by
    induction x using OnePoint.rec with
    | infty => simp
    | coe z =>
      by_cases hz : z = 0
      · subst z
        simp
      · simp [hz]
  right_inv x := by
    induction x using OnePoint.rec with
    | infty => simp
    | coe z =>
      by_cases hz : z = 0
      · subst z
        simp
      · simp [hz]
  continuous_toFun := continuous_riemannInv
  continuous_invFun := continuous_riemannInv

@[simp] theorem riemannInvHomeomorph_apply (x : OnePoint ℂ) :
    riemannInvHomeomorph x = riemannInv x := rfl

#print axioms riemannInv_infty
#print axioms riemannInv_zero
#print axioms riemannInv_coe_of_ne
#print axioms riemannInvFinite_zero
#print axioms riemannInvFinite_of_ne
#print axioms riemannInv_coe_zero
#print axioms riemannInvHomeomorph_apply
#print axioms continuous_riemannInvFinite
#print axioms continuous_riemannInv
#print axioms riemannInvHomeomorph

end
end ChernLattice.Global
