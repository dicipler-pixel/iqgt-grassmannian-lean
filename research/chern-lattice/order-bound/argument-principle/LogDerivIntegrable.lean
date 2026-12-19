import Mathlib

open Filter Function Set Topology MeasureTheory Metric Complex
open scoped Interval Real ENNReal Topology Pointwise

noncomputable section

namespace ChernLattice.OrderBound

lemma locallyIntegrable_inv_zero :
    LocallyIntegrable (fun z : ℂ ↦ z⁻¹) volume := by
  refine locallyIntegrable_of_norm_le_rpow (μ := volume) (C := 1) (α := 1)
    (by norm_num [Complex.finrank_real_complex]) (by norm_num [Complex.finrank_real_complex]) ?_
      measurable_inv.aestronglyMeasurable
  filter_upwards with z
  simp only [norm_inv, one_mul]
  rw [Real.rpow_neg_one]

lemma locallyIntegrable_sub_inv (u : ℂ) :
    LocallyIntegrable (fun z : ℂ ↦ (z - u)⁻¹) volume := by
  have h0 := locallyIntegrable_inv_zero
  rw [locallyIntegrable_iff] at h0 ⊢
  intro K hK
  let e : ℂ → ℂ := fun z ↦ z - u
  have hec : Continuous e := by fun_prop
  have hei : Function.Injective e := by
    intro z w h
    dsimp [e] at h
    simpa only [sub_add_cancel] using congrArg (fun x : ℂ ↦ x + u) h
  have hKe : IsCompact (e '' K) := hK.image hec
  have hbase := h0 (e '' K) hKe
  have hp := (measurePreserving_add_right volume (-u)).integrableOn_comp_preimage
    (measurableEmbedding_addRight (-u)) (f := fun z : ℂ ↦ z⁻¹) (s := e '' K)
  have hpe : e ⁻¹' (e '' K) = K := Set.preimage_image_eq K hei
  have heqe : (fun x : ℂ ↦ x + -u) = e := by
    funext x; simp [e, sub_eq_add_neg]
  rw [heqe, hpe] at hp
  simpa [e, Function.comp_def, sub_eq_add_neg] using hp.mpr hbase

