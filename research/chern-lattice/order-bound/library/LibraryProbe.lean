import Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass
import Mathlib.Analysis.Meromorphic.FactorizedRational
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.CanonicalDecomposition
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Analytic
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# Active-library signature probe for the Weierstrass order count

This file adds no axioms and states no order-count theorem. Its purpose is to
record, under the configured Lean/Mathlib environment, the exact types of the
library declarations discussed in `REPORT.md`.
-/

open Filter Function Set Topology
open scoped Topology

-- The actual Weierstrass object and its proved analytic facts.
#check PeriodPair.weierstrassP
#check PeriodPair.meromorphic_weierstrassP
#check PeriodPair.order_weierstrassP
#check PeriodPair.derivWeierstrassP_sq
#check PeriodPair.latticeBasis
#check PeriodPair.weierstrassP_add_coe

-- Orders are in `WithTop ℤ`; the logarithmic derivative results are local.
#check meromorphicOrderAt
#check meromorphicOrderAt_eq_int_iff
#check meromorphicOrderAt_logDeriv_eq_neg_one
#check meromorphicOrderAt_logDeriv_nonneg
#check meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt
#check meromorphicOrderAt_comp_sub_const_eq_meromorphicOrderAt
#check meromorphicOrderAt_add_eq_left_of_lt
#check MeromorphicAt.meromorphicOrderAt_comp
#check MeromorphicNFAt.comp_analyticAt

-- Divisors, finite support, translation and finite zero/pole extraction.
#check MeromorphicOn.divisor
#check MeromorphicOn.divisor_apply
#check MeromorphicOn.divisor_support_finite_of_subset
#check MeromorphicOn.divisor_ball_support_finite
#check MeromorphicOn.divisor_comp_add_const_eq_divisor
#check MeromorphicOn.divisor_comp_sub_const_eq_divisor
#check MeromorphicOn.divisor_ball_comp_sub_const_eq_divisor_ball
#check MeromorphicOn.extract_zeros_poles
#check MeromorphicOn.exists_canonicalDecomp

-- Disk formulas: these do not sum orders over a translated fundamental cell.
#check MeromorphicOn.circleAverage_log_norm
#check AnalyticOnNhd.circleAverage_log_norm
#check AnalyticOnNhd.sum_divisor_le

-- Rectangle Cauchy--Goursat and circle Cauchy formulas.
#check Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable
#check Complex.integral_boundary_rect_eq_zero_of_continuousOn_of_differentiableOn
#check Complex.integral_boundary_rect_eq_zero_of_differentiableOn
#check circleIntegral.integral_sub_inv_of_mem_ball
#check circleIntegral.integral_sub_inv_smul_sub_smul
#check DiffContOnCl.two_pi_i_inv_smul_circleIntegral_sub_inv_smul

-- Fundamental domains and compactness of periodic ranges.
#check ZSpan.fundamentalDomain
#check ZSpan.mem_fundamentalDomain
#check ZSpan.fundamentalDomain_isBounded
#check ZSpan.exist_unique_vadd_mem_fundamentalDomain
#check ZSpan.isAddFundamentalDomain
#check ZLattice.isAddFundamentalDomain
#check IsZLattice.isCompact_range_of_periodic
#check Module.Basis.ofZLatticeBasis
#check Module.Basis.parallelepiped

-- Local inverse and real change-of-variables APIs (not a global degree theorem).
#check AnalyticAt.analyticAt_localInverse
#check HasStrictFDerivAt.localInverse
#check HasStrictFDerivAt.eventually_left_inverse
#check HasStrictFDerivAt.eventually_right_inverse
#check MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul

#print axioms PeriodPair.order_weierstrassP
#print axioms PeriodPair.derivWeierstrassP_sq
#print axioms meromorphicOrderAt_logDeriv_eq_neg_one
#print axioms MeromorphicOn.extract_zeros_poles
#print axioms MeromorphicOn.circleAverage_log_norm
#print axioms Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable
#print axioms circleIntegral.integral_sub_inv_of_mem_ball
#print axioms IsZLattice.isCompact_range_of_periodic
#print axioms HasStrictFDerivAt.eventually_left_inverse
