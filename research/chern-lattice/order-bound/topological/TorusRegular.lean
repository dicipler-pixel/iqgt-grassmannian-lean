import EllipticOpen
import FiniteCovering
import Mathlib.Topology.Covering.Quotient
import Mathlib.Algebra.Polynomial.Roots

/-! # The regular part of the actual Weierstrass torus map -/

namespace ChernLattice.Global

open Filter Function Set Topology Polynomial
open scoped Topology OnePoint

noncomputable section

/-- The quotient by the closed period subgroup is Hausdorff. -/
instance complexTorusT2Space (L : PeriodPair) : T2Space (ComplexTorus L) := by
  letI : IsClosed (L.lattice.toAddSubgroup : Set ℂ) := L.isClosed_lattice
  infer_instance

/-- The cubic whose roots contain every finite critical value of `℘`. -/
def branchPoly (L : PeriodPair) : ℂ[X] :=
  C 4 * X ^ 3 - C L.g₂ * X - C L.g₃

lemma branchPoly_ne_zero (L : PeriodPair) : branchPoly L ≠ 0 := by
  intro h
  have hc := congrArg (fun p : ℂ[X] ↦ p.coeff 3) h
  norm_num [branchPoly] at hc

lemma eval_branchPoly (L : PeriodPair) (a : ℂ) :
    (branchPoly L).eval a = 4 * a ^ 3 - L.g₂ * a - L.g₃ := by
  simp [branchPoly]

/-- The connected set of finite values at which every fiber point is regular. -/
def goodComplex (L : PeriodPair) : Set ℂ := {a | (branchPoly L).eval a ≠ 0}

lemma goodComplex_eq_rootSet_compl (L : PeriodPair) :
    goodComplex L = ((branchPoly L).rootSet ℂ)ᶜ := by
  ext a
  simp [goodComplex, Polynomial.mem_rootSet_of_ne (branchPoly_ne_zero L), aeval_def]

lemma isOpen_goodComplex (L : PeriodPair) : IsOpen (goodComplex L) := by
  exact isOpen_ne_fun (by fun_prop) continuous_const

lemma isConnected_goodComplex (L : PeriodPair) : IsConnected (goodComplex L) := by
  rw [goodComplex_eq_rootSet_compl]
  exact Set.Countable.isConnected_compl_of_one_lt_rank (by simp)
    ((branchPoly L).rootSet_finite ℂ).countable

/-- Same regular values as a subset of the topological Riemann sphere. -/
def goodValues (L : PeriodPair) : Set (OnePoint ℂ) := OnePoint.some '' goodComplex L

lemma isOpen_goodValues (L : PeriodPair) : IsOpen (goodValues L) :=
  OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_goodComplex L)

lemma isPreconnected_goodValues (L : PeriodPair) : IsPreconnected (goodValues L) :=
  (isConnected_goodComplex L).isPreconnected.image OnePoint.some
    OnePoint.continuous_coe.continuousOn

/-- Plane representatives mapping to a good finite value. -/
def regularPlane (L : PeriodPair) : Set ℂ := ellipticMap L ⁻¹' goodValues L

lemma isOpen_regularPlane (L : PeriodPair) : IsOpen (regularPlane L) :=
  (isOpen_goodValues L).preimage (continuous_ellipticMap L)

lemma regularPlane_notMem {L : PeriodPair} {z : ℂ} (hz : z ∈ regularPlane L) :
    z ∉ L.lattice := by
  intro hzlat
  obtain ⟨a, ha, hza⟩ := hz
  rw [ellipticMap_of_mem L hzlat] at hza
  simp at hza

