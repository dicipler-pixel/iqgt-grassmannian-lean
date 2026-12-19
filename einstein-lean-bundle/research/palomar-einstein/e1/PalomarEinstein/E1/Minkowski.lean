import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Finite Minkowski blocks with transverse coordinates

This is a finite real algebraic layer, not a manifold or Lorentzian-geometry
formalization. An event has one time coordinate, one boosted longitudinal
coordinate and `n` untouched transverse coordinates. The signature is `(+---)`.
Mathlib currently has no declaration named `Minkowski` or `Lorentz` that supplies
this concrete block, so the small definition is kept explicit.
-/

namespace PalomarEinstein.E1.Minkowski

open scoped BigOperators

/-- One time coordinate, one longitudinal coordinate and `n` transverse coordinates. -/
@[ext] structure Event (n : ℕ) where
  time : ℝ
  longitudinal : ℝ
  transverse : Fin n → ℝ

/-- The time-positive Minkowski bilinear form on the finite block. -/
def form {n : ℕ} (a b : Event n) : ℝ :=
  a.time * b.time - a.longitudinal * b.longitudinal -
    ∑ i, a.transverse i * b.transverse i

/-- A boost of arbitrary scale `g` along the distinguished spatial coordinate. -/
def boostWith {n : ℕ} (g v : ℝ) (a : Event n) : Event n where
  time := g * (a.time - v * a.longitudinal)
  longitudinal := g * (a.longitudinal - v * a.time)
  transverse := a.transverse

@[simp] theorem form_comm {n : ℕ} (a b : Event n) : form a b = form b a := by
  simp only [form, mul_comm]

/-- Exact bilinear invariance; the only needed hypothesis is the boost normalization. -/
theorem boostWith_form {n : ℕ} {g v : ℝ} (hg : g ^ 2 * (1 - v ^ 2) = 1)
    (a b : Event n) : form (boostWith g v a) (boostWith g v b) = form a b := by
  simp only [form, boostWith]
  linear_combination (a.time * b.time - a.longitudinal * b.longitudinal) * hg

/-- Interval preservation is the diagonal special case of bilinear invariance. -/
theorem boostWith_interval {n : ℕ} {g v : ℝ} (hg : g ^ 2 * (1 - v ^ 2) = 1)
    (a : Event n) : form (boostWith g v a) (boostWith g v a) = form a a :=
  boostWith_form hg a a

/-- Nullness is preserved in both directions. -/
theorem boostWith_lightCone_iff {n : ℕ} {g v : ℝ} (hg : g ^ 2 * (1 - v ^ 2) = 1)
    (a : Event n) : form (boostWith g v a) (boostWith g v a) = 0 ↔ form a a = 0 := by
  rw [boostWith_interval hg]

/-- Equal-scale opposite boosts cancel, including every transverse coordinate. -/
theorem boostWith_inverse {n : ℕ} {g v : ℝ} (hg : g ^ 2 * (1 - v ^ 2) = 1)
    (a : Event n) : boostWith g (-v) (boostWith g v a) = a := by
  apply Event.ext
  · simp only [boostWith]
    linear_combination a.time * hg
  · simp only [boostWith]
    linear_combination a.longitudinal * hg
  · rfl

/-- The time basis vector has positive unit interval. -/
def timeUnit {n : ℕ} : Event n := ⟨1, 0, fun _ => 0⟩

@[simp] theorem form_timeUnit {n : ℕ} : form (timeUnit (n := n)) timeUnit = 1 := by
  simp [form, timeUnit]

/-- The longitudinal basis vector has negative unit interval. -/
def longitudinalUnit {n : ℕ} : Event n := ⟨0, 1, fun _ => 0⟩

@[simp] theorem form_longitudinalUnit {n : ℕ} :
    form (longitudinalUnit (n := n)) longitudinalUnit = -1 := by
  simp [form, longitudinalUnit]

/-- Any transverse basis vector has negative unit interval. -/
def transverseUnit {n : ℕ} (j : Fin n) : Event n := ⟨0, 0, Pi.single j 1⟩

@[simp] theorem form_transverseUnit {n : ℕ} (j : Fin n) :
    form (transverseUnit j) (transverseUnit j) = -1 := by
  classical
  simp [form, transverseUnit, Pi.single_apply]

end PalomarEinstein.E1.Minkowski
