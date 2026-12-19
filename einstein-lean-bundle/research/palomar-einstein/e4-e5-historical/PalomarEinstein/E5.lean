import PalomarEinstein.E5.Lorentz
import PalomarEinstein.E5.Measurements
import PalomarEinstein.E5.Fizeau
import PalomarEinstein.E5.Conventions
import PalomarEinstein.E5.AppendixControls

/-!
# Integrated E5/Lawson historical/finite-coordinate layer

Real boosts use signature `(+,+,+,-)` and the signed sublight domain.  The
Euclidean four-square identity is complex-valued after `x4 = i*c*t`.  Gaussian
coefficients are a finite quadratic-form layer only.  Edition-specific source
and electronic-transcription defects are audited outside this wrapper.
-/

#print axioms PalomarEinstein.E5Lawson.appendixI_coefficients
#print axioms PalomarEinstein.E5Lawson.boost_interval
#print axioms PalomarEinstein.E5Lawson.relativity_of_simultaneity
#print axioms PalomarEinstein.E5Lawson.moving_rod_length_contraction
#print axioms PalomarEinstein.E5Lawson.coordinate_time_of_proper_time
#print axioms PalomarEinstein.E5Lawson.boost_worldline_velocity_addition
#print axioms PalomarEinstein.E5Lawson.fizeau_first_order_remainder
#print axioms PalomarEinstein.E5Lawson.fizeau_first_order_not_exact
#print axioms PalomarEinstein.E5Lawson.imaginary_time_identity
#print axioms PalomarEinstein.E5Lawson.real_minkowski_not_euclidean
#print axioms PalomarEinstein.E5Lawson.gaussian_offDiagonal_factor_two_control
#print axioms PalomarEinstein.E5Lawson.omitted_mu_forces_zero_velocity
#print axioms PalomarEinstein.E5Lawson.doubleScaling_nullCone_not_interval
