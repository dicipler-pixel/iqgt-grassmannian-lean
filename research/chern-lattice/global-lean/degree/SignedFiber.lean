import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Order.Filter.Finite

/-!
# Signed fibers of compact covering maps

This file develops the finite-combinatorial part of the regular-value degree
argument.  It does not assume or define Brouwer degree.  A sign function is
supplied on the source and is required to be locally constant at the points
over the selected target set.  On a covering over that target, the signed
fiber sums are locally constant.  Compactness of the source is used only to
obtain finiteness of the discrete covering fibers.
-/

open Set Filter Topology
open scoped BigOperators

namespace SignedFiber

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

/-- The sum of source signs over the fiber above `x`.  The `finsum` is
ordinary finite summation when the fiber is finite; compact covering fibers
are finite by `finite_fiber` below. -/
noncomputable def signedFiber (f : E → X) (σ : E → ℤ) (x : X) : ℤ :=
  ∑ᶠ e : f ⁻¹' {x}, σ e.1

lemma finite_fiber [CompactSpace E] [T1Space X] {f : E → X} (hf : Continuous f)
    {J : Type*} [TopologicalSpace J] {x : X}
    (h : IsEvenlyCovered f x J) : Finite (f ⁻¹' {x}) := by
  have hclosed : IsClosed (f ⁻¹' {x}) := isClosed_singleton.preimage hf
  have hcompact : IsCompact (f ⁻¹' {x}) := hclosed.isCompact
  have hdiscrete : IsDiscrete (f ⁻¹' {x}) :=
    isDiscrete_iff_discreteTopology.mpr h.discreteTopology_fiber
  have hfiber : (f ⁻¹' {x}).Finite := hcompact.finite hdiscrete
  exact Set.finite_coe_iff.mpr hfiber

/-- Reindex a signed fiber by the fiber coordinate of a bundle
trivialization. -/
lemma signedFiber_eq_trivialization {f : E → X} {σ : E → ℤ}
    {J : Type*} [TopologicalSpace J] (t : Bundle.Trivialization J f)
    {x : X} (hx : x ∈ t.baseSet) :
    signedFiber f σ x = ∑ᶠ j : J, σ (t.toOpenPartialHomeomorph.symm (x, j)) := by
  let e := (t.preimageSingletonHomeomorph hx).symm
  calc
    signedFiber f σ x = ∑ᶠ p : f ⁻¹' {x}, σ p.1 := rfl
    _ = ∑ᶠ j : J, σ ((e j : f ⁻¹' {x}).1) := by
      symm
      exact finsum_comp_equiv e.toEquiv
        (f := fun p : f ⁻¹' {x} ↦ σ p.1)
    _ = ∑ᶠ j : J, σ (t.toOpenPartialHomeomorph.symm (x, j)) := by
      apply finsum_congr
      intro j
      rfl

/-- On a compact source, a covering has locally constant signed fiber sums
whenever the sign is locally constant at all source points above the selected
target set. -/
theorem isLocallyConstant_signedFiber [T2Space E] [CompactSpace E] [T1Space X]
    {f : E → X} {S : Set X} {σ : E → ℤ}
    (hf : Continuous f) (hcov : IsCoveringMapOn f S)
    (hσ : ∀ e : E, f e ∈ S → ∀ᶠ z in 𝓝 e, σ z = σ e) :
    IsLocallyConstant (fun x : S ↦ signedFiber f σ x.1) := by
  classical
  rw [IsLocallyConstant.iff_eventually_eq]
  rintro ⟨x, hxS⟩
  suffices hlocal : ∀ᶠ y in 𝓝 x, signedFiber f σ y = signedFiber f σ x by
    have hc : Tendsto (fun y : S ↦ (y : X)) (𝓝 ⟨x, hxS⟩) (𝓝 x) :=
      continuous_subtype_val.continuousAt
    exact hc.eventually hlocal
  have h := hcov x hxS
  haveI : Finite (f ⁻¹' {x}) := finite_fiber hf h
  rcases h with ⟨hI, U, hxU, hUopen, hfUopen, H, hH⟩
  cases isEmpty_or_nonempty (f ⁻¹' {x})
  · filter_upwards [hUopen.mem_nhds hxU] with y hyU
    haveI : IsEmpty (f ⁻¹' {y}) := ⟨fun e ↦ by
      have he : f e.1 = y := e.2
      have heU : f e.1 ∈ U := he.symm ▸ hyU
      exact isEmptyElim (H ⟨e.1, heU⟩).2⟩
    simp only [signedFiber, finsum_of_isEmpty]
  · let t : Bundle.Trivialization (f ⁻¹' {x}) f := by
      have h' : IsEvenlyCovered f x (f ⁻¹' {x}) :=
        ⟨hI, U, hxU, hUopen, hfUopen, H, hH⟩
      exact h'.toTrivialization
    have hxt : x ∈ t.baseSet := by
      exact IsEvenlyCovered.mem_toTrivialization_baseSet
        (⟨hI, U, hxU, hUopen, hfUopen, H, hH⟩ :
          IsEvenlyCovered f x (f ⁻¹' {x}))
    have hsign (j : f ⁻¹' {x}) : ∀ᶠ y in 𝓝 x,
        σ (t.toOpenPartialHomeomorph.symm (y, j)) =
          σ (t.toOpenPartialHomeomorph.symm (x, j)) := by
      have hcenter : f (t.toOpenPartialHomeomorph.symm (x, j)) = x :=
        t.proj_symm_apply' hxt
      have hlocal := hσ (t.toOpenPartialHomeomorph.symm (x, j))
        (hcenter.symm ▸ hxS)
      exact (t.continuousAt_symm_prodMk_left hxt).eventually hlocal
    have hsignAll : ∀ᶠ y in 𝓝 x, ∀ j : f ⁻¹' {x},
        σ (t.toOpenPartialHomeomorph.symm (y, j)) =
          σ (t.toOpenPartialHomeomorph.symm (x, j)) := by
      exact Filter.eventually_all.mpr hsign
    filter_upwards [t.open_baseSet.mem_nhds hxt, hsignAll] with y hyT hy
    rw [signedFiber_eq_trivialization t hyT,
      signedFiber_eq_trivialization t hxt]
    exact finsum_congr hy

/-- The signed fiber sum is constant on a preconnected subset of the
selected target set. -/
lemma apply_eq_of_isPreconnected [T2Space E] [CompactSpace E] [T1Space X]
    {f : E → X} {S : Set X} {σ : E → ℤ}
    (hf : Continuous f) (hcov : IsCoveringMapOn f S)
    (hσ : ∀ e : E, f e ∈ S → ∀ᶠ z in 𝓝 e, σ z = σ e)
    {A : Set S} (hA : IsPreconnected A) {x y : S} (hx : x ∈ A) (hy : y ∈ A) :
    signedFiber f σ x.1 = signedFiber f σ y.1 :=
  (isLocallyConstant_signedFiber hf hcov hσ).apply_eq_of_isPreconnected hA hx hy

#print axioms SignedFiber.finite_fiber
#print axioms SignedFiber.signedFiber_eq_trivialization
#print axioms SignedFiber.isLocallyConstant_signedFiber
#print axioms SignedFiber.apply_eq_of_isPreconnected

end SignedFiber
