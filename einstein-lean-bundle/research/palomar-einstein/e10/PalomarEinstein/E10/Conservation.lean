import PalomarEinstein.E10.Historical.Conservation

/-!
# Conditional finite conservation layer

The accepted historical development is preserved byte-identically.  Its covariant
Riemann derivative `D`, symmetry/Bianchi hypotheses, metric-inverse identity,
Leibniz inputs and nonzero coupling are assumptions of the component theorems,
not consequences of a manifold or of source equation (55).
-/

export EinsteinSteps.Conservation
  (second_bianchi_at_connection_zero
   twice_contracted_second_bianchi
   ricci_divergence_eq_half_scalarDerivative
   einsteinLambda_divergence_zero
   full_einsteinLambda_divergence_zero
   matter_divergence_zero_of_field_equation
   reduce_52_to_52a
   conservation_56_of_55_and_52a)
