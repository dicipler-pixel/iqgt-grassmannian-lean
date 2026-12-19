/-
Finite-coordinate geodesic algebra following Einstein (1916), §§9, 13, 21.
The inverse metric is named h throughout.  D ρ μ ν represents ∂_ρ g_{μν}.
No differentiability or limiting assertion is hidden in these algebraic definitions.
-/
import Mathlib.Data.Matrix.Mul
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open scoped BigOperators Matrix

namespace EinsteinSteps.Geodesics

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

abbrev Vector (ι : Type*) := ι → ℝ
abbrev Metric (ι : Type*) [DecidableEq ι] := Matrix ι ι ℝ
abbrev MetricDerivative (ι : Type*) [DecidableEq ι] := ι → Metric ι

/-- Christoffel symbol of the first kind, Einstein's (21). -/
def lower (D : MetricDerivative ι) (μ ν σ : ι) : ℝ :=
  (D ν μ σ + D μ ν σ - D σ μ ν) / 2

/-- Raising the third index of the lower Christoffel symbol, Einstein's (23). -/
def upper (h : Metric ι) (D : MetricDerivative ι) (μ ν τ : ι) : ℝ :=
  ∑ σ, h τ σ * lower D μ ν σ

/-- Einstein's capital Gamma of (45): the negative of the Christoffel symbol. -/
def einsteinConnection (h : Metric ι) (D : MetricDerivative ι) (μ ν τ : ι) : ℝ :=
  -upper h D μ ν τ

def quadratic (Γ : ι → ι → ι → ℝ) (v : Vector ι) (τ : ι) : ℝ :=
  ∑ μ, ∑ ν, Γ μ ν τ * v μ * v ν

/-- The covariant residual in (20d), after using symmetry of g to write its
acceleration term as g.mulVec a. -/
def covariantEL (g : Metric ι) (D : MetricDerivative ι)
    (a v : Vector ι) : Vector ι :=
  g *ᵥ a + quadratic (lower D) v

/-- The contravariant residual in (22): a + {μν choose τ} vμ vν. -/
def affineResidual (h : Metric ι) (D : MetricDerivative ι)
    (a v : Vector ι) : Vector ι :=
  a + quadratic (upper h D) v

omit [Fintype ι] in
lemma lower_symmetric (D : MetricDerivative ι)
    (hD : ∀ ρ μ ν, D ρ μ ν = D ρ ν μ) (μ ν σ : ι) :
    lower D μ ν σ = lower D ν μ σ := by
  unfold lower
  rw [hD σ μ ν]
  ring

lemma quadratic_upper (h : Metric ι) (D : MetricDerivative ι) (v : Vector ι) :
    quadratic (upper h D) v = h *ᵥ quadratic (lower D) v := by
  funext τ
  simp only [quadratic, upper, Matrix.mulVec, dotProduct,
    Finset.sum_mul, Finset.mul_sum]
  -- Put every sum in the order σ, μ, ν and compare summands.
  rw [show (∑ μ, ∑ ν, ∑ σ, h τ σ * lower D μ ν σ * v μ * v ν) =
      ∑ μ, ∑ σ, ∑ ν, h τ σ * lower D μ ν σ * v μ * v ν by
    apply Finset.sum_congr rfl
    intro μ _
    rw [Finset.sum_comm]]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro σ _
  apply Finset.sum_congr rfl
  intro μ _
  apply Finset.sum_congr rfl
  intro ν _
  ring

lemma affineResidual_eq_raise_covariantEL
    (g h : Metric ι) (hg : h * g = 1) (D : MetricDerivative ι) (a v : Vector ι) :
    affineResidual h D a v = h *ᵥ covariantEL g D a v := by
  unfold affineResidual covariantEL
  rw [Matrix.mulVec_add, Matrix.mulVec_mulVec, hg, Matrix.one_mulVec,
    ← quadratic_upper]

lemma covariantEL_eq_lower_affineResidual
    (g h : Metric ι) (hg : g * h = 1) (D : MetricDerivative ι) (a v : Vector ι) :
    covariantEL g D a v = g *ᵥ affineResidual h D a v := by
  unfold affineResidual covariantEL
  rw [Matrix.mulVec_add, quadratic_upper, Matrix.mulVec_mulVec, hg,
    Matrix.one_mulVec]

