import PalomarEinstein.E3.Historical.Clock
import PalomarEinstein.E3.Historical.Metric
import PalomarEinstein.E3.Historical.Dynamics

namespace PalomarEinstein.E3

/-- The effective speed is `c` times the same first-order rate coefficient
when `Φ=γξ`; this is coefficient algebra, not a curved-spacetime Maxwell proof. -/
theorem effectiveLightSpeed_eq_mul_firstOrderClockRate
    (γ ξ Φ c : ℝ) (hΦ : Φ = γ * ξ) :
    effectiveLightSpeed c Φ = c * firstOrderClockRate γ ξ c := by
  simp [effectiveLightSpeed, firstOrderClockRate, hΦ]

/-- Under an explicit nonzero coordinate-time increment, the static line
element is `(c²-q²)dt²` when `q²` is the spatial-coordinate speed square.
This identifies exactly the Hamiltonian radicand; it does not prove a
variational trajectory, a null geodesic, or a global coordinate transformation. -/
theorem entwurfMetric_quadratic_eq_radicand_mul
    (c dx dy dz dt q : ℝ) (hdt : dt ≠ 0)
    (hq : q ^ 2 = (dx ^ 2 + dy ^ 2 + dz ^ 2) / dt ^ 2) :
    metricQuadratic (entwurfMetric c) ![dx, dy, dz, dt] =
      (c ^ 2 - q ^ 2) * dt ^ 2 := by
  rw [entwurfMetric_quadratic, hq]
  field_simp [hdt]; ring

/-- The nonzero-determinant package and both inverse orientations in one
public wrapper, with `c≠0` visible at the declaration boundary. -/
theorem entwurfMetric_invertible_package (c : ℝ) (hc : c ≠ 0) :
    (entwurfMetric c).det ≠ 0 ∧
      entwurfInverse c * entwurfMetric c = 1 ∧
      entwurfMetric c * entwurfInverse c = 1 :=
  ⟨(entwurfMetric_det_ne_zero_iff c).2 hc,
    entwurfInverse_mul_metric c hc, entwurfMetric_mul_inverse c hc⟩

end PalomarEinstein.E3
