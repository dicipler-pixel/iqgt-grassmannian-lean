import WeierstrassMultiplicity
import EllipticGlobal
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.IntervalCases

/-!
# Global upper order count for Weierstrass's function

Multiplicity is converted to a natural number only after proving that every
actual zero has order one or two.  The sum is over any finite set of regular
representatives whose classes in `ℂ/L` are pairwise distinct.  This is a
cell-independent upper count, with no infinite-sum or boundary convention.
-/

namespace ChernLattice.OrderBound

open Filter Function Set Topology
open scoped Topology BigOperators

noncomputable section

/-- Natural-valued multiplicity at a point.  At actual zeros the preceding
module proves that this is one or two, so the `WithTop ℤ` coercion is inert. -/
def zeroMultiplicity (L : PeriodPair) (a z : ℂ) : ℕ :=
  (meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z).untop₀.toNat

lemma zeroMultiplicity_le_two (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) {a : ℂ} (hzero : L.weierstrassP z = a) :
    zeroMultiplicity L a z ≤ 2 := by
  rcases meromorphicOrderAt_weierstrassP_sub_eq_one_or_two L hz
      (sub_eq_zero.mpr hzero) with h | h <;>
    simp [zeroMultiplicity, h]

lemma zeroMultiplicity_eq_one (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) {a : ℂ} (hzero : L.weierstrassP z = a)
    (hd : L.derivWeierstrassP z ≠ 0) : zeroMultiplicity L a z = 1 := by
  rw [zeroMultiplicity, meromorphicOrderAt_weierstrassP_sub_eq_one_of_deriv_ne_zero
    L hz (sub_eq_zero.mpr hzero) hd]
  simp

/-- A critical point of `℘` is a half-period, now that the equal-value and
equal-derivative period theorem is available. -/
theorem two_mul_mem_of_derivWeierstrassP_eq_zero (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) (hd : L.derivWeierstrassP z = 0) :
    2 * z ∈ L.lattice := by
  have hzn : -z ∉ L.lattice := by simpa using hz
  have hp := weierstrassP_sub_mem_of_eq_of_deriv_eq L hz hzn
    (L.weierstrassP_neg z).symm (by rw [L.derivWeierstrassP_neg, hd, neg_zero])
  have heq : -z - z = -(2 * z) := by ring
  rw [heq] at hp
  simpa using neg_mem hp

/-- The upper order count over every finite set of pairwise quotient-distinct
regular representatives of a finite Weierstrass fiber is at most two. -/
theorem sum_zeroMultiplicity_le_two (L : PeriodPair) (a : ℂ) (s : Finset ℂ)
    (hsreg : ∀ z ∈ s, z ∉ L.lattice)
    (hsval : ∀ z ∈ s, L.weierstrassP z = a)
    (hsinj : ∀ z ∈ s, ∀ w ∈ s,
      (z : ChernLattice.Global.ComplexTorus L) = (w : ℂ) → z = w) :
    ∑ z ∈ s, zeroMultiplicity L a z ≤ 2 := by
  classical
  by_cases hs0 : s = ∅
  · simp [hs0]
  obtain ⟨z, hzs⟩ := Finset.nonempty_iff_ne_empty.mpr hs0
  have hq_of_sub {u v : ℂ} (h : u - v ∈ L.lattice) :
      (u : ChernLattice.Global.ComplexTorus L) = (v : ℂ) :=
    QuotientAddGroup.eq_iff_sub_mem.mpr h
  by_cases hcrit : ∃ z ∈ s, L.derivWeierstrassP z = 0
  · obtain ⟨z, hzs, hdz⟩ := hcrit
    have htwo := two_mul_mem_of_derivWeierstrassP_eq_zero L (hsreg z hzs) hdz
    have hs : s = {z} := by
      apply Finset.eq_singleton_iff_unique_mem.mpr
      refine ⟨hzs, ?_⟩
      intro u hus
      rcases weierstrassP_eq_iff_sub_or_add_mem L (hsreg z hzs) (hsreg u hus)
          (by rw [hsval z hzs, hsval u hus]) with hsub | hadd
      · exact hsinj u hus z hzs (hq_of_sub hsub)
      · apply hsinj u hus z hzs
        apply hq_of_sub
        have h := sub_mem hadd htwo
        convert h using 1 <;> ring
    rw [hs]
    simpa using zeroMultiplicity_le_two L (hsreg z hzs) (hsval z hzs)
  · have hnz (u : ℂ) (hu : u ∈ s) : L.derivWeierstrassP u ≠ 0 := by
      intro hd
      exact hcrit ⟨u, hu, hd⟩
    have hm (u : ℂ) (hu : u ∈ s) : zeroMultiplicity L a u = 1 :=
      zeroMultiplicity_eq_one L (hsreg u hu) (hsval u hu) (hnz u hu)
    have hcard : s.card ≤ 2 := by
      by_cases hother : ∃ w ∈ s, w ≠ z
      · obtain ⟨w, hws, hwz⟩ := hother
        have hwplus : w + z ∈ L.lattice := by
          rcases weierstrassP_eq_iff_sub_or_add_mem L (hsreg z hzs) (hsreg w hws)
              (by rw [hsval z hzs, hsval w hws]) with hsub | hadd
          · exact False.elim (hwz (hsinj w hws z hzs (hq_of_sub hsub)))
          · exact hadd
        have hsub : s ⊆ {z, w} := by
          intro u hus
          rcases weierstrassP_eq_iff_sub_or_add_mem L (hsreg z hzs) (hsreg u hus)
              (by rw [hsval z hzs, hsval u hus]) with hd | ha
          · have : u = z := hsinj u hus z hzs (hq_of_sub hd)
            simp [this]
          · have huw : u = w := by
              apply hsinj u hus w hws
              apply hq_of_sub
              have h := sub_mem ha hwplus
              convert h using 1 <;> ring
            simp [huw]
        exact (Finset.card_le_card hsub).trans (by simp [Ne.symm hwz])
      · have hs : s = {z} := by
          apply Finset.eq_singleton_iff_unique_mem.mpr
          refine ⟨hzs, ?_⟩
          intro w hw
          by_contra hwz
          exact hother ⟨w, hw, hwz⟩
        simp [hs]
    calc
      ∑ u ∈ s, zeroMultiplicity L a u = ∑ _u ∈ s, 1 :=
        Finset.sum_congr rfl (fun u hu ↦ hm u hu)
      _ = s.card := by simp
      _ ≤ 2 := hcard

#print axioms zeroMultiplicity_le_two
#print axioms zeroMultiplicity_eq_one
#print axioms two_mul_mem_of_derivWeierstrassP_eq_zero
#print axioms sum_zeroMultiplicity_le_two

end
end ChernLattice.OrderBound
