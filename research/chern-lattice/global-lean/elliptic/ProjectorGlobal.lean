import EllipticGlobal
import ChernProjector
import Mathlib.Topology.Instances.Matrix

/-! # Globally continuous normalized Weierstrass projectors

The selected projector is evaluated in the affine chart away from the lattice
and in the pole chart on the lattice.  Homogeneous scaling and analyticity of
the inverse Weierstrass chart prove that these expressions form one continuous
periodic family.  No degree or Chern-number premise is introduced. -/

namespace ChernLattice.Global

open Filter Function Set
open scoped Topology OnePoint Matrix

noncomputable section

private theorem continuous_proj_affine (_w : ℂ) :
    Continuous (fun z : ℂ ↦ ChernLattice.proj z 1) := by
  unfold ChernLattice.proj
  change Continuous ((fun z : ℂ ↦ ((ChernLattice.denom z 1 : ℝ) : ℂ)⁻¹) •
    (fun z ↦ ChernLattice.rawProj z 1))
  apply Continuous.smul ?_ (by
    unfold ChernLattice.rawProj ChernLattice.spinor
    fun_prop)
  apply Continuous.inv₀ (by
    unfold ChernLattice.denom
    fun_prop)
  intro z
  exact ChernLattice.denom_complex_ne_zero (Or.inr one_ne_zero)

private theorem continuous_proj_pole (_w : ℂ) :
    Continuous (fun z : ℂ ↦ ChernLattice.proj 1 z) := by
  unfold ChernLattice.proj
  change Continuous ((fun z : ℂ ↦ ((ChernLattice.denom 1 z : ℝ) : ℂ)⁻¹) •
    (fun z ↦ ChernLattice.rawProj 1 z))
  apply Continuous.smul ?_ (by
    unfold ChernLattice.rawProj ChernLattice.spinor
    fun_prop)
  apply Continuous.inv₀ (by
    unfold ChernLattice.denom
    fun_prop)
  intro z
  exact ChernLattice.denom_complex_ne_zero (Or.inl one_ne_zero)

/-- The accepted selected rank-one projector, evaluated in the finite chart
away from lattice points and in the pole chart at lattice points. -/
def ellipticProjector (L : PeriodPair) (z : ℂ) : ChernLattice.M2 := by
  classical
  exact if z ∈ L.lattice then ChernLattice.proj 1 0
    else ChernLattice.proj (L.weierstrassP z) 1

/-- The complementary projector. -/
def ellipticComplement (L : PeriodPair) (z : ℂ) : ChernLattice.M2 :=
  1 - ellipticProjector L z

/-- The normalized traceless Hamiltonian.  Its selected/complementary
cross-gap is two, not the variable physical gap `2 * |d|` of the elementary
trigonometric model. -/
def ellipticHamiltonian (L : PeriodPair) (z : ℂ) : ChernLattice.M2 :=
  ellipticProjector L z - ellipticComplement L z

@[simp] theorem ellipticProjector_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : ellipticProjector L z = ChernLattice.proj 1 0 := by
  simp [ellipticProjector, hz]

@[simp] theorem ellipticProjector_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) :
    ellipticProjector L z = ChernLattice.proj (L.weierstrassP z) 1 := by
  simp [ellipticProjector, hz]

/-- Near a lattice pole, the finite and pole representatives are the same
homogeneous line. -/
theorem ellipticProjector_pole_transition (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) :
    ellipticProjector L =ᶠ[𝓝 z] fun w ↦ ChernLattice.proj 1 (L.weierstrassP w)⁻¹ := by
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
    rw [ellipticProjector_of_notMem L hwlat]
    have hchart := ChernLattice.proj_smul (a := L.weierstrassP w) (b := 1)
      (c := (L.weierstrassP w)⁻¹) (Or.inr one_ne_zero) (inv_ne_zero hwne)
    rw [inv_mul_cancel₀ hwne, mul_one] at hchart
    exact hchart.symm
  · rw [ellipticProjector_of_mem L hz, L.weierstrassP_coe ⟨z, hz⟩]
    simp

