import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.SetTheory.Cardinal.NatCard

/-! # Cardinality of fibers of a compact covering -/

namespace OrderBound

open Set Filter Topology

noncomputable section

lemma finite_fiber_of_compact_covering {E X : Type*}
    [TopologicalSpace E] [CompactSpace E] [TopologicalSpace X] [T1Space X]
    {f : E → X} (hf : Continuous f) {J : Type*} [TopologicalSpace J] {x : X}
    (h : IsEvenlyCovered f x J) : Finite (f ⁻¹' {x}) := by
  have hclosed : IsClosed (f ⁻¹' {x}) := isClosed_singleton.preimage hf
  have hcompact : IsCompact (f ⁻¹' {x}) := hclosed.isCompact
  have hdiscrete : IsDiscrete (f ⁻¹' {x}) :=
    isDiscrete_iff_discreteTopology.mpr h.discreteTopology_fiber
  exact Set.finite_coe_iff.mpr (hcompact.finite hdiscrete)

/-- The cardinality of a compact covering fiber is locally constant on the
covered part of the target. -/
lemma isLocallyConstant_natCard_fiber {E X : Type*}
    [TopologicalSpace E] [T2Space E] [CompactSpace E]
    [TopologicalSpace X] [T1Space X]
    {f : E → X} {S : Set X} (hf : Continuous f) (hcov : IsCoveringMapOn f S) :
    IsLocallyConstant (fun x : S ↦ Nat.card (f ⁻¹' {x.1})) := by
  classical
  rw [IsLocallyConstant.iff_eventually_eq]
  rintro ⟨x, hxS⟩
  suffices hlocal : ∀ᶠ y in 𝓝 x, Nat.card (f ⁻¹' {y}) = Nat.card (f ⁻¹' {x}) by
    have hc : Tendsto (fun y : S ↦ (y : X)) (𝓝 ⟨x, hxS⟩) (𝓝 x) :=
      continuous_subtype_val.continuousAt
    exact hc.eventually hlocal
  have h := hcov x hxS
  have ht0 : IsEvenlyCovered f x (f ⁻¹' {x}) := h.to_isEvenlyCovered_preimage
  haveI : Finite (f ⁻¹' {x}) := finite_fiber_of_compact_covering hf h
  rcases h with ⟨hI, U, hxU, hUopen, hfUopen, H, hH⟩
  cases isEmpty_or_nonempty (f ⁻¹' {x})
  · filter_upwards [hUopen.mem_nhds hxU] with y hyU
    haveI : IsEmpty (f ⁻¹' {y}) := ⟨fun e ↦ by
      have he : f e.1 = y := e.2
      have heU : f e.1 ∈ U := he.symm ▸ hyU
      exact isEmptyElim (H ⟨e.1, heU⟩).2⟩
    simp
  · let t : Bundle.Trivialization (f ⁻¹' {x}) f := ht0.toTrivialization
    have hxt : x ∈ t.baseSet := ht0.mem_toTrivialization_baseSet
    filter_upwards [t.open_baseSet.mem_nhds hxt] with y hyT
    let e : (f ⁻¹' {x}) ≃ₜ (f ⁻¹' {y}) :=
      (t.preimageSingletonHomeomorph hxt).trans (t.preimageSingletonHomeomorph hyT).symm
    exact Nat.card_congr e.symm.toEquiv

lemma natCard_fiber_eq_of_isPreconnected {E X : Type*}
    [TopologicalSpace E] [T2Space E] [CompactSpace E]
    [TopologicalSpace X] [T1Space X]
    {f : E → X} {S : Set X} (hf : Continuous f) (hcov : IsCoveringMapOn f S)
    {A : Set S} (hA : IsPreconnected A) {x y : S} (hx : x ∈ A) (hy : y ∈ A) :
    Nat.card (f ⁻¹' {x.1}) = Nat.card (f ⁻¹' {y.1}) :=
  (isLocallyConstant_natCard_fiber hf hcov).apply_eq_of_isPreconnected hA hx hy

end
end OrderBound

#print axioms OrderBound.finite_fiber_of_compact_covering
#print axioms OrderBound.isLocallyConstant_natCard_fiber
#print axioms OrderBound.natCard_fiber_eq_of_isPreconnected
