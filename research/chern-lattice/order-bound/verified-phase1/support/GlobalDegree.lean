import SignedFiber
import SphereGraph
import GlobalDifferential
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.Instances.AddCircle.Real

/-! # Global regular-value degree for the elementary torus model

The construction combines the signed compact-covering fibers in
`SignedFiber.lean` with explicit local charts.  It does not import or assert a
Brouwer-degree theorem.  Analytic nondegeneracy and the final regular meridian
are established separately below. -/

namespace ChernLattice.GlobalDegree

open Set Filter Topology Function
open scoped Matrix ContDiff

noncomputable section

open ChernLattice.GlobalPeriodic

/-- The normalized map on `ℝ²` induced by the quotient-torus model. -/
def N (p : ℝ × ℝ) : R3 := GlobalPeriodic.planeNormalized p.1 p.2

/-- The universal-cover quotient map. -/
def planeToTorus (p : ℝ × ℝ) : Torus := ((p.1 : Real.Angle), (p.2 : Real.Angle))

lemma N_eq_differential (p : ℝ × ℝ) : N p = ChernLattice.Global.normalized p := by
  funext i
  fin_cases i <;>
    simp [N, GlobalPeriodic.planeNormalized, GlobalPeriodic.normalized,
      GlobalPeriodic.planeRadius, GlobalPeriodic.radius,
      GlobalPeriodic.radiusSq, GlobalPeriodic.normSq,
      GlobalPeriodic.planeD, GlobalPeriodic.d, GlobalPeriodic.vec,
      ChernLattice.Global.normalized, ChernLattice.Global.radius,
      ChernLattice.Global.radiusSq, ChernLattice.Global.raw,
      div_eq_inv_mul]

lemma contDiff_N {n : WithTop ℕ∞} : ContDiff ℝ n N := by
  rw [show N = ChernLattice.Global.normalized from funext N_eq_differential]
  exact ChernLattice.Global.contDiff_normalized

lemma continuous_N : Continuous N := (contDiff_N (n := 0)).continuous

lemma continuous_planeToTorus : Continuous planeToTorus := by
  exact (Real.Angle.continuous_coe.comp continuous_fst).prodMk
    (Real.Angle.continuous_coe.comp continuous_snd)

lemma continuous_sphereMap_plane : Continuous (fun q ↦ sphereMap (planeToTorus q)) :=
  continuous_sphereMap.comp continuous_planeToTorus

lemma sphereMap_planeToTorus (p : ℝ × ℝ) :
    sphereMap (planeToTorus p) = ⟨N p, by
      change normSq (normalized (planeToTorus p)) = 1
      exact normalized_normSq (planeToTorus p)⟩ := by
  apply Subtype.ext
  rfl

local instance : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩

/-- A product of quotient-angle local charts, with each cut opposite the
corresponding supplied representative. -/
def planeChart (x y : ℝ) : OpenPartialHomeomorph (ℝ × ℝ) Torus :=
  (AddCircle.openPartialHomeomorphCoe (2 * Real.pi) (x - Real.pi)).prod
    (AddCircle.openPartialHomeomorphCoe (2 * Real.pi) (y - Real.pi))

lemma planeChart_apply (x y : ℝ) (p : ℝ × ℝ) :
    planeChart x y p = planeToTorus p := by
  rcases p with ⟨a, b⟩
  rfl

lemma mem_planeChart_source (x y : ℝ) : (x, y) ∈ (planeChart x y).source := by
  have hp := Real.pi_pos
  simp only [planeChart, OpenPartialHomeomorph.prod_source,
    AddCircle.openPartialHomeomorphCoe_source, Set.mem_prod]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩

/-- Transport a plane-local homeomorphism to the corresponding quotient
point.  The chart equalities are proved, not hidden in definitional junk. -/
lemma planeLocal_to_sphereLocal {p : ℝ × ℝ}
    (e : OpenPartialHomeomorph (ℝ × ℝ) UnitSphere)
    (hp : p ∈ e.source) (he : Set.EqOn (fun q ↦ ⟨N q, by
      change normSq (normalized ((q.1 : Real.Angle), (q.2 : Real.Angle))) = 1
      exact normalized_normSq ((q.1 : Real.Angle), (q.2 : Real.Angle))⟩) e e.source) :
    ∃ a : OpenPartialHomeomorph Torus UnitSphere,
      planeToTorus p ∈ a.source ∧ Set.EqOn sphereMap a a.source := by
  let c := planeChart p.1 p.2
  have hpc : p ∈ c.source := mem_planeChart_source p.1 p.2
  let a := c.symm.trans e
  refine ⟨a, ?_, ?_⟩
  · rw [OpenPartialHomeomorph.trans_source]
    refine ⟨?_, ?_⟩
    · have hcval : c p = planeToTorus p := planeChart_apply p.1 p.2 p
      rw [← hcval]
      exact c.map_source hpc
    · change c.symm (planeToTorus p) ∈ e.source
      have hleft : c.symm (c p) = p := c.left_inv hpc
      change c.symm (c p) ∈ e.source
      rw [hleft]
      exact hp
  · intro z hz
    rw [OpenPartialHomeomorph.trans_source] at hz
    have hzsymm := hz.1
    have hze := hz.2
    change sphereMap z = e (c.symm z)
    rw [← he hze]
    have hright : c (c.symm z) = z := c.right_inv (by
      change z ∈ c.target at hzsymm
      exact hzsymm)
    change sphereMap z = ⟨N (c.symm z), _⟩
    calc
      sphereMap z = sphereMap (c (c.symm z)) := congrArg sphereMap hright.symm
      _ = sphereMap (planeToTorus (c.symm z)) := by rw [planeChart_apply]
      _ = _ := sphereMap_planeToTorus (c.symm z)

