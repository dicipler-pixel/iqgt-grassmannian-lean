import EllipticGlobal
import Mathlib.Analysis.Complex.OpenMapping
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Analytic

/-! # Topological and local-inverse facts for the actual Weierstrass map -/

namespace ChernLattice.Global

open Filter Function Set Topology
open scoped Topology OnePoint

noncomputable section

/-- The complement of the discrete period lattice is connected in `ℂ`. -/
theorem isConnected_compl_lattice (L : PeriodPair) :
    IsConnected (L.lattice : Set ℂ)ᶜ := by
  refine Set.Countable.isConnected_compl_of_one_lt_rank (by simp) ?_
  exact countable_of_Lindelof_of_discrete (X := L.lattice)

/-- The Weierstrass series is not locally constant at any regular point.
This excludes the alternative branch in the holomorphic open-mapping theorem. -/
theorem weierstrassP_not_eventually_const (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) : ¬ (∀ᶠ w in 𝓝 z, L.weierstrassP w = L.weierstrassP z) := by
  intro hlocal
  have heq : Set.EqOn L.weierstrassP (fun _ ↦ L.weierstrassP z)
      (L.lattice : Set ℂ)ᶜ :=
    L.analyticOnNhd_weierstrassP.eqOn_of_preconnected_of_eventuallyEq
      analyticOnNhd_const (isConnected_compl_lattice L).isPreconnected hz hlocal
  have hnear : ∀ᶠ w in 𝓝[≠] (0 : ℂ), L.weierstrassP w = L.weierstrassP z := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (L.compl_lattice_sdiff_singleton_mem_nhds 0)] with w hw0 hw
    apply heq
    intro hwlat
    exact hw ⟨hwlat, by simpa using hw0⟩
  have horder : meromorphicOrderAt L.weierstrassP 0 < 0 := by
    rw [weierstrassP_global_pole_order L (zero_mem _)]
    exact WithTop.coe_lt_coe.mpr (by norm_num)
  have hb := tendsto_cobounded_of_meromorphicOrderAt_neg horder
  rw [← tendsto_norm_atTop_iff_cobounded] at hb
  have hnorm : (fun w ↦ ‖L.weierstrassP w‖) =ᶠ[𝓝[≠] (0 : ℂ)]
      (fun _ ↦ ‖L.weierstrassP z‖) := hnear.mono (fun _ hw ↦ congrArg norm hw)
  have hc := hb.congr' hnorm
  exact not_tendsto_atTop_of_tendsto_nhds tendsto_const_nhds hc

/-- The inverse pole chart is not locally constant at a lattice point. -/
theorem invWeierstrassP_not_eventually_const (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) :
    ¬ (∀ᶠ w in 𝓝 z, (L.weierstrassP w)⁻¹ = (L.weierstrassP z)⁻¹) := by
  intro hlocal
  have hqz : (L.weierstrassP z)⁻¹ = 0 := by
    rw [L.weierstrassP_coe ⟨z, hz⟩, inv_zero]
  have hnear : ∀ᶠ w in 𝓝[≠] z, (L.weierstrassP w)⁻¹ = 0 := by
    filter_upwards [hlocal.filter_mono nhdsWithin_le_nhds] with w hw
    rw [hw, hqz]
  have htop : meromorphicOrderAt (fun w ↦ (L.weierstrassP w)⁻¹) z = ⊤ :=
    meromorphicOrderAt_eq_top_iff.mpr hnear
  rw [invWeierstrassP_order L hz] at htop
  exact WithTop.coe_ne_top htop

/-- At a non-lattice point with nonzero derivative, the Weierstrass series has
an analytic local inverse with both local inverse identities. -/
theorem exists_analytic_local_inverse (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) (hd : L.derivWeierstrassP z ≠ 0) :
    ∃ g : ℂ → ℂ,
      AnalyticAt ℂ g (L.weierstrassP z) ∧ g (L.weierstrassP z) = z ∧
      (∀ᶠ w in 𝓝 z, g (L.weierstrassP w) = w) ∧
      (∀ᶠ a in 𝓝 (L.weierstrassP z), L.weierstrassP (g a) = a) := by
  have ha : AnalyticAt ℂ L.weierstrassP z := L.analyticOnNhd_weierstrassP z hz
  have hd' : deriv L.weierstrassP z ≠ 0 := by
    rw [L.deriv_weierstrassP]
    exact hd
  let g := ha.hasStrictDerivAt.localInverse _ _ _ hd'
  refine ⟨g, ha.analyticAt_localInverse hd', ?_,
    ha.hasStrictDerivAt.eventually_left_inverse hd',
    ha.hasStrictDerivAt.eventually_right_inverse hd'⟩
  exact HasStrictFDerivAt.localInverse_apply_image ..

/-- The quotient by a full-rank period lattice is compact.  The proof uses a
compact fundamental parallelepiped, not a finite sampling premise. -/
instance complexTorusCompactSpace (L : PeriodPair) : CompactSpace (ComplexTorus L) := by
  rw [← isCompact_univ_iff]
  let f : ℂ → ComplexTorus L := fun z ↦ (z : ComplexTorus L)
  have hfcont : Continuous f := continuous_quotient_mk'
  have hper : ∀ z w, w ∈ L.lattice → f (z + w) = f z := by
    intro z w hw
    apply QuotientAddGroup.eq_iff_sub_mem.mpr
    simpa [f] using hw
  have hcompact : IsCompact (Set.range f) :=
    IsZLattice.isCompact_range_of_periodic L.lattice f hfcont hper
  have hsurj : Set.range f = Set.univ := by
    apply Set.range_eq_univ.mpr
    intro q
    induction q using Quotient.inductionOn with
    | _ z => exact ⟨z, rfl⟩
  rwa [hsurj] at hcompact

#print axioms isConnected_compl_lattice
#print axioms weierstrassP_not_eventually_const
#print axioms invWeierstrassP_not_eventually_const
#print axioms exists_analytic_local_inverse
#print axioms complexTorusCompactSpace

end
end ChernLattice.Global
