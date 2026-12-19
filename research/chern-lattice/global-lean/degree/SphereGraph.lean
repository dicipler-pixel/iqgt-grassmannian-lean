import PeriodicModel
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Cartesian graph charts of the unit sphere

The charts in this file drop one coordinate and recover it by a square root.
They are ordinary explicit topology, independent of any smooth-manifold or
axiomatic degree framework.  The sign in the source set fixes a hemispheric
branch of the graph. -/

namespace ChernLattice.GlobalDegree

open Set Filter Topology
open scoped Matrix

noncomputable section

open ChernLattice.GlobalPeriodic

/-- Delete coordinate `i`, keeping the other two in increasing order. -/
def dropPair (i : Fin 3) (v : R3) : ℝ × ℝ :=
  match i with
  | 0 => (v 1, v 2)
  | 1 => (v 0, v 2)
  | 2 => (v 0, v 1)

/-- Reinsert a real value in coordinate `i` of a pair. -/
def insertPair (i : Fin 3) (u : ℝ × ℝ) (z : ℝ) : R3 :=
  match i with
  | 0 => vec z u.1 u.2
  | 1 => vec u.1 z u.2
  | 2 => vec u.1 u.2 z

lemma dropPair_fst_sq_add_snd_sq (i : Fin 3) (v : R3) :
    (dropPair i v).1 ^ 2 + (dropPair i v).2 ^ 2 + v i ^ 2 = normSq v := by
  fin_cases i <;> simp [dropPair, normSq, vec] <;> ring

lemma dropPair_insertPair (i : Fin 3) (u : ℝ × ℝ) (z : ℝ) :
    dropPair i (insertPair i u z) = u := by
  fin_cases i <;> rfl

lemma insertPair_dropPair (i : Fin 3) (v : R3) :
    insertPair i (dropPair i v) (v i) = v := by
  ext j
  fin_cases i <;> fin_cases j <;> rfl

@[simp] lemma insertPair_apply_self (i : Fin 3) (u : ℝ × ℝ) (z : ℝ) :
    insertPair i u z i = z := by
  fin_cases i <;> rfl

lemma contDiff_dropPair {n : WithTop ℕ∞} (i : Fin 3) :
    ContDiff ℝ n (dropPair i) := by
  fin_cases i
  · change ContDiff ℝ n (fun v : R3 ↦ (v 1, v 2))
    fun_prop
  · change ContDiff ℝ n (fun v : R3 ↦ (v 0, v 2))
    fun_prop
  · change ContDiff ℝ n (fun v : R3 ↦ (v 0, v 1))
    fun_prop

lemma continuous_dropPair (i : Fin 3) : Continuous (dropPair i) :=
  (contDiff_dropPair (n := 0) i).continuous

lemma continuous_insertPair (i : Fin 3) (s : ℝ) :
    Continuous (fun u : ℝ × ℝ ↦ insertPair i u (s * Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2))) := by
  have hs : Continuous (fun u : ℝ × ℝ ↦
      s * Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2)) := by fun_prop
  fin_cases i <;> apply continuous_pi <;> intro j <;> fin_cases j <;>
    simp [insertPair, vec] <;> fun_prop

/-- Squared radius of a graph point; valid inside the unit disk. -/
lemma normSq_insertPair_graph (i : Fin 3) {s : ℝ} (hs : s ^ 2 = 1)
    (u : ℝ × ℝ) (hu : 0 ≤ 1 - u.1 ^ 2 - u.2 ^ 2) :
    normSq (insertPair i u (s * Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2))) = 1 := by
  have hroot : Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2) ^ 2 =
      1 - u.1 ^ 2 - u.2 ^ 2 := Real.sq_sqrt hu
  fin_cases i <;> simp [normSq, insertPair, vec]
  all_goals nlinarith

/-- The graph point with a fixed sign branch. -/
def graphPoint (i : Fin 3) {s : ℝ} (hs : s ^ 2 = 1)
    (u : ℝ × ℝ) (hu : u.1 ^ 2 + u.2 ^ 2 < 1) : UnitSphere :=
  ⟨insertPair i u (s * Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2)),
    normSq_insertPair_graph i hs u (by linarith)⟩

lemma graphPoint_apply_self (i : Fin 3) {s : ℝ} (hs : s ^ 2 = 1)
    (u : ℝ × ℝ) (hu : u.1 ^ 2 + u.2 ^ 2 < 1) :
    (graphPoint i hs u hu).1 i = s * Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2) := by
  simp [graphPoint]

/-- The sign of the selected nonzero coordinate at a chart center. -/
def branchSign (q₀ : UnitSphere) (i : Fin 3) : ℝ :=
  if 0 < q₀.1 i then 1 else -1

lemma branchSign_sq (q₀ : UnitSphere) (i : Fin 3) : branchSign q₀ i ^ 2 = 1 := by
  unfold branchSign
  split_ifs <;> norm_num

lemma branchSign_cases (q₀ : UnitSphere) (i : Fin 3) :
    branchSign q₀ i = 1 ∨ branchSign q₀ i = -1 := by
  unfold branchSign
  split_ifs <;> simp

