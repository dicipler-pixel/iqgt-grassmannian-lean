import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.Analysis.Analytic.Order
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.ComputeDegree

/-!
# Algebraic regularity of Weierstrass fibers

This module proves local simplicity at non-critical target values.  It does
not prove a global upper bound on the number of preimages.
-/

namespace ChernLattice.OrderBound

open Filter Function Set
open scoped Topology

noncomputable section

/-- The cubic whose value is `℘'²` on the complement of the period lattice. -/
def weierstrassCubic (L : PeriodPair) (a : ℂ) : ℂ :=
  4 * a ^ 3 - L.g₂ * a - L.g₃

@[simp] theorem derivWeierstrassP_sq_eq_cubic (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) :
    L.derivWeierstrassP z ^ 2 = weierstrassCubic L (L.weierstrassP z) :=
  L.derivWeierstrassP_sq z hz

/-- Away from the three possible critical values, `℘'` cannot vanish at a
point where `℘` takes the given target value. -/
theorem derivWeierstrassP_ne_zero_of_cubic_ne_zero
    (L : PeriodPair) {z a : ℂ} (hz : z ∉ L.lattice)
    (hza : L.weierstrassP z = a) (ha : weierstrassCubic L a ≠ 0) :
    L.derivWeierstrassP z ≠ 0 := by
  intro hd
  apply ha
  rw [← hza, ← derivWeierstrassP_sq_eq_cubic L hz, hd]
  norm_num

/-- Every preimage of a value at which the cubic is nonzero is a simple zero
of `℘ - a`.  Meromorphic orders lie in `WithTop ℤ`; the right side is the
canonical image of the integer one. -/
theorem meromorphicOrderAt_weierstrassP_sub_eq_one_of_cubic_ne_zero
    (L : PeriodPair) {z a : ℂ} (hz : z ∉ L.lattice)
    (hza : L.weierstrassP z = a) (ha : weierstrassCubic L a ≠ 0) :
    meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z = 1 := by
  have hf : AnalyticAt ℂ L.weierstrassP z := L.analyticOnNhd_weierstrassP z hz
  have hfa : AnalyticAt ℂ (fun w ↦ L.weierstrassP w - a) z := hf.sub analyticAt_const
  have hder : deriv (fun w ↦ L.weierstrassP w - a) z = L.derivWeierstrassP z := by
    have h := hf.differentiableAt.hasDerivAt.sub_const a
    rw [h.deriv, L.deriv_weierstrassP]
  have hd : deriv (fun w ↦ L.weierstrassP w - a) z ≠ 0 := by
    rw [hder]
    exact derivWeierstrassP_ne_zero_of_cubic_ne_zero L hz hza ha
  have hao : analyticOrderAt (fun w ↦ L.weierstrassP w - a) z = 1 :=
    hfa.analyticOrderAt_eq_one_of_zero_deriv_ne_zero (by simp [hza]) hd
  rw [hfa.meromorphicOrderAt_eq, hao]
  simp

/-- A point where both `℘ = a` and `℘' = 0` makes `a` a root of the
Weierstrass cubic. -/
theorem weierstrassCubic_eq_zero_of_derivWeierstrassP_eq_zero
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice)
    (hd : L.derivWeierstrassP z = 0) :
    weierstrassCubic L (L.weierstrassP z) = 0 := by
  rw [← derivWeierstrassP_sq_eq_cubic L hz, hd]
  norm_num

/-- A zero-derivative preimage has multiplicity at least two. -/
theorem two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero
    (L : PeriodPair) {z a : ℂ} (hz : z ∉ L.lattice)
    (hza : L.weierstrassP z = a) (hd : L.derivWeierstrassP z = 0) :
    (2 : WithTop ℤ) ≤ meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z := by
  let f : ℂ → ℂ := fun w ↦ L.weierstrassP w - a
  have hf : AnalyticAt ℂ L.weierstrassP z := L.analyticOnNhd_weierstrassP z hz
  have hfa : AnalyticAt ℂ f z := hf.sub analyticAt_const
  have hzero : f z = 0 := by simp [f, hza]
  have hder : deriv f z = L.derivWeierstrassP z := by
    have h := hf.differentiableAt.hasDerivAt.sub_const a
    dsimp only [f]
    rw [h.deriv, L.deriv_weierstrassP]
  have hderzero : deriv f z = 0 := hder.trans hd
  have h1 : (1 : ℕ∞) ≤ analyticOrderAt (deriv f) z :=
    Order.one_le_iff_ne_zero.mpr (hfa.deriv.analyticOrderAt_ne_zero.mpr hderzero)
  have hao : (2 : ℕ∞) ≤ analyticOrderAt f z := by
    have h := (analyticOrderAt_deriv_ge_iff (n := 1) hfa hzero).mp h1
    norm_num at h ⊢
    exact h
  rw [hfa.meromorphicOrderAt_eq]
  have hm : Monotone (ENat.map (fun n : ℕ ↦ (n : ℤ))) :=
    ENat.monotone_map_iff.mpr Nat.mono_cast
  simpa using hm hao