lemma regularPlane_eval_ne {L : PeriodPair} {z : ℂ} (hz : z ∈ regularPlane L) :
    (branchPoly L).eval (L.weierstrassP z) ≠ 0 := by
  have hzlat := regularPlane_notMem hz
  obtain ⟨a, ha, hza⟩ := hz
  rw [ellipticMap_of_notMem L hzlat] at hza
  have ha' : a = L.weierstrassP z := OnePoint.isOpenEmbedding_coe.injective hza
  rw [← ha']
  exact ha

lemma regularPlane_deriv_ne {L : PeriodPair} {z : ℂ} (hz : z ∈ regularPlane L) :
    L.derivWeierstrassP z ≠ 0 := by
  intro hd
  have hzlat := regularPlane_notMem hz
  have hzero : (branchPoly L).eval (L.weierstrassP z) = 0 := by
    rw [eval_branchPoly, ← L.derivWeierstrassP_sq z hzlat, hd]
    simp
  exact regularPlane_eval_ne hz hzero

/-- Congruence of local-homeomorphism statements on an open set.  This is used
only where the sphere-valued extension literally agrees with its finite chart. -/
lemma isLocalHomeomorphOn_congr_open {E X : Type*}
    [TopologicalSpace E] [TopologicalSpace X] {f g : E → X} {s : Set E}
    (hs : IsOpen s) (hfg : Set.EqOn f g s) (hg : IsLocalHomeomorphOn g s) :
    IsLocalHomeomorphOn f s := by
  apply IsLocalHomeomorphOn.mk f s
  intro x hx
  obtain ⟨e, hxe, he⟩ := hg x hx
  refine ⟨e.restr s, ?_, ?_⟩
  · rw [e.restr_source' s hs]
    exact ⟨hxe, hx⟩
  · intro y hy
    rw [e.restr_source' s hs] at hy
    exact (hfg hy.2).trans (congrFun he y)

lemma isLocalHomeomorphOn_ellipticMap_regularPlane (L : PeriodPair) :
    IsLocalHomeomorphOn (ellipticMap L) (regularPlane L) := by
  have hwp : IsLocalHomeomorphOn L.weierstrassP (regularPlane L) := by
    apply IsLocalHomeomorphOn.mk L.weierstrassP (regularPlane L)
    intro z hz
    have ha := L.analyticOnNhd_weierstrassP z (regularPlane_notMem hz)
    have hd : deriv L.weierstrassP z ≠ 0 := by
      rw [L.deriv_weierstrassP]
      exact regularPlane_deriv_ne hz
    let hfd := ha.hasStrictDerivAt.hasStrictFDerivAt_equiv hd
    exact ⟨hfd.toOpenPartialHomeomorph L.weierstrassP,
      hfd.mem_toOpenPartialHomeomorph_source, fun _ _ ↦ rfl⟩
  have hcoe : IsLocalHomeomorphOn (OnePoint.some : ℂ → OnePoint ℂ) Set.univ :=
    OnePoint.isOpenEmbedding_coe.isLocalHomeomorph.isLocalHomeomorphOn
  have hcomp : IsLocalHomeomorphOn
      ((OnePoint.some : ℂ → OnePoint ℂ) ∘ L.weierstrassP) (regularPlane L) :=
    hcoe.comp hwp (Set.mapsTo_univ _ _)
  apply isLocalHomeomorphOn_congr_open (isOpen_regularPlane L) _ hcomp
  intro z hz
  exact ellipticMap_of_notMem L (regularPlane_notMem hz)

lemma isLocalHomeomorph_quotientMk (L : PeriodPair) :
    IsLocalHomeomorph (fun z : ℂ ↦ (z : ComplexTorus L)) := by
  have hdisc : IsDiscrete (L.lattice : Set ℂ) :=
    isDiscrete_iff_discreteTopology.mpr (inferInstanceAs (DiscreteTopology L.lattice))
  have hqc : IsAddQuotientCoveringMap
      (fun z : ℂ ↦ (z : ComplexTorus L)) L.lattice.toAddSubgroup :=
    AddSubgroup.isAddQuotientCoveringMap_of_comm L.lattice.toAddSubgroup hdisc
  exact hqc.isLocalHomeomorph _ _

lemma isLocalHomeomorphOn_torusEllipticMap_good (L : PeriodPair) :
    IsLocalHomeomorphOn (torusEllipticMap L) ((torusEllipticMap L) ⁻¹' goodValues L) := by
  have hplane : IsLocalHomeomorphOn (ellipticMap L) (regularPlane L) :=
    isLocalHomeomorphOn_ellipticMap_regularPlane L
  have hcomp : IsLocalHomeomorphOn
      ((torusEllipticMap L) ∘ (fun z : ℂ ↦ (z : ComplexTorus L))) (regularPlane L) := hplane
  have himage := IsLocalHomeomorphOn.of_comp_right hcomp
    (isLocalHomeomorph_quotientMk L).isLocalHomeomorphOn
  apply himage.mono
  intro q hq
  induction q using Quotient.inductionOn with
  | _ z => exact ⟨z, hq, rfl⟩

/-- The genuine Weierstrass map is a covering over its finite good values. -/
lemma isCoveringMapOn_torusEllipticMap_good (L : PeriodPair) :
    IsCoveringMapOn (torusEllipticMap L) (goodValues L) :=
  IsCoveringMapOn.of_isLocalHomeomorphOn (continuous_torusEllipticMap L)
    (isLocalHomeomorphOn_torusEllipticMap_good L)

lemma natCard_torusEllipticMap_fiber_eq_good (L : PeriodPair)
    {a b : ℂ} (ha : a ∈ goodComplex L) (hb : b ∈ goodComplex L) :
    Nat.card ((torusEllipticMap L) ⁻¹' {(a : OnePoint ℂ)}) =
      Nat.card ((torusEllipticMap L) ⁻¹' {(b : OnePoint ℂ)}) := by
  letI : PreconnectedSpace (goodValues L) :=
    Subtype.preconnectedSpace (isPreconnected_goodValues L)
  let A : Set (goodValues L) := Set.univ
  have hA : IsPreconnected A := isPreconnected_univ
  let x : goodValues L := ⟨(a : OnePoint ℂ), ⟨a, ha, rfl⟩⟩
  let y : goodValues L := ⟨(b : OnePoint ℂ), ⟨b, hb, rfl⟩⟩
  exact OrderBound.natCard_fiber_eq_of_isPreconnected (continuous_torusEllipticMap L)
    (isCoveringMapOn_torusEllipticMap_good L) hA (Set.mem_univ x) (Set.mem_univ y)

end
end ChernLattice.Global

#print axioms ChernLattice.Global.complexTorusT2Space
#print axioms ChernLattice.Global.branchPoly_ne_zero
#print axioms ChernLattice.Global.isConnected_goodComplex
#print axioms ChernLattice.Global.isLocalHomeomorphOn_ellipticMap_regularPlane
#print axioms ChernLattice.Global.isLocalHomeomorphOn_torusEllipticMap_good
#print axioms ChernLattice.Global.isCoveringMapOn_torusEllipticMap_good
#print axioms ChernLattice.Global.natCard_torusEllipticMap_fiber_eq_good

#print axioms ChernLattice.Global.branchPoly
#print axioms ChernLattice.Global.eval_branchPoly
#print axioms ChernLattice.Global.goodComplex_eq_rootSet_compl
#print axioms ChernLattice.Global.isOpen_goodComplex
#print axioms ChernLattice.Global.isOpen_goodValues
#print axioms ChernLattice.Global.isPreconnected_goodValues
#print axioms ChernLattice.Global.isOpen_regularPlane
#print axioms ChernLattice.Global.regularPlane_notMem
#print axioms ChernLattice.Global.regularPlane_eval_ne
#print axioms ChernLattice.Global.regularPlane_deriv_ne
#print axioms ChernLattice.Global.isLocalHomeomorphOn_congr_open
#print axioms ChernLattice.Global.isLocalHomeomorph_quotientMk
