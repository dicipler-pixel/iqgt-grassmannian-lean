/-
Integrated E11 strengthening: constancy, rather than merely a pointwise
zero derivative, of metric squared speed along an affine geodesic.

The inverse H and the supplied coordinate derivative array DG may depend on
the parameter.  They are not assumed to be smooth; the exact hypotheses below
state all inverse, symmetry, chain-rule and geodesic data actually used.
-/
import PalomarEinstein.E11.Historical.Geodesics
import Mathlib.Analysis.Calculus.MeanValue

open scoped BigOperators Matrix

namespace PalomarEinstein.E11

open EinsteinSteps.Geodesics

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Constant function from an everywhere defined zero ordinary derivative.
This small wrapper keeps the subsequent geometric theorem's receipt focused. -/
theorem eq_of_hasDerivAt_zero_everywhere {f : ℝ → ℝ}
    (hf : ∀ t, HasDerivAt f 0 t) (s t : ℝ) : f s = f t := by
  have hdiff : Differentiable ℝ f := fun u => (hf u).differentiableAt
  exact is_const_of_deriv_eq_zero hdiff (fun u => (hf u).deriv) s t

/-- Global conservation of squared coordinate speed.  At every real parameter,
G is the metric along the curve, H is a two-sided matrix inverse, and DG is the
coordinate jet used by the chain rule.  No signature, positivity, non-null,
geodesic-existence, or asymptotic assertion is introduced. -/
theorem squaredSpeed_constant_of_affineResidual
    (G : ℝ → Metric ι) (H : ℝ → Metric ι)
    (DG : ℝ → MetricDerivative ι) (v a : ℝ → Vector ι)
    (hG : ∀ (t : ℝ) (μ ν : ι), HasDerivAt (fun s => G s μ ν)
      (∑ ρ, DG t ρ μ ν * v t ρ) t)
    (hv : ∀ (t : ℝ) (μ : ι), HasDerivAt (fun s => v s μ) (a t μ) t)
    (hgh : ∀ t, G t * H t = 1) (hhg : ∀ t, H t * G t = 1)
    (hg : ∀ t μ ν, G t μ ν = G t ν μ)
    (hD : ∀ t ρ μ ν, DG t ρ μ ν = DG t ρ ν μ)
    (hgeo : ∀ t, affineResidual (H t) (DG t) (a t) (v t) = 0)
    (s t : ℝ) :
    squaredSpeed (G s) (v s) = squaredSpeed (G t) (v t) := by
  have hzero (u : ℝ) : HasDerivAt (fun s => squaredSpeed (G s) (v s)) 0 u :=
    hasDerivAt_squaredSpeed_zero_of_affineResidual
      G (H u) (DG u) v a u (hG u) (hv u) (hgh u) (hhg u) (hg u) (hD u) (hgeo u)
  exact eq_of_hasDerivAt_zero_everywhere hzero s t

#print axioms eq_of_hasDerivAt_zero_everywhere
#print axioms squaredSpeed_constant_of_affineResidual

end
end PalomarEinstein.E11
