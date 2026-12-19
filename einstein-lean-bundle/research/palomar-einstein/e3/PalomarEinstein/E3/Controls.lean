/- Focused negative regression controls for E3. These are deliberately not
imported by the public umbrella module; the gate compiles them separately. -/
import PalomarEinstein.E3

namespace PalomarEinstein.E3

/-- Omitting `c≠0` makes the proposed inverse identity false at the `(3,3)`
entry: the left side has `0 * 0⁻¹ = 0`, while the identity has `1`. -/
theorem zero_c_inverse_control :
    entwurfInverse 0 * entwurfMetric 0 ≠ 1 := by
  intro h
  have h33 := congr_fun (congr_fun h 3) 3
  norm_num [Matrix.mul_apply, Fin.sum_univ_four, entwurfInverse, entwurfMetric] at h33

/-- Consequently the unrestricted inverse assertion is rejected. -/
theorem unrestricted_inverse_control :
    ¬ (∀ c : ℝ, entwurfInverse c * entwurfMetric c = 1) := by
  intro h
  exact zero_c_inverse_control (h 0)

/-- Reversing the section-2 signature is false already on one spatial unit. -/
theorem opposite_signature_spatial_control :
    metricQuadratic (entwurfMetric 1) ![1, 0, 0, 0] ≠ 1 := by
  rw [entwurfMetric_quadratic]
  norm_num

/-- The exact exponential cannot be substituted for the first-order clock at
`τ=1`, `u=1`. -/
theorem exponential_identity_control :
    1 * Real.exp 1 ≠ acceleratedLocalTime 1 1 1 1 := by
  simpa using exponential_ne_firstOrder 1 1 1 1 zero_lt_one (by norm_num)

/-- Positivity of the linearized clock cannot be asserted without `-1<u`. -/
theorem unrestricted_clock_positivity_control :
    acceleratedLocalTime 1 1 (-2) 1 = -1 := by
  norm_num [acceleratedLocalTime]

/-- The signed exponential gap reverses for negative `τ`. -/
theorem negative_time_exponential_gap_control :
    (-1 : ℝ) * Real.exp 1 - acceleratedLocalTime (-1) 1 1 1 < 0 := by
  simpa using exponential_firstOrder_gap_negative (-1) 1 1 1 (by norm_num) (by norm_num)

/-- At negative `c`, the proposed rest-force sign is explicitly wrong. -/
theorem negative_c_force_control :
    staticForce 1 (-1) 0 1 = 1 := by
  simpa using staticForce_at_rest_of_negative_c 1 (-1) 1 (by norm_num)

/-- The inverse identities do not imply the opposite section-3 local-sign
convention; the finite matrices already distinguish the two conventions. -/
theorem local_sign_identification_control :
    metricQuadratic (entwurfMetric 1) ![1, 0, 0, 0] + 1 = 0 := by
  rw [entwurfMetric_quadratic]
  norm_num

end PalomarEinstein.E3
