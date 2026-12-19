import EllipticOpen
import Mathlib.Topology.Covering.Quotient
import Mathlib.Topology.LocallyConstant.Basic

open Filter Function Set Topology
open scoped Topology OnePoint

#check AddSubgroup.isAddQuotientCoveringMap_of_comm
#check IsAddQuotientCoveringMap.isLocalHomeomorph
#check IsAddQuotientCoveringMap.isCoveringMap
#check isDiscrete_iff_discreteTopology
#check IsLocalHomeomorphOn.comp
#check IsLocalHomeomorphOn.mk
#check IsLocalHomeomorphOn.of_comp_left
#check IsLocalHomeomorphOn.of_comp_right
#check AnalyticAt.hasStrictDerivAt
#check HasStrictDerivAt.hasStrictFDerivAt_equiv
#check HasStrictFDerivAt.toOpenPartialHomeomorph
#check Nat.card_congr
#check IsLocallyConstant.apply_eq_of_isPreconnected
#check Bundle.Trivialization.preimageSingletonHomeomorph
#check PeriodPair.derivWeierstrassP_sq
#check ChernLattice.Global.exists_analytic_local_inverse
#check ChernLattice.Global.torusEllipticMap_eq_infty_iff
#check ChernLattice.Global.invWeierstrassP_order
#check ChernLattice.Global.invWeierstrassP_analyticAt
#check OnePoint.isOpenEmbedding_coe
#check OnePoint.isOpen_coe
#check OnePoint.nhds_coe_eq
#check OnePoint.continuous_coe
#check OnePoint.t2Space
