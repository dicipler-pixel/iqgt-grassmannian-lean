import Mathlib

open Filter Function Set Topology MeasureTheory Metric Complex
open scoped Interval Real ENNReal Topology Pointwise

noncomputable section

namespace ChernLattice.OrderBound

/-- The logarithmic derivative of a finitely supported factorized rational function,
at a point away from its zero/pole support. -/
lemma logDeriv_factorizedRational {d : ℂ → ℤ} (hd : d.support.Finite) {z : ℂ}
    (hz : z ∉ d.support) :
    logDeriv (∏ᶠ u, (· - u) ^ d u) z =
      ∑ u ∈ hd.toFinset, (d u : ℂ) * (z - u)⁻¹ := by
  classical
  have hsub : (fun u ↦ (· - u) ^ d u).mulSupport ⊆ (hd.toFinset : Set ℂ) := by
    rw [FactorizedRational.mulSupport]
    intro u hu
    simpa using hu
  have hprod : (∏ᶠ u, (· - u) ^ d u) = ∏ u ∈ hd.toFinset, (· - u) ^ d u :=
    finprod_eq_prod_of_mulSupport_subset _ hsub
  change logDeriv (∏ᶠ u, (· - u) ^ d u) z = _
  rw [hprod, logDeriv_prod]
  · apply Finset.sum_congr rfl
    intro u hu
    have hdu : d u ≠ 0 := by simpa using hu
    have hzu : z - u ≠ 0 := sub_ne_zero.mpr (by rintro rfl; exact hz hdu)
    change logDeriv (fun x ↦ (x - u) ^ d u) z = _
    rw [logDeriv_fun_zpow (f := fun x : ℂ ↦ x - u) (by fun_prop)]
    simp [logDeriv_apply, zsmul_eq_mul]
  · intro u hu
    simp only [Pi.pow_apply]
    apply zpow_ne_zero
    have hdu : d u ≠ 0 := by simpa using hu
    exact sub_ne_zero.mpr (by rintro rfl; exact hz hdu)
  · intro u hu
    have hdu : d u ≠ 0 := by simpa using hu
    have hzu : z - u ≠ 0 := sub_ne_zero.mpr (by rintro rfl; exact hz hdu)
    apply DifferentiableAt.zpow (by fun_prop)
    exact Or.inl hzu