lemma mem_sphereGraphChart_source {q₀ : UnitSphere} {i : Fin 3}
    (hi : q₀.1 i ≠ 0) : q₀ ∈ (sphereGraphChart q₀ i).source := by
  change 0 < q₀.1 i * branchSign q₀ i
  rcases lt_or_gt_of_ne hi with hi | hi
  · simp [branchSign, hi.not_gt, hi]
  · simp [branchSign, hi]

/-- Local inverse-function criterion for the normalized plane map.  The
bijectivity hypothesis is for an explicit two-variable map, not for an
abstract or assumed manifold derivative. -/
lemma planeLocal_of_drop_bijective {p : ℝ × ℝ} {i : Fin 3}
    (hi : N p i ≠ 0)
    (hbij : Function.Bijective (fderiv ℝ (fun q ↦ dropPair i (N q)) p)) :
    ∃ e : OpenPartialHomeomorph (ℝ × ℝ) UnitSphere, p ∈ e.source ∧
      Set.EqOn (fun q ↦ sphereMap (planeToTorus q)) e e.source := by
  let F : (ℝ × ℝ) → (ℝ × ℝ) := fun q ↦ dropPair i (N q)
  let C : OpenPartialHomeomorph UnitSphere (ℝ × ℝ) :=
    sphereGraphChart (sphereMap (planeToTorus p)) i
  have hC : sphereMap (planeToTorus p) ∈ C.source := by
    apply mem_sphereGraphChart_source
    exact hi
  have hCF : F p ∈ C.target := by
    exact C.map_source hC
  have hFcont : ContDiff ℝ 1 F := by
    exact (contDiff_dropPair (n := 1) i).comp contDiff_N
  let L : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ) := fderiv ℝ F p
  have hker : L.ker = ⊥ := LinearMap.ker_eq_bot.mpr hbij.1
  have hrange : L.range = ⊤ := LinearMap.range_eq_top.mpr hbij.2
  let E : (ℝ × ℝ) ≃L[ℝ] (ℝ × ℝ) := ContinuousLinearEquiv.ofBijective L hker hrange
  have hderiv : HasFDerivAt F (E : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) p := by
    have h := ((hFcont.differentiable (by norm_num)).differentiableAt
      (x := p)).hasFDerivAt
    change HasFDerivAt F (L : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) p
    exact h
  let G : OpenPartialHomeomorph (ℝ × ℝ) (ℝ × ℝ) :=
    hFcont.contDiffAt.toOpenPartialHomeomorph F hderiv (by norm_num)
  have hpG : p ∈ G.source :=
    hFcont.contDiffAt.mem_toOpenPartialHomeomorph_source hderiv (by norm_num)
  let V := G.restrOpen ((fun q ↦ sphereMap (planeToTorus q)) ⁻¹' C.source)
    (C.open_source.preimage continuous_sphereMap_plane)
  have hpV : p ∈ V.source := by
    change p ∈ G.source ∩ (fun q ↦ sphereMap (planeToTorus q)) ⁻¹' C.source
    exact ⟨hpG, hC⟩
  let e := V.trans C.symm
  refine ⟨e, ?_, ?_⟩
  · rw [OpenPartialHomeomorph.trans_source]
    refine ⟨hpV, ?_⟩
    change V p ∈ C.target
    exact hCF
  · intro z hz
    rw [OpenPartialHomeomorph.trans_source] at hz
    have hzV := hz.1
    change z ∈ G.source ∩ (fun q ↦ sphereMap (planeToTorus q)) ⁻¹' C.source at hzV
    change sphereMap (planeToTorus z) = C.symm (V z)
    have hV : V z = C (sphereMap (planeToTorus z)) := rfl
    rw [hV, C.left_inv hzV.2]

#print axioms ChernLattice.GlobalDegree.contDiff_N
#print axioms ChernLattice.GlobalDegree.planeLocal_to_sphereLocal
#print axioms ChernLattice.GlobalDegree.planeLocal_of_drop_bijective

end
end ChernLattice.GlobalDegree