/-- Affine-chart continuity away from the lattice. -/
theorem continuousAt_ellipticProjector_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) : ContinuousAt (ellipticProjector L) z := by
  have hc : ContinuousAt (fun w ↦ ChernLattice.proj (L.weierstrassP w) 1) z := by
    simpa [Function.comp_def] using
      (continuous_proj_affine (L.weierstrassP z)).continuousAt.comp
        (L.analyticOnNhd_weierstrassP z hz).continuousAt
  apply hc.congr_of_eventuallyEq
  filter_upwards [L.isClosed_lattice.isOpen_compl.mem_nhds hz] with w hw
  exact ellipticProjector_of_notMem L hw

/-- Pole-chart continuity at every lattice point. -/
theorem continuousAt_ellipticProjector_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) : ContinuousAt (ellipticProjector L) z := by
  have hc : ContinuousAt (fun w ↦ ChernLattice.proj 1 (L.weierstrassP w)⁻¹) z := by
    simpa [Function.comp_def] using
      (continuous_proj_pole ((L.weierstrassP z)⁻¹)).continuousAt.comp
        (invWeierstrassP_analyticAt L hz).continuousAt
  exact hc.congr_of_eventuallyEq (ellipticProjector_pole_transition L hz)

/-- The normalized selected projector is continuous on the entire complex
plane, including all Weierstrass poles. -/
theorem continuous_ellipticProjector (L : PeriodPair) :
    Continuous (ellipticProjector L) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z ∈ L.lattice
  · exact continuousAt_ellipticProjector_of_mem L hz
  · exact continuousAt_ellipticProjector_of_notMem L hz

/-- The complementary projector is globally continuous. -/
theorem continuous_ellipticComplement (L : PeriodPair) :
    Continuous (ellipticComplement L) :=
  continuous_const.sub (continuous_ellipticProjector L)

/-- The normalized Hamiltonian is globally continuous. -/
theorem continuous_ellipticHamiltonian (L : PeriodPair) :
    Continuous (ellipticHamiltonian L) :=
  (continuous_ellipticProjector L).sub (continuous_ellipticComplement L)

/-- Global period invariance of the selected projector. -/
theorem ellipticProjector_periodic (L : PeriodPair) (l : L.lattice) :
    Function.Periodic (ellipticProjector L) (l : ℂ) := by
  intro z
  have hz : z + (l : ℂ) ∈ L.lattice ↔ z ∈ L.lattice := by
    constructor
    · intro h
      have hs := sub_mem h l.2
      simpa using hs
    · intro h
      exact add_mem h l.2
  by_cases h : z ∈ L.lattice
  · rw [ellipticProjector_of_mem L (hz.mpr h), ellipticProjector_of_mem L h]
  · rw [ellipticProjector_of_notMem L (fun h' ↦ h (hz.mp h')),
      ellipticProjector_of_notMem L h, L.weierstrassP_add_coe]

/-- Global period invariance of the complementary projector. -/
theorem ellipticComplement_periodic (L : PeriodPair) (l : L.lattice) :
    Function.Periodic (ellipticComplement L) (l : ℂ) := by
  intro z
  simp only [ellipticComplement, ellipticProjector_periodic L l z]

/-- Global period invariance of the normalized Hamiltonian. -/
theorem ellipticHamiltonian_periodic (L : PeriodPair) (l : L.lattice) :
    Function.Periodic (ellipticHamiltonian L) (l : ℂ) := by
  intro z
  simp only [ellipticHamiltonian, ellipticProjector_periodic L l z,
    ellipticComplement_periodic L l z]

