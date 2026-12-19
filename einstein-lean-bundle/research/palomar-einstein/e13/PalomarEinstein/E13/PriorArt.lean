import Historical.E13.PriorArt

/-! Public E13 names for the retained finite Minkowski and curvature-count layer.
The source/edition assertions live in the source audit, not in Lean's logical
namespace: the theorems below do not certify a historical priority ordering. -/

namespace PalomarEinstein.E13

alias interval_boost := EinsteinSteps.E13.interval_boost
alias boost_normalization_exists := EinsteinSteps.E13.boost_normalization_exists
alias curvatureComponents_formula := EinsteinSteps.E13.curvatureComponents_formula
alias minkowskiMatrix_mul_self := EinsteinSteps.E13.minkowskiMatrix_mul_self
alias minkowskiMatrix_det := EinsteinSteps.E13.minkowskiMatrix_det

/-- Arithmetic used to diagnose the printed Ricci--Levi-Civita surface case.
The source glyph is audited separately; this theorem proves only the counts. -/
theorem ricci_component_count_at_one :
    EinsteinSteps.E13.curvatureComponents 1 = 0 := by
  norm_num [EinsteinSteps.E13.curvatureComponents]

theorem ricci_component_count_at_two :
    EinsteinSteps.E13.curvatureComponents 2 = 1 := by
  norm_num [EinsteinSteps.E13.curvatureComponents]

theorem ricci_component_count_at_three :
    EinsteinSteps.E13.curvatureComponents 3 = 6 := by
  norm_num [EinsteinSteps.E13.curvatureComponents]

theorem ricci_component_count_at_four :
    EinsteinSteps.E13.curvatureComponents 4 = 20 := by
  norm_num [EinsteinSteps.E13.curvatureComponents]

/-- The count is zero at the printed `n = 1` and one at the required `n = 2`.
This does not by itself prove the bibliographic correction or the general
linear-independence argument for Riemann-curvature components. -/
theorem ricci_surface_case_count_correction :
    EinsteinSteps.E13.curvatureComponents 1 = 0 ∧
      EinsteinSteps.E13.curvatureComponents 2 = 1 := by
  exact ⟨ricci_component_count_at_one, ricci_component_count_at_two⟩

#print axioms PalomarEinstein.E13.interval_boost
#print axioms PalomarEinstein.E13.boost_normalization_exists
#print axioms PalomarEinstein.E13.curvatureComponents_formula
#print axioms PalomarEinstein.E13.minkowskiMatrix_mul_self
#print axioms PalomarEinstein.E13.minkowskiMatrix_det
#print axioms PalomarEinstein.E13.ricci_component_count_at_one
#print axioms PalomarEinstein.E13.ricci_component_count_at_two
#print axioms PalomarEinstein.E13.ricci_component_count_at_three
#print axioms PalomarEinstein.E13.ricci_component_count_at_four
#print axioms PalomarEinstein.E13.ricci_surface_case_count_correction

end PalomarEinstein.E13
