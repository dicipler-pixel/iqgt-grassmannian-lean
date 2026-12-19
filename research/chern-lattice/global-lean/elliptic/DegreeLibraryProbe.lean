import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Covering.FundamentalGroupCircle
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.Compactification.OnePoint.Sphere
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.Calculus.DifferentialForm.Basic

/-! Active-library signatures used by the global-degree audit.

This file intentionally introduces no new theorem: absence of a general degree
framework is a source audit, not a proposition proved by Lean.  The printed
dependency reports check the positive library ingredients actually cited.
-/

#check IsCoveringMapOn.of_isLocalHomeomorphOn
#check AddCircle.windingNumber
#check AddCircle.windingNumberIso
#check AddCircle.windingNumber_eq_div
#check AddCircle.windingNumber_zsmulLoop
#check stereographic
#check onePointEquivSphereOfFinrankEq
#check MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul
#check HomotopyGroup.Pi
#check extDeriv

#print axioms IsCoveringMapOn.of_isLocalHomeomorphOn
#print axioms AddCircle.windingNumberIso
#print axioms AddCircle.windingNumber_eq_div
#print axioms AddCircle.windingNumber_zsmulLoop
#print axioms onePointEquivSphereOfFinrankEq
#print axioms MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul
