import TorusRegular
import EllipticFibers
import LocalNormalForm
import Mathlib.Order.Filter.Cofinite

/-! # A good value with exactly two torus preimages -/

namespace ChernLattice.Global

open Filter Function Set Topology Polynomial OrderBound
open scoped Topology OnePoint

noncomputable section

lemma eventually_inv_mem_goodComplex (L : PeriodPair) :
    ∀ᶠ b in 𝓝[≠] (0 : ℂ), b⁻¹ ∈ goodComplex L := by
  have hcf : 𝓝[≠] (0 : ℂ) ≤ cofinite := by
    rw [le_cofinite_iff_eventually_ne]
    intro c
    by_cases hc : c = 0
    · subst c
      exact self_mem_nhdsWithin
    · have h0c : (0 : ℂ) ∈ ({c}ᶜ : Set ℂ) := by
        show (0 : ℂ) ≠ c
        exact Ne.symm hc
      have hnear : {c}ᶜ ∈ 𝓝 (0 : ℂ) := isOpen_compl_singleton.mem_nhds h0c
      filter_upwards [nhdsWithin_le_nhds hnear] with b hb
      simpa using hb
  have hinv : Tendsto (fun b : ℂ ↦ b⁻¹) (𝓝[≠] (0 : ℂ)) cofinite :=
    inv_injective.tendsto_cofinite.mono_left hcf
  have hb := hinv.eventually ((branchPoly L).rootSet_finite ℂ).eventually_cofinite_notMem
  filter_upwards [hb] with b hb
  rw [goodComplex_eq_rootSet_compl]
  exact hb

lemma analyticOrderAt_invWeierstrassP_zero (L : PeriodPair) :
    analyticOrderAt (fun w ↦ (L.weierstrassP w)⁻¹) 0 = (2 : ℕ) := by
  have ha := invWeierstrassP_analyticAt L (zero_mem _)
  have hm := invWeierstrassP_order L (zero_mem _)
  rw [ha.meromorphicOrderAt_eq] at hm
  generalize h : analyticOrderAt (fun w ↦ (L.weierstrassP w)⁻¹) 0 = r at hm ⊢
  cases r with
  | top => simp at hm
  | coe r =>
    simp only [ENat.map_natCast] at hm
    have hi : (r : ℤ) = (2 : ℤ) := WithTop.coe_inj.mp hm
    exact_mod_cast hi

lemma exists_goodComplex_natCard_torus_fiber_two (L : PeriodPair) :
    ∃ a : ℂ, a ∈ goodComplex L ∧
      Nat.card ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) = 2 := by
  classical
  obtain ⟨e, he0, he⟩ := isLocalHomeomorph_quotientMk L 0
  let T := e.source
  have hT : T ∈ 𝓝 (0 : ℂ) := e.open_source.mem_nhds he0
  have hTinj : Set.InjOn (fun z : ℂ ↦ (z : ComplexTorus L)) T := by
    intro z₁ hz₁ z₂ hz₂ hEq
    apply e.injOn hz₁ hz₂
    rw [← congrFun he z₁, ← congrFun he z₂]
    exact hEq
  have ha := invWeierstrassP_analyticAt L (zero_mem _)
  obtain ⟨S, hS, hST, hlocal⟩ :=
    OrderBound.exists_eventually_exact_pow_preimages_within ha (by simp)
      (analyticOrderAt_invWeierstrassP_zero L) hT
  obtain ⟨O, hOS, hOopen, h0O⟩ := mem_nhds_iff.mp hS
  let π : ℂ → ComplexTorus L := fun z ↦ (z : ComplexTorus L)
  let U : Set (ComplexTorus L) := π '' O
  have hUopen : IsOpen U := QuotientAddGroup.isOpenQuotientMap_mk.isOpenMap O hOopen
  have h0U : (0 : ComplexTorus L) ∈ U := ⟨0, h0O, rfl⟩
  let C : Set (OnePoint ℂ) := torusEllipticMap L '' Uᶜ
  have hCcompact : IsCompact C :=
    (hUopen.isClosed_compl.isCompact).image (continuous_torusEllipticMap L)
  have hinfC : (∞ : OnePoint ℂ) ∉ C := by
    rintro ⟨q, hqU, hq⟩
    have hq0 : q = 0 := (torusEllipticMap_eq_infty_iff L q).mp hq
    exact hqU (hq0 ▸ h0U)
  have hV : Cᶜ ∈ 𝓝 (∞ : OnePoint ℂ) := hCcompact.isClosed.isOpen_compl.mem_nhds hinfC
  have hinv : ∀ᶠ b in 𝓝[≠] (0 : ℂ), riemannInvFinite b ∈ Cᶜ := by
    have ht : Tendsto riemannInvFinite (𝓝[≠] (0 : ℂ)) (𝓝 (∞ : OnePoint ℂ)) := by
      rw [← riemannInvFinite_zero]
      exact continuous_riemannInvFinite.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    exact ht.eventually hV
  obtain ⟨b, ⟨⟨hlocalb, hbV⟩, hbGood⟩, hb0⟩ :=
    (((hlocal.and hinv).and (eventually_inv_mem_goodComplex L)).and
      self_mem_nhdsWithin).exists
  obtain ⟨R, hcard, hRroots, hRcomplete⟩ := hlocalb
  have hbne : b ≠ 0 := by simpa using hb0
  let a : ℂ := b⁻¹
  have hbV' : (a : OnePoint ℂ) ∈ Cᶜ := by
    rw [← riemannInvFinite_of_ne hbne]
    exact hbV
  let F : {z // z ∈ R} → ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) := fun z ↦ by
    have hz := hRroots z.1 z.2
    have hroot : (L.weierstrassP z.1)⁻¹ = b := hz.2
    have hval : L.weierstrassP z.1 = a := by
      have h := congrArg Inv.inv hroot
      simpa [a] using h
    have hzlat : z.1 ∉ L.lattice := by
      intro hmem
      rw [L.weierstrassP_coe ⟨z.1, hmem⟩] at hval
      exact hbne (inv_eq_zero.mp hval.symm)
    refine ⟨(z.1 : ComplexTorus L), ?_⟩
    change torusEllipticMap L (z.1 : ComplexTorus L) = (a : OnePoint ℂ)
    rw [torusEllipticMap_mk, ellipticMap_of_notMem L hzlat, hval]
  have hF_inj : Function.Injective F := by
    intro z₁ z₂ hEq
    apply Subtype.ext
    apply hTinj (hST (hRroots z₁.1 z₁.2).1) (hST (hRroots z₂.1 z₂.2).1)
    have hq := congrArg Subtype.val hEq
    change ((z₁.1 : ℂ) : ComplexTorus L) = ((z₂.1 : ℂ) : ComplexTorus L) at hq
    exact hq
  have hF_surj : Function.Surjective F := by
    intro q
    have hqV : (q.1 : ComplexTorus L) ∈ U := by
      by_contra hqU
      have hqC : (a : OnePoint ℂ) ∈ C := ⟨q.1, hqU, q.2⟩
      exact hbV' hqC
    obtain ⟨z, hzO, hzq⟩ := hqV
    have hzS : z ∈ S := hOS hzO
    have hqmap := q.2
    change torusEllipticMap L q.1 = (a : OnePoint ℂ) at hqmap
    rw [← hzq, torusEllipticMap_mk] at hqmap
    have hzlat : z ∉ L.lattice := by
      intro hmem
      rw [ellipticMap_of_mem L hmem] at hqmap
      simp at hqmap
    rw [ellipticMap_of_notMem L hzlat] at hqmap
    have hval : L.weierstrassP z = a := OnePoint.isOpenEmbedding_coe.injective hqmap
    have hroot : (L.weierstrassP z)⁻¹ = b := by
      calc
        (L.weierstrassP z)⁻¹ = a⁻¹ := congrArg Inv.inv hval
        _ = (b⁻¹)⁻¹ := rfl
        _ = b := inv_inv b
    have hzR : z ∈ R := hRcomplete z hzS hroot
    refine ⟨⟨z, hzR⟩, ?_⟩
    exact Subtype.ext hzq
  let E : {z // z ∈ R} ≃ ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) :=
    Equiv.ofBijective F ⟨hF_inj, hF_surj⟩
  refine ⟨a, hbGood, ?_⟩
  rw [← hcard]
  simpa using (Nat.card_congr E).symm

end
end ChernLattice.Global

#print axioms ChernLattice.Global.eventually_inv_mem_goodComplex
#print axioms ChernLattice.Global.analyticOrderAt_invWeierstrassP_zero
#print axioms ChernLattice.Global.exists_goodComplex_natCard_torus_fiber_two
