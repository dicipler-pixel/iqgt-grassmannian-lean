import WeierstrassOrderCount
import EllipticFibers
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Exact global order count two for finite Weierstrass fibers

For every finite target value, this file produces an exhaustive finite set of
pairwise quotient-distinct representatives and proves that its multiplicity sum
is exactly two.  The set is `{z}` at a folded half-period class and `{z,-z}`
otherwise.  No preferred fundamental cell or quotient manifold structure is
needed in the statement.
-/

namespace ChernLattice.OrderBound

open Filter Function Set Topology
open scoped Topology BigOperators OnePoint

noncomputable section

private lemma deriv_ne_zero_of_meromorphicOrderAt_eq_one {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℂ f z) (hzero : f z = 0)
    (ho : meromorphicOrderAt f z = 1) : deriv f z ≠ 0 := by
  have hmap := ha.meromorphicOrderAt_eq
  rw [ho] at hmap
  cases hn : analyticOrderAt f z with
  | top => simp [hn] at hmap
  | coe n =>
      rw [hn, ENat.map_natCast] at hmap
      have hn1 : n = 1 := by
        have : (n : WithTop ℤ) = 1 := hmap.symm
        exact_mod_cast this
      rw [hn1] at hn
      have hj := (analyticOrderAt_eq_nat_iff_iteratedDeriv_eq_zero ha).mp hn
      simpa [iteratedDeriv_one] using hj.2

private lemma zeroMultiplicity_eq_two_of_deriv_eq_zero (L : PeriodPair)
    {z : ℂ} (hz : z ∉ L.lattice) {a : ℂ} (hzero : L.weierstrassP z = a)
    (hd : L.derivWeierstrassP z = 0) : zeroMultiplicity L a z = 2 := by
  have ha : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z :=
    (L.analyticOnNhd_weierstrassP z hz).sub analyticAt_const
  rcases meromorphicOrderAt_weierstrassP_sub_eq_one_or_two L hz
      (sub_eq_zero.mpr hzero) with ho | ho
  · have hd' := deriv_ne_zero_of_meromorphicOrderAt_eq_one ha
      (sub_eq_zero.mpr hzero) ho
    exfalso
    apply hd'
    simpa [L.deriv_weierstrassP] using hd
  · simp [zeroMultiplicity, ho]

/-- Exact global finite-fiber order count.  The produced finite set represents
every quotient point of the fiber, has no duplicate quotient classes, and its
multiplicity sum is exactly two. -/
theorem exists_exact_zeroMultiplicity_count (L : PeriodPair) (a : ℂ) :
    ∃ s : Finset ℂ,
      (∀ z ∈ s, z ∉ L.lattice) ∧
      (∀ z ∈ s, L.weierstrassP z = a) ∧
      (∀ z ∈ s, ∀ w ∈ s,
        (z : ChernLattice.Global.ComplexTorus L) = (w : ℂ) → z = w) ∧
      (∑ z ∈ s, zeroMultiplicity L a z = 2) ∧
      (∀ w : ℂ, w ∉ L.lattice → L.weierstrassP w = a →
        ∃ z ∈ s, (w : ChernLattice.Global.ComplexTorus L) = (z : ℂ)) := by
  classical
  obtain ⟨z, hz⟩ := ChernLattice.Global.ellipticMap_surjective_on_plane L (a : OnePoint ℂ)
  have hzlat : z ∉ L.lattice := by
    intro h
    rw [ChernLattice.Global.ellipticMap_of_mem L h] at hz
    exact OnePoint.infty_ne_coe a hz
  have hval : L.weierstrassP z = a := by
    rw [ChernLattice.Global.ellipticMap_of_notMem L hzlat] at hz
    exact OnePoint.coe_injective hz
  have hcover (w : ℂ) (hw : w ∉ L.lattice) (hwval : L.weierstrassP w = a) :
      w - z ∈ L.lattice ∨ w + z ∈ L.lattice :=
    weierstrassP_eq_iff_sub_or_add_mem L hzlat hw (by rw [hval, hwval])
  have hq_sub {u v : ℂ} (h : u - v ∈ L.lattice) :
      (u : ChernLattice.Global.ComplexTorus L) = (v : ℂ) :=
    QuotientAddGroup.eq_iff_sub_mem.mpr h
  by_cases hq : (z : ChernLattice.Global.ComplexTorus L) = ((-z : ℂ) : ℂ)
  · have htwo : 2 * z ∈ L.lattice := by
      have h := QuotientAddGroup.eq_iff_sub_mem.mp hq
      simpa [two_mul] using h
    have hd : L.derivWeierstrassP z = 0 :=
      ChernLattice.Global.derivWeierstrassP_eq_zero_of_two_mul_mem L htwo
    refine ⟨{z}, ?_, ?_, ?_, ?_, ?_⟩
    · intro u hu
      rw [Finset.mem_singleton] at hu
      simpa [hu] using hzlat
    · intro u hu
      rw [Finset.mem_singleton] at hu
      simpa [hu] using hval
    · intro u hu v hv
      simp only [Finset.mem_singleton] at hu hv
      intro _
      exact hu.trans hv.symm
    · simp only [Finset.sum_singleton]
      exact zeroMultiplicity_eq_two_of_deriv_eq_zero L hzlat hval hd
    · intro w hw hwval
      refine ⟨z, Finset.mem_singleton_self z, ?_⟩
      rcases hcover w hw hwval with hsub | hadd
      · exact hq_sub hsub
      · exact (hq_sub (by simpa using hadd)).trans hq.symm
  · have hd : L.derivWeierstrassP z ≠ 0 := by
      intro hd
      have htwo := two_mul_mem_of_derivWeierstrassP_eq_zero L hzlat hd
      apply hq
      have hsub : z - (-z) ∈ L.lattice := by simpa [two_mul] using htwo
      exact hq_sub hsub
    have hzn : -z ∉ L.lattice := by simpa using hzlat
    have hznegval : L.weierstrassP (-z) = a := by rw [L.weierstrassP_neg, hval]
    have hdneg : L.derivWeierstrassP (-z) ≠ 0 := by
      rw [L.derivWeierstrassP_neg]
      exact neg_ne_zero.mpr hd
    have hzneg : z ≠ -z := by
      intro heq
      apply hq
      exact congrArg (fun u : ℂ ↦ (u : ChernLattice.Global.ComplexTorus L)) heq
    refine ⟨{z, -z}, ?_, ?_, ?_, ?_, ?_⟩
    · intro u hu
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl
      · exact hzlat
      · exact hzn
    · intro u hu
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl
      · exact hval
      · exact hznegval
    · intro u hu v hv huv
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv
      rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
      · rfl
      · exact False.elim (hq huv)
      · exact False.elim (hq huv.symm)
      · rfl
    · rw [Finset.sum_pair hzneg, zeroMultiplicity_eq_one L hzlat hval hd,
        zeroMultiplicity_eq_one L hzn hznegval hdneg]
    · intro w hw hwval
      rcases hcover w hw hwval with hsub | hadd
      · exact ⟨z, by simp, hq_sub hsub⟩
      · exact ⟨-z, by simp, hq_sub (by simpa using hadd)⟩

#print axioms exists_exact_zeroMultiplicity_count

end
end ChernLattice.OrderBound