/-- Under metric invertibility, Einstein's (20d) and (22) are equivalent. -/
theorem covariantEL_zero_iff_affineResidual_zero
    (g h : Metric ι) (hgh : g * h = 1) (hhg : h * g = 1)
    (D : MetricDerivative ι) (a v : Vector ι) :
    covariantEL g D a v = 0 ↔ affineResidual h D a v = 0 := by
  constructor
  · intro he
    rw [affineResidual_eq_raise_covariantEL g h hhg D a v, he, Matrix.mulVec_zero]
  · intro ha
    rw [covariantEL_eq_lower_affineResidual g h hgh D a v, ha, Matrix.mulVec_zero]

lemma quadratic_einsteinConnection (h : Metric ι) (D : MetricDerivative ι)
    (v : Vector ι) (τ : ι) :
    quadratic (einsteinConnection h D) v τ = -quadratic (upper h D) v τ := by
  simp [quadratic, einsteinConnection, neg_mul, Finset.sum_neg_distrib]

/-- The affine form (22) is exactly Einstein's capital-Gamma equation (46). -/
theorem affineResidual_zero_iff_einstein_motion
    (h : Metric ι) (D : MetricDerivative ι) (a v : Vector ι) (τ : ι) :
    affineResidual h D a v τ = 0 ↔
      a τ = quadratic (einsteinConnection h D) v τ := by
  rw [quadratic_einsteinConnection]
  unfold affineResidual
  change a τ + quadratic (upper h D) v τ = 0 ↔ a τ = -quadratic (upper h D) v τ
  constructor
  · intro he
    calc
      a τ = (a τ + quadratic (upper h D) v τ) - quadratic (upper h D) v τ := by ring
      _ = -quadratic (upper h D) v τ := by rw [he]; ring
  · intro he
    rw [he]
    ring

/-- A velocity concentrated on the time coordinate isolates the (4,4) term. -/
lemma quadratic_single (Γ : ι → ι → ι → ℝ) (time τ : ι) :
    quadratic Γ (Pi.single time (1 : ℝ)) τ = Γ time time τ := by
  classical
  simp [quadratic, Pi.single_apply]

/-- Exact algebraic form of Einstein's quasistatic spatial connection.  The
assumptions are the retained diagonal inverse-metric data h τ τ = -1 and the
vanishing time derivatives in §21, not an asymptotic estimate. -/
lemma einsteinConnection_quasistatic_spatial
    (h : Metric ι) (D : MetricDerivative ι) (time τ : ι)
    (hstatic : ∀ α, D time time α = 0)
    (hoffdiag : ∀ α, α ≠ τ → h τ α = 0)
    (hsign : h τ τ = -1) :
    einsteinConnection h D time time τ = -(1 / 2 : ℝ) * D τ time time := by
  unfold einsteinConnection upper
  rw [Finset.sum_eq_single τ]
  · rw [hsign]
    have hl : lower D time time τ = -(1 / 2 : ℝ) * D τ time time := by
      unfold lower
      rw [hstatic τ]
      ring
    rw [hl]
    ring
  · intro α _ hα
    rw [hoffdiag α hα]
    ring
  · intro hτ
    simp at hτ

/-- Einstein's §21 equation (67), as an exact consequence of his already
truncated slow-motion and quasistatic equations.  No claim about discarded
higher-order terms is made. -/
theorem newtonian_truncated_motion
    (h : Metric ι) (D : MetricDerivative ι) (a : Vector ι) (time τ : ι)
    (hstatic : ∀ α, D time time α = 0)
    (hoffdiag : ∀ α, α ≠ τ → h τ α = 0)
    (hsign : h τ τ = -1)
    (hmotion : a τ = quadratic (einsteinConnection h D) (Pi.single time 1) τ) :
    a τ = -(1 / 2 : ℝ) * D τ time time := by
  rw [quadratic_single, einsteinConnection_quasistatic_spatial h D time τ
    hstatic hoffdiag hsign] at hmotion
  exact hmotion

/-- Constant metric components give straight, uniformly parametrized solutions. -/
theorem affineResidual_constant_metric
    (h : Metric ι) (a v : Vector ι) (τ : ι) :
    affineResidual h (fun _ _ _ => 0) a v τ = a τ := by
  simp [affineResidual, quadratic, upper, lower]


