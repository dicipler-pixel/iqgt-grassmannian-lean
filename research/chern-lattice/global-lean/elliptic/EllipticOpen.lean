import EllipticTopology
import RiemannSphere

/-! # Openness and surjectivity of the Weierstrass map on a complex torus -/

namespace ChernLattice.Global

open Filter Function Set Topology
open scoped Topology OnePoint

noncomputable section

private theorem nhds_le_map_of_homeomorph_comp {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : Y ≃ₜ Y)
    (f : X → Y) (x : X)
    (h : 𝓝 (e (f x)) ≤ map (e ∘ f) (𝓝 x)) : 𝓝 (f x) ≤ map f (𝓝 x) := by
  have hm : map e.symm (𝓝 (e (f x))) ≤
    map e.symm (map (e ∘ f) (𝓝 x)) := Filter.map_mono h
  have he := e.symm.map_nhds_eq (e (f x))
  rw [e.symm_apply_apply] at he
  rw [he] at hm
  simpa only [Filter.map_map, Function.comp_def, e.symm_apply_apply] using hm

/-- Finite-chart open mapping at every non-lattice point. -/
theorem nhds_le_map_ellipticMap_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) : 𝓝 (ellipticMap L z) ≤ map (ellipticMap L) (𝓝 z) := by
  have hopen :=
    (L.analyticOnNhd_weierstrassP z hz).eventually_constant_or_nhds_le_map_nhds.resolve_left
      (weierstrassP_not_eventually_const L hz)
  have heq : (fun w ↦ (L.weierstrassP w : OnePoint ℂ)) =ᶠ[𝓝 z] ellipticMap L := by
    filter_upwards [L.isClosed_lattice.isOpen_compl.mem_nhds hz] with w hw
    exact (ellipticMap_of_notMem L hw).symm
  calc
    𝓝 (ellipticMap L z) = 𝓝 (L.weierstrassP z : OnePoint ℂ) := by
      rw [ellipticMap_of_notMem L hz]
    _ = map OnePoint.some (𝓝 (L.weierstrassP z)) := OnePoint.nhds_coe_eq _
    _ ≤ map OnePoint.some (map L.weierstrassP (𝓝 z)) := map_mono hopen
    _ = map (fun w ↦ (L.weierstrassP w : OnePoint ℂ)) (𝓝 z) := by
      rw [Filter.map_map]
      rfl
    _ = map (ellipticMap L) (𝓝 z) := Filter.map_congr heq

/-- In the inverse pole chart, the elliptic map agrees with finite inclusion
of the analytic inverse Weierstrass function on a whole neighborhood. -/
theorem riemannInv_ellipticMap_pole_transition (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) :
    (riemannInvHomeomorph ∘ ellipticMap L) =ᶠ[𝓝 z]
      (fun w ↦ (((L.weierstrassP w)⁻¹ : ℂ) : OnePoint ℂ)) := by
  have htop : meromorphicOrderAt L.weierstrassP z ≠ ⊤ := by
    rw [weierstrassP_global_pole_order L hz]
    exact WithTop.coe_ne_top
  have hwpne : ∀ᶠ w in 𝓝[≠] z, L.weierstrassP w ≠ 0 :=
    (meromorphicOrderAt_ne_top_iff_eventually_ne_zero
      (L.meromorphic_weierstrassP z)).mp htop
  apply eventuallyEq_nhds_of_eventuallyEq_nhdsNE
  · filter_upwards [hwpne, self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (L.compl_lattice_sdiff_singleton_mem_nhds z)] with
      w hwne hwz hgood
    have hwlat : w ∉ L.lattice := by
      intro hwmem
      have hmem : w ∈ (L.lattice : Set ℂ) \ {z} := ⟨hwmem, by simpa using hwz⟩
      exact hgood hmem
    rw [Function.comp_apply, riemannInvHomeomorph_apply,
      ellipticMap_of_notMem L hwlat, riemannInv_coe_of_ne hwne]
  · rw [Function.comp_apply, riemannInvHomeomorph_apply,
      ellipticMap_of_mem L hz, riemannInv_infty, L.weierstrassP_coe ⟨z, hz⟩, inv_zero]