/-- At a non-lattice half-period the target value is a root of the
Weierstrass cubic and its local multiplicity is at least two. -/
theorem halfPeriod_cubic_eq_zero_and_two_le_order
    (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice) (h2z : 2 * z ∈ L.lattice) :
    weierstrassCubic L (L.weierstrassP z) = 0 ∧
      (2 : WithTop ℤ) ≤
        meromorphicOrderAt (fun w ↦ L.weierstrassP w - L.weierstrassP z) z := by
  have hd : L.derivWeierstrassP z = 0 := by
    have h := L.derivWeierstrassP_sub_coe z ⟨2 * z, h2z⟩
    have hzz : z - 2 * z = -z := by ring
    rw [hzz, L.derivWeierstrassP_neg] at h
    rw [← CharZero.eq_neg_self_iff]
    exact h.symm
  exact ⟨weierstrassCubic_eq_zero_of_derivWeierstrassP_eq_zero L hz hd,
    two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero L hz rfl hd⟩

open Polynomial

/-- The same cubic as a genuine complex polynomial. -/
def weierstrassCubicPolynomial (L : PeriodPair) : ℂ[X] :=
  C 4 * X ^ 3 - C L.g₂ * X - C L.g₃

@[simp] theorem eval_weierstrassCubicPolynomial (L : PeriodPair) (a : ℂ) :
    (weierstrassCubicPolynomial L).eval a = weierstrassCubic L a := by
  simp [weierstrassCubicPolynomial, weierstrassCubic]

theorem weierstrassCubicPolynomial_natDegree (L : PeriodPair) :
    (weierstrassCubicPolynomial L).natDegree = 3 := by
  unfold weierstrassCubicPolynomial
  compute_degree!

/-- There are at most three possible critical target values. -/
theorem exists_finset_criticalValues_card_le_three (L : PeriodPair) :
    ∃ s : Finset ℂ, s.card ≤ 3 ∧
      ∀ a : ℂ, weierstrassCubic L a = 0 ↔ a ∈ s := by
  classical
  let p := weierstrassCubicPolynomial L
  have hp : p ≠ 0 := by
    intro h
    have hd := weierstrassCubicPolynomial_natDegree L
    change p.natDegree = 3 at hd
    rw [h, natDegree_zero] at hd
    norm_num at hd
  refine ⟨p.roots.toFinset, ?_, fun a ↦ ?_⟩
  · calc
      p.roots.toFinset.card ≤ Multiset.card p.roots := Multiset.toFinset_card_le _
      _ ≤ p.natDegree := Polynomial.card_roots' p
      _ = 3 := weierstrassCubicPolynomial_natDegree L
  · rw [← eval_weierstrassCubicPolynomial L a]
    change p.eval a = 0 ↔ a ∈ p.roots.toFinset
    simpa only [Multiset.mem_toFinset, Polynomial.IsRoot] using
      (Polynomial.mem_roots (p := p) (a := a) hp).symm

#print axioms weierstrassCubic
#print axioms derivWeierstrassP_sq_eq_cubic
#print axioms derivWeierstrassP_ne_zero_of_cubic_ne_zero
#print axioms meromorphicOrderAt_weierstrassP_sub_eq_one_of_cubic_ne_zero
#print axioms weierstrassCubic_eq_zero_of_derivWeierstrassP_eq_zero
#print axioms two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero
#print axioms halfPeriod_cubic_eq_zero_and_two_le_order
#print axioms eval_weierstrassCubicPolynomial
#print axioms weierstrassCubicPolynomial_natDegree
#print axioms exists_finset_criticalValues_card_le_three

end
end ChernLattice.OrderBound