/-- Three nested finite sums, rotated without any analytic limit. -/
lemma sum_three_rotate (F : ι → ι → ι → ℝ) :
    (∑ ρ, ∑ μ, ∑ ν, F ρ μ ν) = ∑ ν, ∑ ρ, ∑ μ, F ρ μ ν := by
  calc
    (∑ ρ, ∑ μ, ∑ ν, F ρ μ ν) = ∑ ρ, ∑ ν, ∑ μ, F ρ μ ν := by
      apply Finset.sum_congr rfl
      intro ρ _
      rw [Finset.sum_comm]
    _ = ∑ ν, ∑ ρ, ∑ μ, F ρ μ ν := by rw [Finset.sum_comm]

/-- Symmetric coordinate bilinear form. -/
def bilinear (g : Metric ι) (u v : Vector ι) : ℝ := u ⬝ᵥ g *ᵥ v

/-- Cubic contraction of a three-index coordinate array. -/
def cubic (T : ι → ι → ι → ℝ) (u v w : Vector ι) : ℝ :=
  ∑ ρ, ∑ μ, ∑ ν, T ρ μ ν * u ρ * v μ * w ν

lemma cubic_eq_dot_quadratic (T : ι → ι → ι → ℝ) (v : Vector ι) :
    cubic T v v v = v ⬝ᵥ quadratic T v := by
  unfold cubic quadratic dotProduct
  simp only [Finset.mul_sum]
  rw [sum_three_rotate (fun ρ μ ν => T ρ μ ν * v ρ * v μ * v ν)]
  apply Finset.sum_congr rfl
  intro ν _
  apply Finset.sum_congr rfl
  intro ρ _
  apply Finset.sum_congr rfl
  intro μ _
  ring

/-- Metric compatibility follows from the explicit Christoffel formula and
symmetry of the differentiated metric components. -/
lemma metric_compatibility (D : MetricDerivative ι)
    (hD : ∀ ρ μ ν, D ρ μ ν = D ρ ν μ) (ρ μ ν : ι) :
    D ρ μ ν = lower D ρ μ ν + lower D ρ ν μ := by
  unfold lower
  rw [hD ρ ν μ]
  ring

lemma cubic_swap_lower (D : MetricDerivative ι) (v : Vector ι) :
    cubic (fun ρ μ ν => lower D ρ ν μ) v v v = cubic (lower D) v v v := by
  unfold cubic
  apply Finset.sum_congr rfl
  intro ρ _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro μ _
  apply Finset.sum_congr rfl
  intro ν _
  ring

/-- The directional metric derivative is twice the lower-Christoffel
contraction, with all finite-index permutations explicit. -/
lemma cubic_metric_derivative (D : MetricDerivative ι)
    (hD : ∀ ρ μ ν, D ρ μ ν = D ρ ν μ) (v : Vector ι) :
    cubic D v v v = 2 * (v ⬝ᵥ quadratic (lower D) v) := by
  calc
    cubic D v v v = cubic (lower D) v v v +
        cubic (fun ρ μ ν => lower D ρ ν μ) v v v := by
      unfold cubic
      simp_rw [metric_compatibility D hD]
      simp only [add_mul, Finset.sum_add_distrib]
    _ = cubic (lower D) v v v + cubic (lower D) v v v := by
      rw [cubic_swap_lower]
    _ = 2 * (v ⬝ᵥ quadratic (lower D) v) := by
      simp only [cubic_eq_dot_quadratic]
      ring