/-- The selected projector respects the complex-torus quotient relation. -/
theorem ellipticProjector_eq_of_quotient_eq (L : PeriodPair) {a b : ℂ}
    (h : (a : ComplexTorus L) = (b : ComplexTorus L)) :
    ellipticProjector L a = ellipticProjector L b := by
  have hsub : a - b ∈ L.lattice.toAddSubgroup :=
    QuotientAddGroup.eq_iff_sub_mem.mp h
  have hp := ellipticProjector_periodic L ⟨a - b, hsub⟩ b
  simpa [sub_add_cancel] using hp

/-- The selected projector on the actual complex quotient torus. -/
def torusEllipticProjector (L : PeriodPair) : ComplexTorus L → ChernLattice.M2 :=
  Quotient.lift (ellipticProjector L) (fun _ _ hab ↦
    ellipticProjector_eq_of_quotient_eq L (Quotient.sound hab))

@[simp] theorem torusEllipticProjector_mk (L : PeriodPair) (z : ℂ) :
    torusEllipticProjector L (z : ComplexTorus L) = ellipticProjector L z := rfl

/-- The selected projector is continuous on the actual quotient torus. -/
theorem continuous_torusEllipticProjector (L : PeriodPair) :
    Continuous (torusEllipticProjector L) :=
  (continuous_ellipticProjector L).quotient_lift (fun _ _ hab ↦
    ellipticProjector_eq_of_quotient_eq L (Quotient.sound hab))

/-- The normalized Hamiltonian agrees with the accepted pole matrix at a
lattice point. -/
theorem ellipticHamiltonian_eq_core_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) :
    ellipticHamiltonian L z = ChernLattice.hamiltonian 1 0 := by
  simp [ellipticHamiltonian, ellipticComplement, ellipticProjector_of_mem L hz,
    ChernLattice.hamiltonian, ChernLattice.complProj]

/-- The normalized Hamiltonian agrees with the accepted affine matrix away
from lattice points. -/
theorem ellipticHamiltonian_eq_core_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) :
    ellipticHamiltonian L z = ChernLattice.hamiltonian (L.weierstrassP z) 1 := by
  simp [ellipticHamiltonian, ellipticComplement, ellipticProjector_of_notMem L hz,
    ChernLattice.hamiltonian, ChernLattice.complProj]

/-- The complementary projector agrees with the accepted pole complement at a
lattice point. -/
theorem ellipticComplement_eq_core_of_mem (L : PeriodPair) {z : ℂ}
    (hz : z ∈ L.lattice) :
    ellipticComplement L z = ChernLattice.complProj 1 0 := by
  simp [ellipticComplement, ellipticProjector_of_mem L hz, ChernLattice.complProj]

/-- The complementary projector agrees with the accepted affine complement
away from lattice points. -/
theorem ellipticComplement_eq_core_of_notMem (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) :
    ellipticComplement L z = ChernLattice.complProj (L.weierstrassP z) 1 := by
  simp [ellipticComplement, ellipticProjector_of_notMem L hz, ChernLattice.complProj]

/-- Idempotence at every point, including the pole. -/
theorem ellipticProjector_idem (L : PeriodPair) (z : ℂ) :
    ellipticProjector L z * ellipticProjector L z = ellipticProjector L z := by
  by_cases hz : z ∈ L.lattice
  · rw [ellipticProjector_of_mem L hz]
    exact ChernLattice.proj_idem (Or.inl one_ne_zero)
  · rw [ellipticProjector_of_notMem L hz]
    exact ChernLattice.proj_idem (Or.inr one_ne_zero)

/-- Hermitianness at every point, including the pole. -/
theorem ellipticProjector_star (L : PeriodPair) (z : ℂ) :
    star (ellipticProjector L z) = ellipticProjector L z := by
  by_cases hz : z ∈ L.lattice
  · rw [ellipticProjector_of_mem L hz]
    exact ChernLattice.proj_star 1 0
  · rw [ellipticProjector_of_notMem L hz]
    exact ChernLattice.proj_star _ _

