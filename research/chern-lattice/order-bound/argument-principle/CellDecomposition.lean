import Mathlib

open Filter Function Set Topology MeasureTheory Metric Complex
open scoped Interval Real ENNReal Topology Pointwise

noncomputable section

namespace ChernLattice.OrderBound

/-- A real basis gives a unique representation of every complex point as a fundamental-domain
representative minus a lattice translate. -/
def cellEquiv {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ ℂ) :
    (Submodule.span ℤ (Set.range b)) × (ZSpan.fundamentalDomain b) ≃ ℂ where
  toFun p := (p.2 : ℂ) - (p.1 : ℂ)
  invFun z := (-ZSpan.floor b z, ZSpan.fractRestrict b z)
  left_inv := by
    rintro ⟨ell, r⟩
    apply Prod.ext
    · have hu := (ZSpan.vadd_mem_fundamentalDomain b ell ((r : ℂ) - (ell : ℂ))).mp (by
        have he : (ell : ℂ) + ((r : ℂ) - (ell : ℂ)) = r := by abel
        change (ell : ℂ) + ((r : ℂ) - (ell : ℂ)) ∈ ZSpan.fundamentalDomain b
        rw [he]
        exact r.property)
      exact hu.symm
    · apply Subtype.ext
      change ZSpan.fract b ((r : ℂ) - (ell : ℂ)) = r
      rw [sub_eq_add_neg, ZSpan.fract_add_ZSpan b r (neg_mem ell.property),
        ZSpan.fract_eq_self.mpr r.property]
  right_inv := by
    intro z
    change ZSpan.fract b z - (-ZSpan.floor b z : ℂ) = z
    rw [ZSpan.fract_apply]
    simp only [NegMemClass.coe_neg, sub_neg_eq_add]
    abel

@[simp] theorem cellEquiv_apply {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ ℂ)
    (ell : Submodule.span ℤ (Set.range b)) (r : ZSpan.fundamentalDomain b) :
    cellEquiv b (ell, r) = (r : ℂ) - (ell : ℂ) := rfl

@[simp] theorem cellEquiv_symm_apply_fst {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ ℂ) (z : ℂ) :
    ((cellEquiv b).symm z).1 = -ZSpan.floor b z := rfl

@[simp] theorem cellEquiv_symm_apply_snd {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ ℂ) (z : ℂ) :
    (((cellEquiv b).symm z).2 : ℂ) = ZSpan.fract b z := rfl

#print axioms cellEquiv

end ChernLattice.OrderBound