/-- Pole-chart open mapping at every lattice point. -/
theorem nhds_le_map_ellipticMap_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : 𝓝 (ellipticMap L z) ≤ map (ellipticMap L) (𝓝 z) := by
  apply nhds_le_map_of_homeomorph_comp riemannInvHomeomorph (ellipticMap L) z
  have hqz : (L.weierstrassP z)⁻¹ = 0 := by
    rw [L.weierstrassP_coe ⟨z, hz⟩, inv_zero]
  have hopen :=
    (invWeierstrassP_analyticAt L hz).eventually_constant_or_nhds_le_map_nhds.resolve_left
      (invWeierstrassP_not_eventually_const L hz)
  calc
    𝓝 (riemannInvHomeomorph (ellipticMap L z)) =
        𝓝 (((L.weierstrassP z)⁻¹ : ℂ) : OnePoint ℂ) := by
      rw [riemannInvHomeomorph_apply,
        ellipticMap_of_mem L hz, riemannInv_infty, hqz]
    _ = map OnePoint.some (𝓝 ((L.weierstrassP z)⁻¹)) := OnePoint.nhds_coe_eq _
    _ ≤ map OnePoint.some (map (fun w ↦ (L.weierstrassP w)⁻¹) (𝓝 z)) := map_mono hopen
    _ = map (fun w ↦ (((L.weierstrassP w)⁻¹ : ℂ) : OnePoint ℂ)) (𝓝 z) := by
      rw [Filter.map_map]
      rfl
    _ = map (riemannInvHomeomorph ∘ ellipticMap L) (𝓝 z) :=
      (Filter.map_congr (riemannInv_ellipticMap_pole_transition L hz)).symm

/-- The sphere-valued Weierstrass map is open on the whole complex plane,
including every pole. -/
theorem isOpenMap_ellipticMap (L : PeriodPair) : IsOpenMap (ellipticMap L) := by
  apply IsOpenMap.of_nhds_le
  intro z
  by_cases hz : z ∈ L.lattice
  · exact nhds_le_map_ellipticMap_of_mem L hz
  · exact nhds_le_map_ellipticMap_of_notMem L hz

/-- The elliptic map is open on the actual quotient torus. -/
theorem isOpenMap_torusEllipticMap (L : PeriodPair) :
    IsOpenMap (torusEllipticMap L) := by
  apply IsOpenMap.of_nhds_le
  intro q
  induction q using Quotient.inductionOn with
  | _ z =>
    calc
      𝓝 (torusEllipticMap L (z : ComplexTorus L)) = 𝓝 (ellipticMap L z) := rfl
      _ ≤ map (ellipticMap L) (𝓝 z) :=
        (isOpenMap_ellipticMap L).nhds_le z
      _ = map (torusEllipticMap L)
          (map (fun w : ℂ ↦ (w : ComplexTorus L)) (𝓝 z)) := by
        rw [Filter.map_map]
        rfl
      _ = map (torusEllipticMap L) (𝓝 (z : ComplexTorus L)) := by
        rw [QuotientAddGroup.isOpenQuotientMap_mk.map_nhds_eq]

/-- The Weierstrass map from the compact complex torus to the topological
Riemann sphere is surjective.  This uses open mapping and compactness, not a
fiber-cardinality or degree assumption. -/
theorem surjective_torusEllipticMap (L : PeriodPair) :
    Function.Surjective (torusEllipticMap L) := by
  have hopen : IsOpen (Set.range (torusEllipticMap L)) := by
    rw [← Set.image_univ]
    exact (isOpenMap_torusEllipticMap L) Set.univ isOpen_univ
  have hcompact : IsCompact (Set.range (torusEllipticMap L)) := by
    simpa only [Set.image_univ] using
      isCompact_univ.image (continuous_torusEllipticMap L)
  have huniv : Set.range (torusEllipticMap L) = Set.univ :=
    IsClopen.eq_univ ⟨hcompact.isClosed, hopen⟩ ⟨torusEllipticMap L 0, ⟨0, rfl⟩⟩
  exact Set.range_eq_univ.mp huniv

/-- Every point of the topological Riemann sphere has a plane representative
whose image is that point. -/
theorem ellipticMap_surjective_on_plane (L : PeriodPair) (a : OnePoint ℂ) :
    ∃ z : ℂ, ellipticMap L z = a := by
  obtain ⟨q, hq⟩ := surjective_torusEllipticMap L a
  induction q using Quotient.inductionOn with
  | _ z => exact ⟨z, hq⟩

#print axioms nhds_le_map_ellipticMap_of_notMem
#print axioms riemannInv_ellipticMap_pole_transition
#print axioms nhds_le_map_ellipticMap_of_mem
#print axioms isOpenMap_ellipticMap
#print axioms isOpenMap_torusEllipticMap
#print axioms surjective_torusEllipticMap
#print axioms ellipticMap_surjective_on_plane

end
end ChernLattice.Global