/-- Disk argument principle for a meromorphic function which is not locally zero and has
no zero or pole on the boundary circle. -/
theorem circleIntegral_logDeriv {f : ℂ → ℂ} (hf : Meromorphic f)
    (hfin : ∀ z, meromorphicOrderAt f z ≠ ⊤) {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hbd : ∀ z ∈ sphere c R, meromorphicOrderAt f z = 0) :
    (∮ z in C(c, R), logDeriv f z) = (2 * π * I : ℂ) *
      ∑ᶠ u, (MeromorphicOn.divisor f (closedBall c R) u : ℂ) := by
  classical
  let U : Set ℂ := ball c (R + 1)
  let D : ℂ → ℤ := MeromorphicOn.divisor f U
  have hUc : U ⊆ closedBall c (R + 1) := ball_subset_closedBall
  have hUd : MeromorphicOn f U := hf.meromorphicOn
  have hDfin : D.support.Finite := by
    exact (hf.meromorphicOn.divisor_support_finite_of_subset
      (isCompact_closedBall c (R + 1)) hUc)
  obtain ⟨g, hg, hg0, hfg⟩ := hUd.extract_zeros_poles (fun u ↦ hfin u) hDfin
  have hclosedU : closedBall c R ⊆ U := by
    intro z hz
    rw [mem_closedBall] at hz
    rw [mem_ball]
    linarith
  have hsphereU' : sphere c R ⊆ U := by
    intro z hz
    exact hclosedU (sphere_subset_closedBall hz)
  have hlinmer (u : ℂ) : MeromorphicOn (fun z : ℂ ↦ z - u) U := by fun_prop
  have hlinfin (u : ℂ) : ∀ z ∈ U, meromorphicOrderAt (fun w : ℂ ↦ w - u) z ≠ ⊤ := by
    intro z hz
    rw [(by fun_prop : AnalyticAt ℂ (fun w : ℂ ↦ w - u) z).meromorphicOrderAt_eq]
    by_cases hzu : z = u
    · subst z; rw [analyticOrderAt_id_sub_const_self]; simp
    · rw [analyticOrderAt_id_sub_const_of_ne hzu]; simp
  have hlogfac :=
    MeromorphicOn.logDeriv_finprod_zpow_eventuallyEq hDfin hlinmer hlinfin
  have hlogmul :=
    (FactorizedRational.meromorphicNFOn D U).meromorphicOn.logDeriv_mul_eventuallyEq
      hg.meromorphicOn (fun z hz ↦ FactorizedRational.meromorphicOrderAt_ne_top D)
      (fun z hz ↦ by
        rw [(hg z hz).meromorphicOrderAt_eq,
          (hg z hz).analyticOrderAt_eq_zero.mpr (hg0 ⟨z, hz⟩)]
        simp)
  have hlog : logDeriv f =ᶠ[codiscreteWithin U]
      (fun z ↦ (∑ᶠ u, D u • logDeriv (fun w : ℂ ↦ w - u) z) + logDeriv g z) := by
    filter_upwards [logDeriv_congr_codiscreteWithin isOpen_ball hfg, hlogfac, hlogmul]
      with z hz hfac hmul
    rw [hz]
    change logDeriv ((∏ᶠ u, (· - u) ^ D u) * g) z = _
    rw [hmul]
    simp only [Pi.add_apply]
    rw [hfac]
  have hlog_sphere : logDeriv f =ᶠ[codiscreteWithin (sphere c R)]
      (fun z ↦ (∑ᶠ u, D u • logDeriv (fun w : ℂ ↦ w - u) z) + logDeriv g z) :=
    codiscreteWithin_mono hsphereU' hlog
  rw [circleIntegral.circleIntegral_congr_codiscreteWithin
    (by simpa [abs_of_pos hR] using hlog_sphere) hR.ne']
  have hsum_eq : (fun z ↦ (∑ᶠ u, (D u : ℂ) * logDeriv (fun w : ℂ ↦ w - u) z)) =
      (fun z ↦ ∑ u ∈ hDfin.toFinset, (D u : ℂ) * (z - u)⁻¹) := by
    funext z
    rw [finsum_eq_sum_of_support_subset _ (s := hDfin.toFinset)]
    · apply Finset.sum_congr rfl
      intro u hu
      simp [logDeriv_apply, zsmul_eq_mul]
    · intro u hu
      simp only [Function.mem_support, ne_eq, Finite.mem_toFinset] at hu ⊢
      by_contra h
      have hDu : D u = 0 := by simpa using h
      exact hu (by simp [hDu])
  rw [circleIntegral.integral_congr
    (f := fun z ↦ (∑ᶠ u, (D u : ℂ) * logDeriv (fun w : ℂ ↦ w - u) z) + logDeriv g z)
    (g := fun z ↦ (∑ u ∈ hDfin.toFinset, (D u : ℂ) * (z - u)⁻¹) + logDeriv g z)
    hR.le (fun z hz ↦
      congrArg (fun q : ℂ ↦ q + logDeriv g z) (congrFun hsum_eq z))]
  have hu_sphere {u : ℂ} (hu : u ∈ hDfin.toFinset) : u ∉ sphere c R := by
    intro huR
    have hzero : meromorphicOrderAt f u = 0 := hbd u huR
    have hDu : D u = 0 := by
      simp [D, MeromorphicOn.divisor_apply hUd (hsphereU' huR), hzero]
    have : u ∉ D.support := by simpa [Function.mem_support] using hDu
    exact this (by simpa using hu)
  have hglog : AnalyticOnNhd ℂ (logDeriv g) U := by
    intro z hz
    exact (hg z hz).deriv.div (hg z hz) (hg0 ⟨z, hz⟩)
  have hgint : (∮ z in C(c, R), logDeriv g z) = 0 := by
    apply DiffContOnCl.circleIntegral_eq_zero hR.le
    exact hglog.differentiableOn.diffContOnCl_ball hclosedU
  have hinv (u : ℂ) (hu : u ∈ hDfin.toFinset) :
      (∮ z in C(c, R), (z - u)⁻¹) =
        if u ∈ closedBall c R then 2 * π * I else 0 := by
    by_cases huR : u ∈ ball c R
    · rw [circleIntegral.integral_sub_inv_of_mem_ball huR, if_pos (ball_subset_closedBall huR)]
    · have huout : u ∉ closedBall c R := by
        intro huc
        exact huR (((by simpa only [← Metric.ball_union_sphere] using huc) :
          u ∈ ball c R ∪ sphere c R).resolve_right (hu_sphere hu))
      rw [if_neg huout]
      apply DiffContOnCl.circleIntegral_eq_zero hR.le
      apply DifferentiableOn.diffContOnCl_ball (U := {u}ᶜ)
      · intro z hz
        exact ((by fun_prop : DifferentiableAt ℂ (fun w : ℂ ↦ w - u) z).inv
          (sub_ne_zero.mpr (by simpa using hz))).differentiableWithinAt
      · intro z hz
        simp only [mem_compl_iff, mem_singleton_iff]
        rintro rfl
        exact huout hz
  have hCi (u : ℂ) (hu : u ∈ hDfin.toFinset) :
      CircleIntegrable (fun z ↦ (z - u)⁻¹) c R :=
    circleIntegrable_sub_inv_iff.mpr (Or.inr (by simpa [abs_of_pos hR] using hu_sphere hu))
  have hgCi : CircleIntegrable (logDeriv g) c R :=
    (hglog.continuousOn.mono hsphereU').circleIntegrable hR.le
  rw [circleIntegral.integral_add, circleIntegral.integral_fun_sum, hgint, add_zero]
  · have hsupp : (fun u ↦ (MeromorphicOn.divisor f (closedBall c R) u : ℂ)).support ⊆
        (hDfin.toFinset : Set ℂ) := by
      intro u hu
      simp only [Function.mem_support, ne_eq, Finite.mem_toFinset] at hu ⊢
      have huR : u ∈ closedBall c R := by
        by_contra h
        have hz : MeromorphicOn.divisor f (closedBall c R) u = 0 := by
          simp [MeromorphicOn.divisor_def, h]
        exact hu (by simp [hz])
      have horder : (meromorphicOrderAt f u).untop₀ ≠ 0 := by
        rw [MeromorphicOn.divisor_apply hf.meromorphicOn huR] at hu
        exact_mod_cast hu
      simpa [D, MeromorphicOn.divisor_apply hUd (hclosedU huR)] using horder
    rw [finsum_eq_sum_of_support_subset _ hsupp, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro u hu
    rw [circleIntegral.integral_const_mul, hinv u hu]
    by_cases huR : u ∈ closedBall c R
    · simp only [huR, if_pos, MeromorphicOn.divisor_apply hf.meromorphicOn huR]
      change (D u : ℂ) * (2 * π * I) = (2 * π * I) * ((meromorphicOrderAt f u).untop₀ : ℂ)
      simp only [D, MeromorphicOn.divisor_apply hUd (hclosedU huR)]
      ring
    · simp [huR]
  · intro u hu
    exact (hCi u hu).const_mul _
  · have hsumCi : CircleIntegrable
        (∑ u ∈ hDfin.toFinset, (D u : ℂ) • fun z ↦ (z - u)⁻¹) c R :=
      CircleIntegrable.sum _ (fun u hu ↦ (hCi u hu).const_smul (a := (D u : ℂ)))
    apply (circleIntegrable_congr
      (f₁ := fun z ↦ ∑ u ∈ hDfin.toFinset, (D u : ℂ) * (z - u)⁻¹)
      (f₂ := ∑ u ∈ hDfin.toFinset, (D u : ℂ) • fun z ↦ (z - u)⁻¹) ?_).mpr hsumCi
    intro z hz
    simp
  · exact hgCi

/-- Normalized disk argument principle: the Cauchy integral of the logarithmic derivative
is exactly the total meromorphic order in the closed disk. -/
theorem normalized_circleIntegral_logDeriv {f : ℂ → ℂ} (hf : Meromorphic f)
    (hfin : ∀ z, meromorphicOrderAt f z ≠ ⊤) {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hbd : ∀ z ∈ sphere c R, meromorphicOrderAt f z = 0) :
    (2 * π * I : ℂ)⁻¹ • (∮ z in C(c, R), logDeriv f z) =
      ∑ᶠ u, (MeromorphicOn.divisor f (closedBall c R) u : ℂ) := by
  rw [circleIntegral_logDeriv hf hfin hR hbd, smul_eq_mul, ← mul_assoc,
    inv_mul_cancel₀ (by simp [Real.pi_ne_zero] : (2 * π * I : ℂ) ≠ 0), one_mul]

#print axioms circleIntegral_logDeriv
#print axioms normalized_circleIntegral_logDeriv

end ChernLattice.OrderBound