lemma bilinear_eq_sum (g : Metric ι) (u v : Vector ι) :
    bilinear g u v = ∑ μ, ∑ ν, g μ ν * u μ * v ν := by
  simp only [bilinear, dotProduct, Matrix.mulVec, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro μ _
  apply Finset.sum_congr rfl
  intro ν _
  ring

lemma bilinear_comm_of_symmetric (g : Metric ι)
    (hg : ∀ μ ν, g μ ν = g ν μ) (u v : Vector ι) :
    bilinear g u v = bilinear g v u := by
  rw [bilinear_eq_sum, bilinear_eq_sum, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro μ _
  apply Finset.sum_congr rfl
  intro ν _
  rw [hg μ ν]
  ring

lemma dot_covariantEL (g : Metric ι) (D : MetricDerivative ι) (a v : Vector ι) :
    v ⬝ᵥ covariantEL g D a v =
      bilinear g v a + v ⬝ᵥ quadratic (lower D) v := by
  unfold covariantEL bilinear
  rw [dotProduct_add]

/-- Product-rule form of d(g(v,v))/dt along a curve. -/
def speedDerivative (g : Metric ι) (D : MetricDerivative ι)
    (a v : Vector ι) : ℝ :=
  cubic D v v v + bilinear g a v + bilinear g v a

/-- Speed conservation in residual form: no affine assumption is needed here. -/
theorem speedDerivative_eq_two_covariantEL
    (g : Metric ι) (hg : ∀ μ ν, g μ ν = g ν μ)
    (D : MetricDerivative ι) (hD : ∀ ρ μ ν, D ρ μ ν = D ρ ν μ)
    (a v : Vector ι) :
    speedDerivative g D a v = 2 * (v ⬝ᵥ covariantEL g D a v) := by
  unfold speedDerivative
  rw [cubic_metric_derivative D hD v, bilinear_comm_of_symmetric g hg a v,
    dot_covariantEL]
  ring

theorem speedDerivative_zero_of_covariantEL
    (g : Metric ι) (hg : ∀ μ ν, g μ ν = g ν μ)
    (D : MetricDerivative ι) (hD : ∀ ρ μ ν, D ρ μ ν = D ρ ν μ)
    (a v : Vector ι) (hgeo : covariantEL g D a v = 0) :
    speedDerivative g D a v = 0 := by
  rw [speedDerivative_eq_two_covariantEL g hg D hD a v, hgeo]
  simp

/-- Affine Levi--Civita geodesics preserve their metric squared speed. -/
theorem speedDerivative_zero_of_affineResidual
    (g h : Metric ι) (hgh : g * h = 1) (hhg : h * g = 1)
    (hg : ∀ μ ν, g μ ν = g ν μ)
    (D : MetricDerivative ι) (hD : ∀ ρ μ ν, D ρ μ ν = D ρ ν μ)
    (a v : Vector ι) (hgeo : affineResidual h D a v = 0) :
    speedDerivative g D a v = 0 := by
  apply speedDerivative_zero_of_covariantEL g hg D hD a v
  exact (covariantEL_zero_iff_affineResidual_zero g h hgh hhg D a v).2 hgeo


/-- Squared coordinate speed, before any signature or positivity assumption. -/
def squaredSpeed (g : Metric ι) (v : Vector ι) : ℝ :=
  ∑ μ, ∑ ν, g μ ν * v μ * v ν

lemma squaredSpeed_eq_bilinear (g : Metric ι) (v : Vector ι) :
    squaredSpeed g v = bilinear g v v := by
  exact (bilinear_eq_sum g v v).symm

lemma sum_chainRule_cubic (D : MetricDerivative ι) (v : Vector ι) :
    (∑ μ, ∑ ν, (∑ ρ, D ρ μ ν * v ρ) * v μ * v ν) = cubic D v v v := by
  simp only [cubic, Finset.sum_mul, Finset.mul_sum]
  rw [sum_three_rotate (fun μ ν ρ => D ρ μ ν * v ρ * v μ * v ν)]

/-- Ordinary differentiation of squared speed along a finite-coordinate curve.
The metric path G has the chain-rule derivative induced by DG and v. -/
theorem hasDerivAt_squaredSpeed
    (G : ℝ → Metric ι) (DG : MetricDerivative ι) (v a : ℝ → Vector ι) (t : ℝ)
    (hG : ∀ μ ν, HasDerivAt (fun s => G s μ ν)
      (∑ ρ, DG ρ μ ν * v t ρ) t)
    (hv : ∀ μ, HasDerivAt (fun s => v s μ) (a t μ) t) :
    HasDerivAt (fun s => squaredSpeed (G s) (v s))
      (speedDerivative (G t) DG (a t) (v t)) t := by
  have hterm (μ ν : ι) : HasDerivAt (fun s => G s μ ν * v s μ * v s ν)
      ((∑ ρ, DG ρ μ ν * v t ρ) * v t μ * v t ν +
        G t μ ν * a t μ * v t ν + G t μ ν * v t μ * a t ν) t := by
    convert ((hG μ ν).mul (hv μ)).mul (hv ν) using 1 <;>
      simp only [Pi.mul_apply] <;> ring
  have hsum : HasDerivAt (fun s => ∑ μ, ∑ ν, G s μ ν * v s μ * v s ν)
      (∑ μ, ∑ ν, ((∑ ρ, DG ρ μ ν * v t ρ) * v t μ * v t ν +
        G t μ ν * a t μ * v t ν + G t μ ν * v t μ * a t ν)) t := by
    apply HasDerivAt.fun_sum
    intro μ _
    apply HasDerivAt.fun_sum
    intro ν _
    exact hterm μ ν
  unfold squaredSpeed speedDerivative
  convert hsum using 1
  simp only [Finset.sum_add_distrib, bilinear_eq_sum]
  rw [sum_chainRule_cubic]

/-- Differential conservation form for an affine geodesic. -/
theorem hasDerivAt_squaredSpeed_zero_of_affineResidual
    (G : ℝ → Metric ι) (H : Metric ι) (DG : MetricDerivative ι)
    (v a : ℝ → Vector ι) (t : ℝ)
    (hG : ∀ μ ν, HasDerivAt (fun s => G s μ ν)
      (∑ ρ, DG ρ μ ν * v t ρ) t)
    (hv : ∀ μ, HasDerivAt (fun s => v s μ) (a t μ) t)
    (hgh : G t * H = 1) (hhg : H * G t = 1)
    (hg : ∀ μ ν, G t μ ν = G t ν μ)
    (hD : ∀ ρ μ ν, DG ρ μ ν = DG ρ ν μ)
    (hgeo : affineResidual H DG (a t) (v t) = 0) :
    HasDerivAt (fun s => squaredSpeed (G s) (v s)) 0 t := by
  have hd := hasDerivAt_squaredSpeed G DG v a t hG hv
  have hz := speedDerivative_zero_of_affineResidual (G t) H hgh hhg hg DG hD
    (a t) (v t) hgeo
  rwa [hz] at hd


/-- Cross term in a constant-metric quadratic action variation. -/
def actionCross (g : Metric ι) (c w : Vector ι) : ℝ :=
  ∑ μ, ∑ ν, g μ ν * (w μ * c ν + c μ * w ν)

/-- Exact binomial expansion, including the second-order term. -/
lemma squaredSpeed_variation (g : Metric ι) (c w : Vector ι) (ε : ℝ) :
    squaredSpeed g (fun μ => c μ + ε * w μ) =
      squaredSpeed g c + ε * actionCross g c w + ε * ε * squaredSpeed g w := by
  unfold squaredSpeed actionCross
  have hterm (x y : ι) : g x y * (c x + ε * w x) * (c y + ε * w y) =
      g x y * c x * c y + ε * (g x y * (w x * c y + c x * w y)) +
        ε * ε * (g x y * w x * w y) := by
    ring
  simp_rw [hterm]
  simp only [Finset.sum_add_distrib, Finset.mul_sum]

/-- Quadratic action of a constant-velocity curve varied by εw. -/
def flatAction (g : Metric ι) (c : Vector ι) (w : ℝ → Vector ι)
    (l r ε : ℝ) : ℝ :=
  ∫ t in l..r, squaredSpeed g (fun μ => c μ + ε * w t μ)

/-- The integrated action is exactly quadratic in ε; there is no differentiation
under an integral hidden in the subsequent derivative computation. -/
lemma flatAction_polynomial
    (g : Metric ι) (c : Vector ι) (w : ℝ → Vector ι) (l r ε : ℝ)
    (hB : IntervalIntegrable (fun _ : ℝ => squaredSpeed g c) MeasureTheory.volume l r)
    (hC : IntervalIntegrable (fun t => actionCross g c (w t)) MeasureTheory.volume l r)
    (hQ : IntervalIntegrable (fun t => squaredSpeed g (w t)) MeasureTheory.volume l r) :
    flatAction g c w l r ε =
      (∫ _t in l..r, squaredSpeed g c) + ε * (∫ t in l..r, actionCross g c (w t)) +
        ε * ε * (∫ t in l..r, squaredSpeed g (w t)) := by
  unfold flatAction
  simp_rw [squaredSpeed_variation]
  rw [intervalIntegral.integral_add
    (hB.add (hC.const_mul ε)) (hQ.const_mul (ε * ε))]
  rw [intervalIntegral.integral_add hB (hC.const_mul ε)]
  simp only [intervalIntegral.integral_const_mul]

/-- The exact action polynomial has the expected first variation. -/
theorem hasDerivAt_flatAction
    (g : Metric ι) (c : Vector ι) (w : ℝ → Vector ι) (l r : ℝ)
    (hB : IntervalIntegrable (fun _ : ℝ => squaredSpeed g c) MeasureTheory.volume l r)
    (hC : IntervalIntegrable (fun t => actionCross g c (w t)) MeasureTheory.volume l r)
    (hQ : IntervalIntegrable (fun t => squaredSpeed g (w t)) MeasureTheory.volume l r) :
    HasDerivAt (flatAction g c w l r) (∫ t in l..r, actionCross g c (w t)) 0 := by
  have hp : flatAction g c w l r = fun ε =>
      (∫ _t in l..r, squaredSpeed g c) + ε * (∫ t in l..r, actionCross g c (w t)) +
        ε * ε * (∫ t in l..r, squaredSpeed g (w t)) := by
    funext ε
    exact flatAction_polynomial g c w l r ε hB hC hQ
  rw [hp]
  convert ((hasDerivAt_const (x := (0 : ℝ))
      (∫ _t in l..r, squaredSpeed g c)).add
    ((hasDerivAt_id (0 : ℝ)).mul_const
      (∫ t in l..r, actionCross g c (w t)))).add
    (((hasDerivAt_id (0 : ℝ)).mul (hasDerivAt_id (0 : ℝ))).mul_const
      (∫ t in l..r, squaredSpeed g (w t))) using 1
  · funext ε
    simp only [Pi.add_apply, Pi.mul_apply, id_eq]
  · simp only [Pi.mul_apply, id_eq]
    ring

/-- Fixed endpoints turn the flat first variation into the integral of a
total derivative, hence into zero. -/
lemma integral_actionCross_zero_of_fixedEndpoints
    (g : Metric ι) (c : Vector ι) (η : ℝ → Vector ι)
    (w : ℝ → Vector ι) (l r : ℝ)
    (hη : ∀ μ t, HasDerivAt (fun s => η s μ) (w t μ) t)
    (hC : IntervalIntegrable (fun t => actionCross g c (w t)) MeasureTheory.volume l r)
    (hl : η l = 0) (hr : η r = 0) :
    (∫ t in l..r, actionCross g c (w t)) = 0 := by
  let F : ℝ → ℝ := fun t =>
    ∑ μ, ∑ ν, g μ ν * (η t μ * c ν + c μ * η t ν)
  have hterm (μ ν : ι) (t : ℝ) : HasDerivAt
      (fun s => g μ ν * (η s μ * c ν + c μ * η s ν))
      (g μ ν * (w t μ * c ν + c μ * w t ν)) t := by
    convert (((hη μ t).mul_const (c ν)).const_mul (g μ ν)).add
      (((hη ν t).const_mul (c μ)).const_mul (g μ ν)) using 1 <;>
      (try funext s) <;> (try simp only [Pi.add_apply, Pi.mul_apply]) <;> ring
  have hF (t : ℝ) : HasDerivAt F (actionCross g c (w t)) t := by
    unfold F actionCross
    apply HasDerivAt.fun_sum
    intro μ _
    apply HasDerivAt.fun_sum
    intro ν _
    exact hterm μ ν t
  have hderivF : deriv F = fun t => actionCross g c (w t) := by
    funext t
    exact (hF t).deriv
  have hint : IntervalIntegrable (deriv F) MeasureTheory.volume l r := by
    rwa [hderivF]
  rw [← hderivF, intervalIntegral.integral_deriv_eq_sub
    (fun t _ => (hF t).differentiableAt) hint]
  simp [F, hl, hr]

/-- Genuine integrated stationarity of the constant-metric quadratic action for
all differentiable fixed-endpoint variations with the stated integrability. -/
theorem hasDerivAt_flatAction_zero_of_fixedEndpoints
    (g : Metric ι) (c : Vector ι) (η : ℝ → Vector ι)
    (w : ℝ → Vector ι) (l r : ℝ)
    (hη : ∀ μ t, HasDerivAt (fun s => η s μ) (w t μ) t)
    (hB : IntervalIntegrable (fun _ : ℝ => squaredSpeed g c) MeasureTheory.volume l r)
    (hC : IntervalIntegrable (fun t => actionCross g c (w t)) MeasureTheory.volume l r)
    (hQ : IntervalIntegrable (fun t => squaredSpeed g (w t)) MeasureTheory.volume l r)
    (hl : η l = 0) (hr : η r = 0) :
    HasDerivAt (flatAction g c w l r) 0 0 := by
  have hd := hasDerivAt_flatAction g c w l r hB hC hQ
  rwa [integral_actionCross_zero_of_fixedEndpoints g c η w l r hη hC hl hr] at hd


/-- Literal component orientation of Einstein's (20d). -/
def sourceCovariantResidual (g : Metric ι) (D : MetricDerivative ι)
    (a v : Vector ι) : Vector ι := fun σ =>
  (∑ α, g α σ * a α) + quadratic (lower D) v σ

/-- Einstein's metric symmetry identifies the literal (20d) residual with the
matrix-mulVec presentation used in the inverse-metric proof. -/
lemma sourceCovariantResidual_eq_covariantEL_of_symmetric
    (g : Metric ι) (hg : ∀ μ ν, g μ ν = g ν μ)
    (D : MetricDerivative ι) (a v : Vector ι) :
    sourceCovariantResidual g D a v = covariantEL g D a v := by
  funext σ
  simp only [sourceCovariantResidual, covariantEL, Pi.add_apply,
    Matrix.mulVec, dotProduct]
  congr 1
  apply Finset.sum_congr rfl
  intro α _
  rw [hg α σ]

/-- Inverse-metric equivalence for the literal (20d) and contravariant (22). -/
theorem sourceResidual_zero_iff_affineResidual_zero
    (g h : Metric ι) (hgh : g * h = 1) (hhg : h * g = 1)
    (hg : ∀ μ ν, g μ ν = g ν μ)
    (D : MetricDerivative ι) (a v : Vector ι) :
    sourceCovariantResidual g D a v = 0 ↔ affineResidual h D a v = 0 := by
  rw [sourceCovariantResidual_eq_covariantEL_of_symmetric g hg D a v]
  exact covariantEL_zero_iff_affineResidual_zero g h hgh hhg D a v

/-- Four-dimensional inverse-metric benchmark with Einstein's (-,-,-,+)
convention, using zero-based Fin indices and time = 3. -/
def weakInverse4 : Metric (Fin 4) := fun μ ν =>
  if μ = ν then (if μ = (3 : Fin 4) then 1 else -1) else 0

def weakMetric4 : Metric (Fin 4) := weakInverse4

/-- Only ∂_0 g_33 is allowed to be nonzero in this algebraic example. -/
def weakDerivative4 (q : ℝ) : MetricDerivative (Fin 4) := fun ρ μ ν =>
  if ρ = (0 : Fin 4) ∧ μ = (3 : Fin 4) ∧ ν = (3 : Fin 4) then q else 0

lemma weakInverse4_mul : weakMetric4 * weakInverse4 = 1 := by
  ext μ ν
  fin_cases μ <;> fin_cases ν <;>
    norm_num [weakMetric4, weakInverse4, Matrix.mul_apply, Fin.sum_univ_four]

/-- Concrete non-vacuous check of the quasistatic sign and factor one-half. -/
theorem newtonian_four_dimensional_example (q : ℝ) :
    einsteinConnection weakInverse4 (weakDerivative4 q) 3 3 0 = -(1 / 2 : ℝ) * q := by
  have hstatic : ∀ α, weakDerivative4 q 3 3 α = 0 := by
    intro α
    simp [weakDerivative4]
  have hoffdiag : ∀ α : Fin 4, α ≠ 0 → weakInverse4 0 α = 0 := by
    intro α hα
    simp [weakInverse4, hα, Ne.symm hα]
  have hsign : weakInverse4 0 0 = -1 := by
    norm_num [weakInverse4]
  rw [einsteinConnection_quasistatic_spatial weakInverse4 (weakDerivative4 q) 3 0
    hstatic hoffdiag hsign]
  simp [weakDerivative4]

#print axioms covariantEL_zero_iff_affineResidual_zero
#print axioms sourceResidual_zero_iff_affineResidual_zero
#print axioms weakInverse4_mul
#print axioms newtonian_four_dimensional_example
#print axioms affineResidual_zero_iff_einstein_motion
#print axioms newtonian_truncated_motion
#print axioms affineResidual_constant_metric
#print axioms speedDerivative_eq_two_covariantEL
#print axioms speedDerivative_zero_of_affineResidual
#print axioms hasDerivAt_squaredSpeed
#print axioms hasDerivAt_squaredSpeed_zero_of_affineResidual
#print axioms hasDerivAt_flatAction
#print axioms integral_actionCross_zero_of_fixedEndpoints
#print axioms hasDerivAt_flatAction_zero_of_fixedEndpoints

end
end EinsteinSteps.Geodesics