/-- Explicit Cartesian graph chart centered at any unit-sphere point whose
`i`th coordinate is nonzero. -/
def sphereGraphChart (q₀ : UnitSphere) (i : Fin 3) :
    OpenPartialHomeomorph UnitSphere (ℝ × ℝ) where
  toFun := fun q ↦ dropPair i q.1
  invFun := fun u ↦
    if hu : u.1 ^ 2 + u.2 ^ 2 < 1 then
      graphPoint i (branchSign_sq q₀ i) u hu
    else q₀
  source := {q | 0 < q.1 i * branchSign q₀ i}
  target := {u | u.1 ^ 2 + u.2 ^ 2 < 1}
  map_source' := by
    intro q hq
    change 0 < q.1 i * branchSign q₀ i at hq
    have hqi : q.1 i ≠ 0 := by
      intro hzero
      simp [hzero] at hq
    have hsq : 0 < q.1 i ^ 2 := sq_pos_of_ne_zero hqi
    have hnorm := dropPair_fst_sq_add_snd_sq i q.1
    rw [q.2] at hnorm
    change (dropPair i q.1).1 ^ 2 + (dropPair i q.1).2 ^ 2 < 1
    linarith
  map_target' := by
    intro u hu
    change u.1 ^ 2 + u.2 ^ 2 < 1 at hu
    change 0 < (if hu' : u.1 ^ 2 + u.2 ^ 2 < 1 then
      graphPoint i (branchSign_sq q₀ i) u hu' else q₀).1 i * branchSign q₀ i
    simp only [dif_pos hu, graphPoint_apply_self]
    have hroot : 0 < Real.sqrt (1 - u.1 ^ 2 - u.2 ^ 2) :=
      Real.sqrt_pos.mpr (by linarith)
    nlinarith [branchSign_sq q₀ i]
  left_inv' := by
    intro q hq
    change 0 < q.1 i * branchSign q₀ i at hq
    have hqi : q.1 i ≠ 0 := by
      intro hzero
      simp [hzero] at hq
    have hsq : 0 < q.1 i ^ 2 := sq_pos_of_ne_zero hqi
    have hnorm := dropPair_fst_sq_add_snd_sq i q.1
    rw [q.2] at hnorm
    have hu : (dropPair i q.1).1 ^ 2 + (dropPair i q.1).2 ^ 2 < 1 := by
      linarith
    change (if hu' : (dropPair i q.1).1 ^ 2 + (dropPair i q.1).2 ^ 2 < 1 then
      graphPoint i (branchSign_sq q₀ i) (dropPair i q.1) hu' else q₀) = q
    rw [dif_pos hu]
    apply Subtype.ext
    change insertPair i (dropPair i q.1)
      (branchSign q₀ i * Real.sqrt
        (1 - (dropPair i q.1).1 ^ 2 - (dropPair i q.1).2 ^ 2)) = q.1
    have hsqrt_arg : 1 - (dropPair i q.1).1 ^ 2 - (dropPair i q.1).2 ^ 2 =
        q.1 i ^ 2 := by linarith
    rw [hsqrt_arg, Real.sqrt_sq_eq_abs]
    have hsign : branchSign q₀ i * |q.1 i| = q.1 i := by
      rcases branchSign_cases q₀ i with hs | hs
      · rw [hs] at hq ⊢
        simp only [mul_one] at hq ⊢
        rw [abs_of_pos hq]
        ring
      · rw [hs] at hq ⊢
        have hneg : q.1 i < 0 := by nlinarith
        rw [abs_of_neg hneg]
        ring
    rw [hsign, insertPair_dropPair]
  right_inv' := by
    intro u hu
    change u.1 ^ 2 + u.2 ^ 2 < 1 at hu
    change dropPair i (if hu' : u.1 ^ 2 + u.2 ^ 2 < 1 then
      graphPoint i (branchSign_sq q₀ i) u hu' else q₀).1 = u
    simp only [dif_pos hu]
    exact dropPair_insertPair i u _
  open_source := by
    apply isOpen_lt continuous_const
    exact ((continuous_apply i).comp continuous_subtype_val).mul continuous_const
  open_target := isOpen_lt (by fun_prop) continuous_const
  continuousOn_toFun :=
    ((continuous_dropPair i).comp continuous_subtype_val).continuousOn
  continuousOn_invFun := by
    rw [continuousOn_iff_continuous_domRestrict]
    apply Continuous.subtype_mk
    refine ((continuous_insertPair i (branchSign q₀ i)).comp
      continuous_subtype_val).congr ?_
    intro u
    have hu : (u : ℝ × ℝ).1 ^ 2 + (u : ℝ × ℝ).2 ^ 2 < 1 := u.2
    have hval :
        (if hu' : (u : ℝ × ℝ).1 ^ 2 + (u : ℝ × ℝ).2 ^ 2 < 1 then
          graphPoint i (branchSign_sq q₀ i) (u : ℝ × ℝ) hu' else q₀) =
          graphPoint i (branchSign_sq q₀ i) (u : ℝ × ℝ) hu := dif_pos hu
    exact congrArg Subtype.val hval.symm

#print axioms ChernLattice.GlobalDegree.dropPair_fst_sq_add_snd_sq
#print axioms ChernLattice.GlobalDegree.normSq_insertPair_graph
#print axioms ChernLattice.GlobalDegree.sphereGraphChart

end
end ChernLattice.GlobalDegree
