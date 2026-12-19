import Mathlib
import CellDecomposition

open Filter Function Set Topology MeasureTheory Metric Complex
open scoped Interval Real ENNReal Topology Pointwise

noncomputable section

namespace ChernLattice.OrderBound

lemma meromorphicOrderAt_eq_of_lattice_periodic {ι : Type*} [Fintype ι]
    {b : Module.Basis ι ℝ ℂ} {f : ℂ → ℂ}
    (hper : ∀ ell : Submodule.span ℤ (Set.range b), ∀ z, f ((ell : ℂ) + z) = f z)
    (ell : Submodule.span ℤ (Set.range b)) (z : ℂ) :
    meromorphicOrderAt f ((ell : ℂ) + z) = meromorphicOrderAt f z := by
  have hfun : f ∘ (· + (ell : ℂ)) = f := by
    funext w
    change f (w + (ell : ℂ)) = f w
    rw [add_comm, hper]
  rw [add_comm ((ell : ℂ)) z,
    ← (meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt
      (c := (ell : ℂ)) (x := z) (f := f)), hfun]

/-- More useful formulation without an automatic meromorphy side goal. -/
lemma divisor_univ_periodic {ι : Type*} [Fintype ι]
    {b : Module.Basis ι ℝ ℂ} {f : ℂ → ℂ} (hf : Meromorphic f)
    (hper : ∀ ell : Submodule.span ℤ (Set.range b), ∀ z, f ((ell : ℂ) + z) = f z)
    (ell : Submodule.span ℤ (Set.range b)) (z : ℂ) :
    MeromorphicOn.divisor f Set.univ ((ell : ℂ) + z) = MeromorphicOn.divisor f Set.univ z := by
  simp only [MeromorphicOn.divisor_apply hf.meromorphicOn (Set.mem_univ _)]
  rw [meromorphicOrderAt_eq_of_lattice_periodic hper]

lemma integral_indicator_translate_sum {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℝ ℂ) (r : ℂ) (R : ℝ) :
    (∑' ell : Submodule.span ℤ (Set.range b),
      ∫ c in ZSpan.fundamentalDomain b,
        (closedBall r R).indicator (fun _ ↦ (1 : ℂ)) ((ell : ℂ) + c)) =
      (volume.real (closedBall r R) : ℂ) := by
  let L := Submodule.span ℤ (Set.range b)
  letI : VAddInvariantMeasure L ℂ volume := ⟨fun ell s hs ↦ by
    change volume ((fun x : ℂ ↦ (ell : ℂ) + x) ⁻¹' s) = volume s
    exact (measurePreserving_add_left volume (ell : ℂ)).measure_preimage hs.nullMeasurableSet⟩
  have hglobal : Integrable ((closedBall r R).indicator (fun _ ↦ (1 : ℂ))) volume :=
    (integrable_indicator_iff measurableSet_closedBall).mpr
      (continuousOn_const.integrableOn_compact (isCompact_closedBall r R))
  have h := (ZSpan.isAddFundamentalDomain b volume).integral_eq_tsum''
    ((closedBall r R).indicator (fun _ ↦ (1 : ℂ))) hglobal
  have hleft : (∫ w, (closedBall r R).indicator (fun _ ↦ (1 : ℂ)) w ∂volume) =
      (volume.real (closedBall r R) : ℂ) := by
    simpa using (integral_indicator_const (μ := (volume : Measure ℂ)) (1 : ℂ)
      measurableSet_closedBall)
  rw [hleft] at h
  have hv : ∀ ell : Submodule.span ℤ (Set.range b), ∀ c : ℂ,
      ((ell +ᵥ c : ℂ) = (ell : ℂ) + c) := fun _ _ ↦ rfl
  simpa only [hv] using h.symm

lemma finite_lattice_translates_of_isBounded {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℝ ℂ) {V : Set ℂ} (hV : Bornology.IsBounded V)
    {D : Set ℂ} (hD : Bornology.IsBounded D) :
    {ell : Submodule.span ℤ (Set.range b) | ∃ c ∈ D, (ell : ℂ) + c ∈ V}.Finite := by
  let L := Submodule.span ℤ (Set.range b)
  have hbd : Bornology.IsBounded (V - D) := hV.sub hD
  letI : DiscreteTopology L := by dsimp [L]; infer_instance
  have hclosed : IsClosed (L : Set ℂ) :=
    AddSubgroup.isClosed_of_discreteTopology (U := L.toAddSubgroup)
  have hfin : ((V - D) ∩ (L : Set ℂ)).Finite :=
    Metric.finite_isBounded_inter_isClosed DiscreteTopology.isDiscrete hbd hclosed
  apply Set.Finite.of_finite_image (f := ((↑) : L → ℂ))
  · apply hfin.subset
    rintro _ ⟨ell, hu, rfl⟩
    rcases hu with ⟨c, hcD, hcV⟩
    refine ⟨?_, ell.property⟩
    exact Set.mem_sub.mpr ⟨(ell : ℂ) + c, hcV, c, hcD, by abel⟩
  · exact Subtype.coe_injective.injOn

lemma summable_integral_indicator_translate {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℝ ℂ) (r : ℂ) (R : ℝ) :
    Summable (fun ell : Submodule.span ℤ (Set.range b) ↦
      ∫ c in ZSpan.fundamentalDomain b,
        (closedBall r R).indicator (fun _ ↦ (1 : ℂ)) ((ell : ℂ) + c)) := by
  let D := ZSpan.fundamentalDomain b
  let L := Submodule.span ℤ (Set.range b)
  let S : Set L := {ell | ∃ c ∈ D, (ell : ℂ) + c ∈ closedBall r R}
  have hS : S.Finite := finite_lattice_translates_of_isBounded b isBounded_closedBall
    (ZSpan.fundamentalDomain_isBounded b)
  apply summable_of_ne_finset_zero (s := hS.toFinset)
  intro ell hell
  apply integral_eq_zero_of_ae
  filter_upwards [self_mem_ae_restrict (ZSpan.fundamentalDomain_measurableSet b)] with c hc
  simp only [Pi.zero_apply]
  apply Set.indicator_of_notMem
  intro hcB
  have heS : ell ∈ S := ⟨c, hc, hcB⟩
  exact hell (by simpa using heS)

#print axioms integral_indicator_translate_sum
#print axioms summable_integral_indicator_translate

end ChernLattice.OrderBound

namespace ChernLattice.OrderBound

lemma cell_mem_disk_iff {ι : Type*} [Fintype ι]
    (ell : ℂ) (r c : ℂ) (R : ℝ) :
    r - ell ∈ closedBall c R ↔ ell + c ∈ closedBall r R := by
  simp only [mem_closedBall, dist_eq_norm]
  rw [show (r - ell) - c = -((ell + c) - r) by abel, norm_neg]

lemma integrable_closedBall_indicator (r : ℂ) (R : ℝ) :
    Integrable ((closedBall r R).indicator (fun _ ↦ (1 : ℂ))) volume :=
  (integrable_indicator_iff measurableSet_closedBall).mpr
    (continuousOn_const.integrableOn_compact (isCompact_closedBall r R))

end ChernLattice.OrderBound
