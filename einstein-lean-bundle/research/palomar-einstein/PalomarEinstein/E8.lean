import PalomarEinstein.E8.TensorCore
import PalomarEinstein.E8.InverseMetric
import PalomarEinstein.E8.Polar

/-!
# E8 finite tensor core

This wrapper covers finite real coordinate components and genuine `fderiv`
coordinate calculus.  It is not a smooth-manifold bridge, a proof of coordinate
covariance, or a field-equation development.  In 1916 GR modules the time index
is zero-based `3` and the example signature is `(-,-,-,+)`; the general finite
identities are signature-independent.  `E8.Controls` is a test-only consumer.
-/

namespace PalomarEinstein.E8

/-- Accepted historical covariant-metric compatibility, with global inverse data. -/
alias covariant_metric_eq_zero := EinsteinSteps.E8.covariant_metric_eq_zero

/-- The antisymmetric covector derivative is the ordinary curl. -/
alias covariant_covector_curl := EinsteinSteps.E8.covariant_covector_antisymm

/-- Koszul elimination identifies the first Christoffel bracket. -/
alias lowered_eq_christoffelFirst :=
  EinsteinSteps.E8.lowered_eq_christoffelFirst

/-- Componentwise uniqueness of a torsion-free metric-compatible connection. -/
alias leviCivita_component_uniqueness :=
  EinsteinSteps.E8.eq_christoffel_of_torsionFree_metricCompatible

/-- Einstein's explicit 1916 diagonal `(-,-,-,+)` example. -/
alias minkowski_signature := EinsteinSteps.E8.einsteinMinkowski_diagonal

/-- Every constant-metric first Christoffel bracket vanishes. -/
alias christoffelFirst_flat := EinsteinSteps.E8.christoffelFirst_const

/-- Every constant-metric second Christoffel bracket vanishes. -/
alias christoffel_flat := EinsteinSteps.E8.christoffel_const

/-- The Minkowski Christoffel connection vanishes for arbitrary supplied `h`. -/
alias minkowski_christoffel_flat := EinsteinSteps.E8.einsteinMinkowski_christoffel

end PalomarEinstein.E8
