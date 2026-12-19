import PalomarEinstein.E4.TraceReversal
import PalomarEinstein.E4.DimensionControls
import PalomarEinstein.E4.Perihelion
import PalomarEinstein.E4.FoundationCorrections

/-!
# Integrated E4 historical/finite-component layer

The dependency order is contraction → trace reversal → dimension control;
perihelion algebra and symmetric/alternating corrections are independent.
No theorem here proves curvature, covariance, elliptic-integral asymptotics,
or a physical orbit from the Einstein field equations.
-/

#print axioms PalomarEinstein.E4.november25_iff_modernTraceReversed
#print axioms PalomarEinstein.E4.contract_eq_componentContraction_of_symm
#print axioms PalomarEinstein.E4.contraction_order_needs_inverse_symmetry_control
#print axioms PalomarEinstein.E4.trace_reversal_dimensionTwo_counterexample
#print axioms PalomarEinstein.E4.restored_prefactor_first_order
#print axioms PalomarEinstein.E4.literal_prefactor_first_order
#print axioms PalomarEinstein.E4.perihelion_eq13_of_rootSum
#print axioms PalomarEinstein.E4.perihelion_eq13_eq14_of_kepler
#print axioms PalomarEinstein.E4.alternating_rankFive_dimensionFour
#print axioms PalomarEinstein.E4.nonzeroSymmetricRankFive_not_alternating