/-- Exact unit trace at every point, including the pole. -/
theorem ellipticProjector_trace (L : PeriodPair) (z : ℂ) :
    Matrix.trace (ellipticProjector L z) = 1 := by
  by_cases hz : z ∈ L.lattice
  · rw [ellipticProjector_of_mem L hz]
    exact ChernLattice.trace_proj (Or.inl one_ne_zero)
  · rw [ellipticProjector_of_notMem L hz]
    exact ChernLattice.trace_proj (Or.inr one_ne_zero)

/-- The normalized Hamiltonian squares to the identity everywhere. -/
theorem ellipticHamiltonian_sq (L : PeriodPair) (z : ℂ) :
    ellipticHamiltonian L z ^ 2 = 1 := by
  rw [pow_two]
  by_cases hz : z ∈ L.lattice
  · rw [ellipticHamiltonian_eq_core_of_mem L hz]
    exact ChernLattice.hamiltonian_sq (Or.inl one_ne_zero)
  · rw [ellipticHamiltonian_eq_core_of_notMem L hz]
    exact ChernLattice.hamiltonian_sq (Or.inr one_ne_zero)

/-- The selected line has normalized Hamiltonian eigenvalue `+1` everywhere. -/
theorem ellipticHamiltonian_mul_projector (L : PeriodPair) (z : ℂ) :
    ellipticHamiltonian L z * ellipticProjector L z = ellipticProjector L z := by
  by_cases hz : z ∈ L.lattice
  · rw [ellipticHamiltonian_eq_core_of_mem L hz, ellipticProjector_of_mem L hz]
    exact ChernLattice.hamiltonian_mul_proj (Or.inl one_ne_zero)
  · rw [ellipticHamiltonian_eq_core_of_notMem L hz, ellipticProjector_of_notMem L hz]
    exact ChernLattice.hamiltonian_mul_proj (Or.inr one_ne_zero)

/-- The complementary line has eigenvalue `-1` everywhere. -/
theorem ellipticHamiltonian_mul_complement (L : PeriodPair) (z : ℂ) :
    ellipticHamiltonian L z * ellipticComplement L z = -ellipticComplement L z := by
  by_cases hz : z ∈ L.lattice
  · rw [ellipticHamiltonian_eq_core_of_mem L hz, ellipticComplement_eq_core_of_mem L hz]
    exact ChernLattice.hamiltonian_mul_compl (Or.inl one_ne_zero)
  · rw [ellipticHamiltonian_eq_core_of_notMem L hz,
      ellipticComplement_eq_core_of_notMem L hz]
    exact ChernLattice.hamiltonian_mul_compl (Or.inr one_ne_zero)

#print axioms ellipticProjector_of_mem
#print axioms ellipticProjector_of_notMem
#print axioms continuousAt_ellipticProjector_of_notMem
#print axioms continuousAt_ellipticProjector_of_mem
#print axioms ellipticProjector_eq_of_quotient_eq
#print axioms torusEllipticProjector_mk
#print axioms ellipticHamiltonian_eq_core_of_mem
#print axioms ellipticHamiltonian_eq_core_of_notMem
#print axioms ellipticComplement_eq_core_of_mem
#print axioms ellipticComplement_eq_core_of_notMem
#print axioms ellipticProjector_pole_transition
#print axioms continuous_ellipticProjector
#print axioms continuous_ellipticComplement
#print axioms continuous_ellipticHamiltonian
#print axioms ellipticProjector_periodic
#print axioms ellipticComplement_periodic
#print axioms ellipticHamiltonian_periodic
#print axioms continuous_torusEllipticProjector
#print axioms ellipticProjector_idem
#print axioms ellipticProjector_star
#print axioms ellipticProjector_trace
#print axioms ellipticHamiltonian_sq
#print axioms ellipticHamiltonian_mul_projector
#print axioms ellipticHamiltonian_mul_complement

end
end ChernLattice.Global
