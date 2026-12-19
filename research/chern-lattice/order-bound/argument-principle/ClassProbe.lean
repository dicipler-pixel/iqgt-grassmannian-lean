import Mathlib
open MeasureTheory Complex
#print VAddInvariantMeasure
#check @AddSubgroup.isClosed_of_discreteTopology
#check MeasureTheory.Measure.add_left
#check MeasureTheory.vaddInvariantMeasure
#synth DiscreteTopology (Submodule.span ℤ (Set.range (Complex.basisOneI : Module.Basis (Fin 2) ℝ ℂ)))
