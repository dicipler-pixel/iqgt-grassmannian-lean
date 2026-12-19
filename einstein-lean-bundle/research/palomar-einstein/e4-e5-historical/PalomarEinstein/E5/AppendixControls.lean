import PalomarEinstein.E5.Lorentz
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Appendix-I coefficient and non-uniqueness controls

These declarations check two source-fidelity boundaries.  The `lambda/mu`
coefficient product explains why omitting `mu` is not a harmless electronic
typo.  Uniform scaling and time reversal show that neither null-cone nor full
interval preservation alone selects the displayed standard boost.
-/

namespace PalomarEinstein.E5Lawson

noncomputable section

/-- Appendix I's coefficient `a` in terms of the two light-cone factors. -/
def lightCoefficientA (lambda mu : ℝ) : ℝ := (lambda + mu) / 2

/-- Appendix I's intended coefficient `b` (one electronic SVG repeats `a`). -/
def lightCoefficientB (lambda mu : ℝ) : ℝ := (lambda - mu) / 2

/-- The algebraic coefficient relation behind the reciprocal-rod condition. -/
theorem lightCoefficient_sq_sub (lambda mu : ℝ) :
    lightCoefficientA lambda mu ^ 2 - lightCoefficientB lambda mu ^ 2 =
      lambda * mu := by
  simp only [lightCoefficientA, lightCoefficientB]
  ring

/-- Literal omission of the second light-cone factor, read as `mu = 1`, when
combined with `lambda * mu = 1` and the moving-origin relation, forces zero
velocity.  It therefore cannot derive the nonzero boost displayed at (8). -/
theorem omitted_mu_forces_zero_velocity {lambda mu c v : ℝ}
    (hmu : mu = 1) (hprod : lambda * mu = 1)
    (horigin : lightCoefficientA lambda mu * v =
      lightCoefficientB lambda mu * c) : v = 0 := by
  have hl : lambda = 1 := by simpa [hmu] using hprod
  subst lambda
  subst mu
  simpa [lightCoefficientA, lightCoefficientB] using horigin

/-- Uniform rescaling of all four real coordinates. -/
def scaleEvent (r : ℝ) (e : Event) : Event where
  x := r * e.x
  y := r * e.y
  z := r * e.z
  t := r * e.t

theorem scaleEvent_interval (c r : ℝ) (e : Event) :
    interval c (scaleEvent r e) = r ^ 2 * interval c e := by
  simp only [interval, scaleEvent]
  ring

/-- Any uniform rescaling preserves the null cone, but generally not the
interval.  Thus a null-cone argument alone cannot normalize the boost. -/
theorem scaleEvent_nullCone {c r : ℝ} {e : Event}
    (he : interval c e = 0) : interval c (scaleEvent r e) = 0 := by
  rw [scaleEvent_interval, he, mul_zero]

/-- Double scaling preserves every null vector while changing a unit spatial
interval from `1` to `4`. -/
theorem doubleScaling_nullCone_not_interval :
    (∀ e : Event, interval 1 e = 0 → interval 1 (scaleEvent 2 e) = 0) ∧
      ∃ e : Event, interval 1 (scaleEvent 2 e) ≠ interval 1 e := by
  constructor
  · intro e he
    exact scaleEvent_nullCone he
  · refine ⟨⟨1, 0, 0, 0⟩, ?_⟩
    rw [scaleEvent_interval]
    norm_num [interval]

/-- Even full interval preservation permits this improper time reflection,
so it still does not by itself select Appendix I's standard-configuration map. -/
def reverseTime (e : Event) : Event where
  x := e.x
  y := e.y
  z := e.z
  t := -e.t

theorem reverseTime_interval (c : ℝ) (e : Event) :
    interval c (reverseTime e) = interval c e := by
  simp only [interval, reverseTime]
  ring

#print axioms PalomarEinstein.E5Lawson.lightCoefficient_sq_sub
#print axioms PalomarEinstein.E5Lawson.omitted_mu_forces_zero_velocity
#print axioms PalomarEinstein.E5Lawson.scaleEvent_nullCone
#print axioms PalomarEinstein.E5Lawson.doubleScaling_nullCone_not_interval
#print axioms PalomarEinstein.E5Lawson.reverseTime_interval

end
end PalomarEinstein.E5Lawson