/-- Local logarithmic-derivative decomposition away from a discrete set. -/
lemma logDeriv_eventuallyEq_decomp {f g : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (hUd : MeromorphicOn f U) (hfin : ∀ z, meromorphicOrderAt f z ≠ ⊤)
    (hg : AnalyticOnNhd ℂ g U) (hg0 : ∀ u : U, g u ≠ 0)
    (hDfin : (MeromorphicOn.divisor f U).support.Finite) :
    f =ᶠ[codiscreteWithin U]
        (∏ᶠ u, (· - u) ^ (MeromorphicOn.divisor f U) u) • g →
      logDeriv f =ᶠ[codiscreteWithin U] fun z ↦
        (∑ᶠ u, (MeromorphicOn.divisor f U u : ℂ) * logDeriv (fun w : ℂ ↦ w - u) z) +
          logDeriv g z := by
  intro hfg
  let D : ℂ → ℤ := MeromorphicOn.divisor f U
  have hlinmer (u : ℂ) : MeromorphicOn (fun z : ℂ ↦ z - u) U := by fun_prop
  have hlinfin (u : ℂ) : ∀ z ∈ U, meromorphicOrderAt (fun w : ℂ ↦ w - u) z ≠ ⊤ := by
    intro z hz
    rw [(by fun_prop : AnalyticAt ℂ (fun w : ℂ ↦ w - u) z).meromorphicOrderAt_eq]
    by_cases hzu : z = u
    · subst z; rw [analyticOrderAt_id_sub_const_self]; simp
    · rw [analyticOrderAt_id_sub_const_of_ne hzu]; simp
  have hlogfac := MeromorphicOn.logDeriv_finprod_zpow_eventuallyEq
    hDfin hlinmer hlinfin
  have hlogmul :=
    (FactorizedRational.meromorphicNFOn D U).meromorphicOn.logDeriv_mul_eventuallyEq
      hg.meromorphicOn (fun z hz ↦ FactorizedRational.meromorphicOrderAt_ne_top D)
      (fun z hz ↦ by
        rw [(hg z hz).meromorphicOrderAt_eq,
          (hg z hz).analyticOrderAt_eq_zero.mpr (hg0 ⟨z, hz⟩)]
        simp)
  filter_upwards [logDeriv_congr_codiscreteWithin hU hfg, hlogfac, hlogmul]
    with z hz hfac hmul
  rw [hz]
  change logDeriv ((∏ᶠ u, (· - u) ^ D u) * g) z = _
  rw [hmul]
  simp only [Pi.add_apply]
  rw [hfac]
  simp only [zsmul_eq_mul]

/-- Meromorphic logarithmic derivatives are locally area-integrable in the complex plane. -/
theorem locallyIntegrable_logDeriv {f : ℂ → ℂ} (hf : Meromorphic f)
    (hfin : ∀ z, meromorphicOrderAt f z ≠ ⊤) :
    LocallyIntegrable (logDeriv f) volume := by
  classical
  rw [locallyIntegrable_iff]
  intro K hK
  obtain ⟨R, hR, hKR⟩ := hK.isBounded.exists_pos_norm_lt
  let U : Set ℂ := ball 0 (R + 1)
  let D : ℂ → ℤ := MeromorphicOn.divisor f U
  have hKU : K ⊆ U := by
    intro z hz
    change z ∈ ball 0 (R + 1)
    rw [mem_ball_zero_iff]
    exact (hKR z hz).trans (by linarith)
  have hUd : MeromorphicOn f U := hf.meromorphicOn
  have hDfin : D.support.Finite := by
    exact hf.meromorphicOn.divisor_support_finite_of_subset
      (isCompact_closedBall 0 (R + 1)) ball_subset_closedBall
  obtain ⟨g, hg, hg0, hfg⟩ := hUd.extract_zeros_poles (fun u ↦ hfin u) hDfin
  have hlog := logDeriv_eventuallyEq_decomp isOpen_ball hUd hfin hg hg0 hDfin hfg
  have hlogK : logDeriv f =ᶠ[codiscreteWithin K] fun z ↦
      (∑ᶠ u, (D u : ℂ) * logDeriv (fun w : ℂ ↦ w - u) z) + logDeriv g z :=
    codiscreteWithin_mono hKU hlog
  have hsum_eq : (fun z ↦ (∑ᶠ u, (D u : ℂ) * logDeriv (fun w : ℂ ↦ w - u) z)) =
      (fun z ↦ ∑ u ∈ hDfin.toFinset, (D u : ℂ) * (z - u)⁻¹) := by
    funext z
    rw [finsum_eq_sum_of_support_subset _ (s := hDfin.toFinset)]
    · apply Finset.sum_congr rfl
      intro u hu
      simp [logDeriv_apply]
    · intro u hu
      simp only [Function.mem_support, ne_eq, Finite.mem_toFinset] at hu ⊢
      by_contra h
      have hDu : D u = 0 := by simpa using h
      exact hu (by simp [hDu])
  have hlogK' : logDeriv f =ᵐ[volume.restrict K] fun z ↦
      (∑ u ∈ hDfin.toFinset, (D u : ℂ) * (z - u)⁻¹) + logDeriv g z := by
    apply (ae_restrict_le_codiscreteWithin hK.measurableSet)
    filter_upwards [hlogK] with z hz
    rw [hz]
    exact congrArg (fun q : ℂ ↦ q + logDeriv g z) (congrFun hsum_eq z)
  have hglog : AnalyticOnNhd ℂ (logDeriv g) U := by
    intro z hz
    exact (hg z hz).deriv.div (hg z hz) (hg0 ⟨z, hz⟩)
  have hgint : IntegrableOn (logDeriv g) K volume :=
    (hglog.continuousOn.mono hKU).integrableOn_compact hK
  have hinv (u : ℂ) : IntegrableOn (fun z : ℂ ↦ (z - u)⁻¹) K volume :=
    (locallyIntegrable_sub_inv u).integrableOn_isCompact hK
  have hsum : IntegrableOn (fun z ↦ ∑ u ∈ hDfin.toFinset, (D u : ℂ) * (z - u)⁻¹) K volume := by
    apply integrable_finsetSum
    intro u hu
    exact (hinv u).const_mul _
  exact (hsum.add hgint).congr hlogK'.symm

#print axioms locallyIntegrable_logDeriv

end ChernLattice.OrderBound
