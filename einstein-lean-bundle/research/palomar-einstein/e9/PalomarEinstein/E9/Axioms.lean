import PalomarEinstein.E9.Controls
import PalomarEinstein.E9.DeterminantJet

/-!
# Kernel axiom audit for every retained E9 theorem

`scripts/check_sources.py` checks that this list has exactly the same fully
qualified declaration names as the source modules, with neither omissions nor
stale extras.  Only propext, Classical.choice, and Quot.sound are accepted.
-/

-- PalomarEinstein/E9/Controls.lean
#print axioms PalomarEinstein.E9.toy_einsteinR_00
#print axioms PalomarEinstein.E9.toy_einsteinS_00
#print axioms PalomarEinstein.E9.toy_contract_ne_einsteinR
#print axioms PalomarEinstein.E9.toy_eq43_wrong_sign
#print axioms PalomarEinstein.E9.toy_normalRiemann_wrong_factor
#print axioms PalomarEinstein.E9.toy_scalar_delta_two_dim_checked
#print axioms PalomarEinstein.E9.nonsymmetricH_not_symmetric
#print axioms PalomarEinstein.E9.toy_ricci_nonsymmetricH_01
#print axioms PalomarEinstein.E9.toy_ricci_nonsymmetricH_10
#print axioms PalomarEinstein.E9.ricci_symm_requires_inverse_symmetry_control
#print axioms PalomarEinstein.E9.nonsymGamma_trace
#print axioms PalomarEinstein.E9.nonsymGamma_not_lower_symmetric
#print axioms PalomarEinstein.E9.nonsymGamma_second
#print axioms PalomarEinstein.E9.zeroQ2_comm
#print axioms PalomarEinstein.E9.nonsymGamma_eq44_fails
#print axioms PalomarEinstein.E9.oneGamma_lower_symmetric
#print axioms PalomarEinstein.E9.oneGamma_second
#print axioms PalomarEinstein.E9.zeroQ1_comm
#print axioms PalomarEinstein.E9.oneGamma_trace_fails
#print axioms PalomarEinstein.E9.oneGamma_eq44_fails
#print axioms PalomarEinstein.E9.badDG_second
#print axioms PalomarEinstein.E9.badQ_not_comm
#print axioms PalomarEinstein.E9.badQ_eq44_fails
-- PalomarEinstein/E9/DeterminantJet.lean
#print axioms PalomarEinstein.E9.toyScalar_pos
#print axioms PalomarEinstein.E9.hasFDerivAt_toyLogSqrtDet
#print axioms PalomarEinstein.E9.coordDeriv_toyLogSqrtDet
#print axioms PalomarEinstein.E9.hasFDerivAt_toyScalar_inv_zero
#print axioms PalomarEinstein.E9.hasFDerivAt_toyLogRatio_zero
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyLogSqrtDet
#print axioms PalomarEinstein.E9.toyL_eq_analytic
#print axioms PalomarEinstein.E9.toyQ_eq_analytic
#print axioms PalomarEinstein.E9.analytic_toy_eq44_00
#print axioms PalomarEinstein.E9.analytic_toy_einsteinS_00
-- PalomarEinstein/E9/Geometry.lean
#print axioms PalomarEinstein.E9.lower_antisymm_last
#print axioms PalomarEinstein.E9.lower_first_bianchi
#print axioms PalomarEinstein.E9.scalar_delta_two_dim
-- PalomarEinstein/E9/Historical/Curvature.lean
#print axioms PalomarEinstein.E9.Historical.delta_mul_delta
#print axioms PalomarEinstein.E9.Historical.eq43_antisymm_last
#print axioms PalomarEinstein.E9.Historical.eq43_first_bianchi
#print axioms PalomarEinstein.E9.Historical.normalRiemann_eq_secondChristoffel
#print axioms PalomarEinstein.E9.Historical.eq44_contraction
#print axioms PalomarEinstein.E9.Historical.einsteinS_eq_zero_of_unimodular
#print axioms PalomarEinstein.E9.Historical.lower_dGamma_normal
#print axioms PalomarEinstein.E9.Historical.lower_eq43_normal
#print axioms PalomarEinstein.E9.Historical.normalRiemann_antisymm_first
#print axioms PalomarEinstein.E9.Historical.normalRiemann_antisymm_last
#print axioms PalomarEinstein.E9.Historical.normalRiemann_first_bianchi
#print axioms PalomarEinstein.E9.Historical.normalRiemann_pair_symm
#print axioms PalomarEinstein.E9.Historical.ricci_lower
#print axioms PalomarEinstein.E9.Historical.ricci_lower_eq43
#print axioms PalomarEinstein.E9.Historical.curvature_rotate
#print axioms PalomarEinstein.E9.Historical.ricci_symm
#print axioms PalomarEinstein.E9.Historical.ricci_normalRiemann_symm
-- PalomarEinstein/E9/Historical/CurvatureExamples.lean
#print axioms PalomarEinstein.E9.Historical.toyH_comm
#print axioms PalomarEinstein.E9.Historical.toyH_metric
#print axioms PalomarEinstein.E9.Historical.delta_inverse
#print axioms PalomarEinstein.E9.Historical.toy_eq43_B0101
#print axioms PalomarEinstein.E9.Historical.toy_contract43_00
#print axioms PalomarEinstein.E9.Historical.toy_ricci_lower_eq43_00
#print axioms PalomarEinstein.E9.Historical.toy_contract43_11
#print axioms PalomarEinstein.E9.Historical.toy_contract43_01
#print axioms PalomarEinstein.E9.Historical.toy_normalRiemann_0101
#print axioms PalomarEinstein.E9.Historical.toy_ricci_00
#print axioms PalomarEinstein.E9.Historical.toy_ricci_11
#print axioms PalomarEinstein.E9.Historical.toy_scalar
#print axioms PalomarEinstein.E9.Historical.toy_trace
#print axioms PalomarEinstein.E9.Historical.toy_second
#print axioms PalomarEinstein.E9.Historical.toy_Qcomm
#print axioms PalomarEinstein.E9.Historical.toy_Gamma_symm
#print axioms PalomarEinstein.E9.Historical.toy_eq44_00
#print axioms PalomarEinstein.E9.Historical.toy_eq44_11
#print axioms PalomarEinstein.E9.Historical.toy_lower_eq43
-- PalomarEinstein/E9/MetricJet.lean
#print axioms PalomarEinstein.E9.toyMetric_00
#print axioms PalomarEinstein.E9.toyMetric_01
#print axioms PalomarEinstein.E9.toyMetric_10
#print axioms PalomarEinstein.E9.toyMetric_11
#print axioms PalomarEinstein.E9.toyMetric_symm
#print axioms PalomarEinstein.E9.toyMetric_zero_eq_delta
#print axioms PalomarEinstein.E9.toyMetric_det
#print axioms PalomarEinstein.E9.toyMetric_det_pos
#print axioms PalomarEinstein.E9.hasFDerivAt_toyScalar
#print axioms PalomarEinstein.E9.coordDeriv_toyScalar
#print axioms PalomarEinstein.E9.coordDeriv_const
#print axioms PalomarEinstein.E9.coordDeriv_toyMetric_zero
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyMetric_const
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyScalar
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyMetric
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyMetric_eq
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyMetric_comm
#print axioms PalomarEinstein.E9.secondCoordDeriv_toyMetric_metric
#print axioms PalomarEinstein.E9.toyMetric_christoffelFirst_zero
#print axioms PalomarEinstein.E9.toyGamma_eq_metric_christoffel
#print axioms PalomarEinstein.E9.toyDGamma_eq_analytic_secondJet
#print axioms PalomarEinstein.E9.toy_lower_eq43_analytic
#print axioms PalomarEinstein.E9.analytic_normalRiemann_0101
#print axioms PalomarEinstein.E9.analytic_toy_scalar
