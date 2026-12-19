import PalomarEinstein.E11.Historical.Geodesics
import PalomarEinstein.E11.ConservedSpeed

/-!
# E11 geodesics: finite components and local one-variable calculus

The historical declarations remain in `EinsteinSteps.Geodesics`; the integrated
constant-speed conclusion is `PalomarEinstein.E11.squaredSpeed_constant_of_affineResidual`.
The covered layers are finite coefficient algebra and genuine `HasDerivAt` /
interval-integral calculus in a real parameter.  The constant-metric action is a
quadratic action with fixed-endpoint variations, not the general `∫ ds` problem.

No geodesic existence theorem, general covariance argument, non-null arc-length
construction, null-geodesic parameterization, or weak-field error estimate is
asserted.  Einstein's free-particle law and the already-truncated equation (67)
retain their physical and idealization hypotheses.  `E11.Controls` is deliberately
not imported by this production wrapper.
-/
