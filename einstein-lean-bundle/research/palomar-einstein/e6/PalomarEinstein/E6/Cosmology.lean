import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# Einstein's 1917 static universe and 1918 plane waves

This file deliberately proves only local component calculations. It does not
claim a development of Riemannian geometry on manifolds. Greek-coordinate
indices are zero-based in Lean: wave propagation is along coordinate `0`, and
coordinate `3` is Einstein's imaginary `x₄ = it`.

For the 1917 calculation, `standardRicciZero` uses
`R_bd = ∂_a Γ^a_bd - ∂_d Γ^a_ba` at a point where `Γ = 0`.
Einstein's printed (13a) and (14) use the opposite sign in the present
`(-,-,-,+)` real-time metric convention, so `einsteinG = - standardRicciZero`.
All conventions are explicit in the definitions below.
-/

namespace PalomarEinstein.E6

noncomputable section

namespace Cosmology1917

/-- The three-dimensional Kronecker delta as a real number. -/
def δ (i j : Fin 3) : ℝ := if i = j then 1 else 0

/-- The explicit positive spherical spatial metric on a coordinate vector.
The chart is regular where its denominator is nonzero; the derivative theorems
below are used only at the pole. -/
def sphericalMetric (R : ℝ) (x : Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  δ i j + x i * x j / (R ^ 2 - ∑ k, x k ^ 2)

/-- The actual Fréchet derivative of a metric component in a coordinate
direction. `Pi.single d 1` is the coordinate basis vector. -/
def sphericalMetricDerivative (R : ℝ) (d a c : Fin 3) (x : Fin 3 → ℝ) : ℝ :=
  fderiv ℝ (fun y => sphericalMetric R y a c) x (Pi.single d 1)

/-- The actual spherical metric is symmetric; this is the hypothesis needed
when changing between equivalent Christoffel-bracket index displays. -/
theorem sphericalMetric_symm (R : ℝ) (x : Fin 3 → ℝ) (i j : Fin 3) :
    sphericalMetric R x i j = sphericalMetric R x j i := by
  by_cases h : i = j
  · subst j
    rfl
  · simp [sphericalMetric, δ, h, Ne.symm h, mul_comm]

/-- At the pole the explicit rational metric has the Euclidean value. -/
theorem sphericalMetric_zero (R : ℝ) (i j : Fin 3) :
    sphericalMetric R 0 i j = δ i j := by
  simp [sphericalMetric]

/-- Nonzero radius gives a genuine zero first Fréchet derivative at the pole,
not a finite-difference approximation. -/
theorem sphericalMetric_hasFDerivAt_zero {R : ℝ} (hR : R ≠ 0) (a c : Fin 3) :
    HasFDerivAt (𝕜 := ℝ) (fun x : Fin 3 → ℝ => sphericalMetric R x a c) 0 0 := by
  have hnum : HasFDerivAt (𝕜 := ℝ) (fun x : Fin 3 → ℝ => x a * x c) 0 0 := by
    convert (hasFDerivAt_apply (𝕜 := ℝ) a (0 : Fin 3 → ℝ)).mul
      (hasFDerivAt_apply (𝕜 := ℝ) c (0 : Fin 3 → ℝ)) using 1; simp
  have hden : DifferentiableAt ℝ (fun x : Fin 3 → ℝ => R ^ 2 - ∑ k, x k ^ 2) 0 := by
    fun_prop
  have hden0 : (fun x : Fin 3 → ℝ => R ^ 2 - ∑ k, x k ^ 2) 0 ≠ 0 := by
    simpa using pow_ne_zero 2 hR
  have hinv := (hasFDerivAt_inv hden0).comp (0 : Fin 3 → ℝ) hden.hasFDerivAt
  have hratio : HasFDerivAt (𝕜 := ℝ)
      (fun x : Fin 3 → ℝ => x a * x c / (R ^ 2 - ∑ k, x k ^ 2)) 0 0 := by
    convert hnum.mul hinv using 1 <;>
      simp [div_eq_mul_inv, Function.comp_def]; ext x; rfl
  have hconst : HasFDerivAt (𝕜 := ℝ) (fun _ : Fin 3 → ℝ => δ a c) 0 0 :=
    hasFDerivAt_const _ _
  convert hconst.add hratio using 1 <;> simp [sphericalMetric]; ext x; rfl

theorem sphericalMetricDerivative_zero {R : ℝ} (hR : R ≠ 0) (d a c : Fin 3) :
    sphericalMetricDerivative R d a c 0 = 0 := by
  have h : fderiv ℝ (fun x : Fin 3 → ℝ => sphericalMetric R x a c) 0 =
      (0 : (Fin 3 → ℝ) →L[ℝ] ℝ) :=
    (sphericalMetric_hasFDerivAt_zero hR a c).fderiv
  rw [sphericalMetricDerivative, h]
  rfl

/-- The second coordinate jet at the pole, independently checked against the
rational metric by the accompanying symbolic script. The remaining Lean gap
is extraction of this second jet from `sphericalMetric`; it is not hidden as a
connection hypothesis. -/
def sphericalSecondMetricJet (K : ℝ) (d a b c : Fin 3) : ℝ :=
  K * (δ d a * δ b c + δ d c * δ b a)

/-- Symmetry of the second coordinate jet in the two metric indices. This
permits the first Christoffel term to be printed with `γ_ac` or `γ_ca`. -/
theorem sphericalSecondMetricJet_metric_symm (K : ℝ) (d a b c : Fin 3) :
    sphericalSecondMetricJet K d a b c = sphericalSecondMetricJet K d c b a := by
  by_cases h : b = c
  · subst c
    simp only [sphericalSecondMetricJet, δ]
    ring
  · simp [sphericalSecondMetricJet, δ, h, add_comm]

/-- The first jet at the pole of `δ_ij + x_i x_j / (R² - |x|²)`, with
`K = 1/R²`: `∂_d Γ^a_(bc) = K δ_da δ_bc`. -/
def sphericalDGamma (K : ℝ) (d a b c : Fin 3) : ℝ :=
  if d = a then K * δ b c else 0

/-- Christoffel derivative at the pole, after elimination using the inverse
metric `δ` and vanishing first derivatives. `J d a b c` is
`∂_d ∂_b γ_ac`; the first displayed term uses metric symmetry in the same way
as the bracket `∂_b γ_ca`. Division by two is the actual normalization. -/
def dGammaOfSecondMetricJet (J : Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ)
    (d a b c : Fin 3) : ℝ :=
  (J d a b c + J d b c a - J d b a c) / 2

/-- The old connection input is now derived in Lean from the explicit second
metric jet, including both symmetrized terms and the factor one half. -/
theorem dGammaOfSecondMetricJet_spherical (K : ℝ) (d a b c : Fin 3) :
    dGammaOfSecondMetricJet (sphericalSecondMetricJet K) d a b c =
      sphericalDGamma K d a b c := by
  fin_cases d <;> fin_cases a <;> fin_cases b <;> fin_cases c <;>
    norm_num [dGammaOfSecondMetricJet, sphericalSecondMetricJet,
      sphericalDGamma, δ]

/-- Ricci components at a point where the connection itself vanishes.
`D d a b c` means `∂_d Γ^a_(bc)`. -/
def standardRicciZero (D : Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ)
    (b d : Fin 3) : ℝ :=
  (∑ a, D a a b d) - (∑ a, D d a b a)

/-- The local spherical connection jet has constant-curvature Ricci tensor
`2 K δ_bd` in the stated standard sign convention. -/
theorem standardRicciZero_spherical (K : ℝ) (b d : Fin 3) :
    standardRicciZero (sphericalDGamma K) b d = 2 * K * δ b d := by
  classical
  simp [standardRicciZero, sphericalDGamma, δ]
  by_cases h : b = d
  · simp [h]
    ring
  · simp [h]

theorem standardRicciZero_of_secondMetricJet (K : ℝ) (b d : Fin 3) :
    standardRicciZero (dGammaOfSecondMetricJet (sphericalSecondMetricJet K)) b d =
      2 * K * δ b d := by
  have h : dGammaOfSecondMetricJet (sphericalSecondMetricJet K) =
      sphericalDGamma K := by
    funext d a b c
    exact dGammaOfSecondMetricJet_spherical K d a b c
  rw [h]
  exact standardRicciZero_spherical K b d

/-- Einstein's `G` sign in this audit. -/
def einsteinG (K : ℝ) (b d : Fin 3) : ℝ :=
  -standardRicciZero (sphericalDGamma K) b d

theorem einsteinG_spherical (K : ℝ) (b d : Fin 3) :
    einsteinG K b d = -2 * K * δ b d := by
  rw [einsteinG, standardRicciZero_spherical]
  ring

/-- Contravariant spatial metric at the pole in real-time signature
`(-,-,-,+)`. -/
def spatialInverseMetric (i j : Fin 3) : ℝ := -δ i j

/-- Trace of `einsteinG` with `spatialInverseMetric`. -/
def einsteinScalar (K : ℝ) : ℝ :=
  ∑ i, ∑ j, spatialInverseMetric i j * einsteinG K i j

/-- The scalar curvature in Einstein's stated sign is `+6K`; the temporal
product direction contributes nothing. -/
theorem einsteinScalar_spherical (K : ℝ) : einsteinScalar K = 6 * K := by
  classical
  simp [einsteinScalar, spatialInverseMetric, einsteinG_spherical, δ,
]
  ring

/-- Spatial residual of printed (13a), moved entirely to its left side:
`G_ii - λ g_ii + κ(T_ii - g_ii T/2)`. At the pole
`g_ii=-1`, `G_ii=-2K`, and pressureless dust has `T_ii=0`, `T=ρ`. -/
def spatialFieldResidual (κ ρ lam K : ℝ) : ℝ := -2 * K + lam + κ * ρ / 2

/-- Time residual of printed (13a): `g_44=1`, `G_44=0`, `T_44=ρ`, and
`T=ρ`. -/
def timeFieldResidual (κ ρ lam : ℝ) : ℝ := -lam + κ * ρ / 2

/-- Both independent components of (13a) are equivalent to Einstein's two
relations in (14), here written `K = λ = κρ/2`, with `K=1/R²` kept separate. -/
theorem fieldResiduals_zero_iff (κ ρ lam K : ℝ) :
    spatialFieldResidual κ ρ lam K = 0 ∧ timeFieldResidual κ ρ lam = 0 ↔
      K = lam ∧ lam = κ * ρ / 2 := by
  constructor
  · rintro ⟨hs, ht⟩
    unfold spatialFieldResidual at hs
    unfold timeFieldResidual at ht
    constructor <;> linarith
  · rintro ⟨hK, hρ⟩
    constructor
    · unfold spatialFieldResidual
      rw [hK, hρ]
      ring
    · unfold timeFieldResidual
      rw [hρ]
      ring

/-- Positive dust density and positive `κ` rule out the unmodified (`λ=0`)
field equation from the time component alone. -/
theorem zero_lambda_incompatible_with_positive_dust {κ ρ : ℝ}
    (hκ : 0 < κ) (hρ : 0 < ρ)
    (ht : timeFieldResidual κ ρ 0 = 0) : False := by
  have hp : 0 < κ * ρ / 2 := div_pos (mul_pos hκ hρ) (by norm_num)
  unfold timeFieldResidual at ht
  linarith

/-- Einstein's total mass, `M = ρ (2π²R³)`. -/
def totalMass (ρ R : ℝ) : ℝ := ρ * (2 * Real.pi ^ 2) * R ^ 3

/-- The mass formula and its two equivalent forms. Positivity supplies the
physical branches used in (14) and (15). -/
theorem mass_forms {κ ρ lam K R : ℝ}
    (hκ : 0 < κ) (_hρ : 0 < ρ) (hR : 0 < R)
    (hK : K = 1 / R ^ 2) (hKlam : K = lam) (hlam : lam = κ * ρ / 2) :
    totalMass ρ R = 4 * Real.pi ^ 2 * R / κ ∧
      totalMass ρ R = Real.pi ^ 2 * Real.sqrt (32 / (κ ^ 3 * ρ)) ∧
      totalMass ρ R = 4 * Real.pi ^ 2 / (κ * Real.sqrt lam) := by
  have hκ0 : κ ≠ 0 := ne_of_gt hκ
  have hR0 : R ≠ 0 := ne_of_gt hR
  have hprod : κ * ρ * R ^ 2 = 2 := by
    have h := hlam.symm.trans hKlam.symm
    rw [hK] at h
    field_simp [hR0] at h
    nlinarith
  have hρval : ρ = 2 / (κ * R ^ 2) := by
    field_simp [hκ0, hR0]
    nlinarith
  have hsqrt : Real.sqrt lam = 1 / R := by
    have heq : (1 / R) ^ 2 = lam := by
      rw [← hKlam, hK]
      ring
    rw [← heq]
    exact Real.sqrt_sq (by positivity)
  have hmass : totalMass ρ R = 4 * Real.pi ^ 2 * R / κ := by
    unfold totalMass
    rw [hρval]
    field_simp [hκ0, hR0]
    ring
  have hsqrtρ : Real.sqrt (32 / (κ ^ 3 * ρ)) = 4 * R / κ := by
    have heq : (4 * R / κ) ^ 2 = 32 / (κ ^ 3 * ρ) := by
      rw [hρval]
      field_simp [hκ0, hR0]
      ring
    rw [← heq]
    exact Real.sqrt_sq (by positivity)
  have hthird : totalMass ρ R = Real.pi ^ 2 * Real.sqrt (32 / (κ ^ 3 * ρ)) := by
    rw [hsqrtρ]
    calc
      totalMass ρ R = 4 * Real.pi ^ 2 * R / κ := hmass
      _ = Real.pi ^ 2 * (4 * R / κ) := by ring
  refine ⟨hmass, hthird, ?_⟩
  rw [hmass, hsqrt]
  field_simp [hκ0, hR0]

/-- Negative factor control: the derived Ricci diagonal is `2`, not `1`.
This guards the two contractions and the Christoffel factor `1/2`. -/
theorem ricci_factor_two_control :
    standardRicciZero (dGammaOfSecondMetricJet (sphericalSecondMetricJet 1)) 0 0 = 2 := by
  rw [standardRicciZero_of_secondMetricJet]
  norm_num [δ]

/-- Source-sign control: with the retained convention `G=-R`, this diagonal
entry is negative. Reversing the sign would give the opposite value. -/
theorem einstein_source_sign_control : einsteinG 1 0 0 = -2 := by
  rw [einsteinG_spherical]
  norm_num [δ]

/-- Concrete nonzero residual for positive `κ=ρ=1` and `λ=0`. -/
theorem positive_dust_zero_lambda_residual_control :
    timeFieldResidual 1 1 0 = 1 / 2 := by
  norm_num [timeFieldResidual]

end Cosmology1917

namespace Waves1918

/-- First spatial partial derivative. -/
def partialX (u : ℝ → ℝ → ℝ) (x t : ℝ) : ℝ :=
  deriv (fun y => u y t) x

/-- First real-time partial derivative. -/
def partialT (u : ℝ → ℝ → ℝ) (x t : ℝ) : ℝ :=
  deriv (fun s => u x s) t

/-- Second spatial partial derivative. -/
def Dxx (u : ℝ → ℝ → ℝ) (x t : ℝ) : ℝ := partialX (partialX u) x t

/-- Second real-time partial derivative. -/
def Dtt (u : ℝ → ℝ → ℝ) (x t : ℝ) : ℝ := partialT (partialT u) x t

/-- A scalar component of Einstein's ansatz (14). Since `x₄=it`,
`x₁+i x₄ = x₁-t`. -/
def planeWave (a : ℝ) (f : ℝ → ℝ) (x t : ℝ) : ℝ := a * f (x - t)

lemma planeWave_hasDerivAt_x (a : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    HasDerivAt (fun y => planeWave a f y t) (a * f₁ (x - t)) x := by
  simpa [planeWave] using
    ((hf (x - t)).comp_sub_const x t).const_mul a

lemma planeWave_hasDerivAt_t (a : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    HasDerivAt (fun s => planeWave a f x s) (-a * f₁ (x - t)) t := by
  simpa [planeWave] using
    ((hf (x - t)).comp_const_sub x t).const_mul a

lemma planeWave_partialX (a : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    partialX (planeWave a f) x t = a * f₁ (x - t) :=
  (planeWave_hasDerivAt_x a f f₁ hf x t).deriv

lemma planeWave_partialT (a : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    partialT (planeWave a f) x t = -a * f₁ (x - t) :=
  (planeWave_hasDerivAt_t a f f₁ hf x t).deriv

/-- For an arbitrary twice-differentiable profile, the plane wave has equal
second spatial and temporal derivatives. -/
theorem planeWave_dxx_dtt (a : ℝ) (f f₁ f₂ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z)
    (hf₁ : ∀ z, HasDerivAt f₁ (f₂ z) z) (x t : ℝ) :
    Dxx (planeWave a f) x t = Dtt (planeWave a f) x t := by
  have hx : partialX (planeWave a f) = planeWave a f₁ := by
    funext y s
    exact planeWave_partialX a f f₁ hf y s
  have ht : partialT (planeWave a f) = planeWave (-a) f₁ := by
    funext y s
    exact planeWave_partialT a f f₁ hf y s
  have hxx : Dxx (planeWave a f) x t = a * f₂ (x - t) := by
    rw [Dxx, hx]
    exact planeWave_partialX a f₁ f₂ hf₁ x t
  have htt : Dtt (planeWave a f) x t = a * f₂ (x - t) := by
    rw [Dtt, ht]
    have h := planeWave_partialT (-a) f₁ f₂ hf₁ x t
    simpa only [neg_neg] using h
  rw [hxx, htt]

/-- Vacuum residual in real time, `u_xx-u_tt`. -/
def vacuumResidual (u : ℝ → ℝ → ℝ) (x t : ℝ) : ℝ :=
  Dxx u x t - Dtt u x t

theorem planeWave_vacuum (a : ℝ) (f f₁ f₂ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z)
    (hf₁ : ∀ z, HasDerivAt f₁ (f₂ z) z) (x t : ℝ) :
    vacuumResidual (planeWave a f) x t = 0 := by
  rw [vacuumResidual, planeWave_dxx_dtt a f f₁ f₂ hf hf₁ x t, sub_self]

/-- A scalar profile with parametrized propagation speed `c`; the source case
is `c=1`. This extra parameter makes wrong-speed negative tests possible. -/
def planeWaveSpeed (a c : ℝ) (f : ℝ → ℝ) (x t : ℝ) : ℝ := a * f (x - c * t)

lemma planeWaveSpeed_hasDerivAt_x (a c : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    HasDerivAt (fun y => planeWaveSpeed a c f y t) (a * f₁ (x - c * t)) x := by
  have hline : HasDerivAt (fun y : ℝ => y - c * t) 1 x := by
    simpa using (hasDerivAt_id x).sub_const (c * t)
  simpa [planeWaveSpeed] using ((hf (x - c * t)).comp x hline).const_mul a

lemma planeWaveSpeed_hasDerivAt_t (a c : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    HasDerivAt (fun s => planeWaveSpeed a c f x s)
      (-c * a * f₁ (x - c * t)) t := by
  have hline : HasDerivAt (fun s : ℝ => x - c * s) (-c) t := by
    convert (hasDerivAt_const t x).sub ((hasDerivAt_id t).const_mul c) using 1 <;>
      simp
    ext s
    rfl
  convert ((hf (x - c * t)).comp t hline).const_mul a using 1 <;>
    simp [planeWaveSpeed]; ring

lemma planeWaveSpeed_partialX (a c : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    partialX (planeWaveSpeed a c f) x t = a * f₁ (x - c * t) :=
  (planeWaveSpeed_hasDerivAt_x a c f f₁ hf x t).deriv

lemma planeWaveSpeed_partialT (a c : ℝ) (f f₁ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z) (x t : ℝ) :
    partialT (planeWaveSpeed a c f) x t = -c * a * f₁ (x - c * t) :=
  (planeWaveSpeed_hasDerivAt_t a c f f₁ hf x t).deriv

/-- Exact residual for arbitrary speed and an arbitrary twice-differentiable
profile. No approximation or pointwise `decide` procedure is used. -/
theorem planeWaveSpeed_vacuum_residual (a c : ℝ) (f f₁ f₂ : ℝ → ℝ)
    (hf : ∀ z, HasDerivAt f (f₁ z) z)
    (hf₁ : ∀ z, HasDerivAt f₁ (f₂ z) z) (x t : ℝ) :
    vacuumResidual (planeWaveSpeed a c f) x t =
      (1 - c ^ 2) * a * f₂ (x - c * t) := by
  have hx : partialX (planeWaveSpeed a c f) = planeWaveSpeed a c f₁ := by
    funext y s
    exact planeWaveSpeed_partialX a c f f₁ hf y s
  have ht : partialT (planeWaveSpeed a c f) = planeWaveSpeed (-c * a) c f₁ := by
    funext y s
    exact planeWaveSpeed_partialT a c f f₁ hf y s
  have hxx : Dxx (planeWaveSpeed a c f) x t = a * f₂ (x - c * t) := by
    rw [Dxx, hx]
    exact planeWaveSpeed_partialX a c f₁ f₂ hf₁ x t
  have htt : Dtt (planeWaveSpeed a c f) x t = c ^ 2 * a * f₂ (x - c * t) := by
    rw [Dtt, ht]
    have h := planeWaveSpeed_partialT (-c * a) c f₁ f₂ hf₁ x t
    convert h using 1; ring
  rw [vacuumResidual, hxx, htt]
  ring

lemma sq_hasDerivAt (z : ℝ) : HasDerivAt (fun y : ℝ => y ^ 2) (2 * z) z := by
  convert hasDerivAt_pow 2 z using 1; norm_num

lemma twoMul_hasDerivAt (z : ℝ) : HasDerivAt (fun y : ℝ => 2 * y) 2 z := by
  convert (hasDerivAt_id z).const_mul 2 using 1 <;> norm_num

/-- Focused wrong-speed control: for `c=2` and profile `z²`, the real-time
vacuum residual is `-6`, not zero. -/
theorem speed_two_residual_control (x t : ℝ) :
    vacuumResidual (planeWaveSpeed 1 2 (fun z => z ^ 2)) x t = -6 := by
  rw [planeWaveSpeed_vacuum_residual 1 2 (fun z => z ^ 2) (fun z => 2 * z)
    (fun _ => 2) sq_hasDerivAt twoMul_hasDerivAt x t]
  norm_num

/-- The preceding control is genuinely nonzero. -/
theorem speed_two_residual_nonzero (x t : ℝ) :
    vacuumResidual (planeWaveSpeed 1 2 (fun z => z ^ 2)) x t ≠ 0 := by
  rw [speed_two_residual_control]
  norm_num

/-- Harmonic-gauge residual for a plane wave along coordinate `0` and with
imaginary time coordinate `3`. -/
def harmonicResidual (a : Fin 4 → Fin 4 → ℂ) (μ : Fin 4) : ℂ :=
  a μ 0 + Complex.I * a μ 3

/-- A normalized two-parameter ansatz for the two transverse types identified
in the source. Coordinates `1,2` are perpendicular to propagation and the
spatial trace is zero. This is not the printed coefficient table for the
energy-free coordinate waves of (17)--(20). -/
def ttAmplitude (A B : ℝ) : Fin 4 → Fin 4 → ℂ :=
  ![![0, 0, 0, 0],
    ![0, A, B, 0],
    ![0, B, -A, 0],
    ![0, 0, 0, 0]]

/-- Einstein's gauge conditions (15) hold for both transverse polarizations. -/
theorem ttAmplitude_harmonic (A B : ℝ) (μ : Fin 4) :
    harmonicResidual (ttAmplitude A B) μ = 0 := by
  fin_cases μ <;> simp [harmonicResidual, ttAmplitude]

/-- The two transverse types are traceless in their spatial `2×2` block. -/
theorem ttAmplitude_spatial_trace (A B : ℝ) :
    ttAmplitude A B 1 1 + ttAmplitude A B 2 2 = 0 := by
  simp [ttAmplitude]

/-- The residual with the opposite sign convention, used only as a negative
control. -/
def wrongHarmonicResidual (a : Fin 4 → Fin 4 → ℂ) (μ : Fin 4) : ℂ :=
  a μ 0 - Complex.I * a μ 3

/-- A pure longitudinal nonzero entry; it does not satisfy harmonic gauge. -/
def longitudinalAmplitude : Fin 4 → Fin 4 → ℂ :=
  fun μ ν => if μ = 0 ∧ ν = 0 then 1 else 0

theorem longitudinal_harmonic_control : harmonicResidual longitudinalAmplitude 0 = 1 := by
  simp [harmonicResidual, longitudinalAmplitude]

/-- A complex amplitude satisfying the actual `+I` residual. -/
def gaugeSignWitness : Fin 4 → Fin 4 → ℂ :=
  fun μ ν => if μ = 0 ∧ ν = 0 then 1 else if μ = 0 ∧ ν = 3 then Complex.I else 0

theorem gaugeSignWitness_harmonic : harmonicResidual gaugeSignWitness 0 = 0 := by
  simp [harmonicResidual, gaugeSignWitness]

/-- Replacing `+I` by `-I` gives `2` on the same witness. -/
theorem wrong_gauge_sign_control : wrongHarmonicResidual gaugeSignWitness 0 = 2 := by
  simp [wrongHarmonicResidual, gaugeSignWitness]
  norm_num

/-- Harmonic transverse diagonal entries need not sum to zero unless the
second polarization/sign relation is imposed. -/
def untracedAmplitude (A : ℝ) : Fin 4 → Fin 4 → ℂ :=
  ![![0, 0, 0, 0],
    ![0, A, 0, 0],
    ![0, 0, A, 0],
    ![0, 0, 0, 0]]

theorem untracedAmplitude_harmonic (A : ℝ) (μ : Fin 4) :
    harmonicResidual (untracedAmplitude A) μ = 0 := by
  fin_cases μ <;> simp [harmonicResidual, untracedAmplitude]

theorem untracedAmplitude_spatial_trace_control (A : ℝ) :
    untracedAmplitude A 1 1 + untracedAmplitude A 2 2 = 2 * (A : ℂ) := by
  simp [untracedAmplitude]
  ring

end Waves1918

end

end PalomarEinstein.E6

#print axioms PalomarEinstein.E6.Cosmology1917.sphericalMetric_symm
#print axioms PalomarEinstein.E6.Cosmology1917.sphericalMetricDerivative_zero
#print axioms PalomarEinstein.E6.Cosmology1917.sphericalSecondMetricJet_metric_symm
#print axioms PalomarEinstein.E6.Cosmology1917.dGammaOfSecondMetricJet_spherical
#print axioms PalomarEinstein.E6.Cosmology1917.standardRicciZero_of_secondMetricJet
#print axioms PalomarEinstein.E6.Cosmology1917.standardRicciZero_spherical
#print axioms PalomarEinstein.E6.Cosmology1917.einsteinScalar_spherical
#print axioms PalomarEinstein.E6.Cosmology1917.fieldResiduals_zero_iff
#print axioms PalomarEinstein.E6.Cosmology1917.zero_lambda_incompatible_with_positive_dust
#print axioms PalomarEinstein.E6.Cosmology1917.mass_forms
#print axioms PalomarEinstein.E6.Waves1918.planeWave_vacuum
#print axioms PalomarEinstein.E6.Waves1918.ttAmplitude_harmonic
#print axioms PalomarEinstein.E6.Waves1918.ttAmplitude_spatial_trace

#print axioms PalomarEinstein.E6.Cosmology1917.ricci_factor_two_control
#print axioms PalomarEinstein.E6.Cosmology1917.einstein_source_sign_control
#print axioms PalomarEinstein.E6.Cosmology1917.positive_dust_zero_lambda_residual_control
#print axioms PalomarEinstein.E6.Waves1918.planeWaveSpeed_vacuum_residual
#print axioms PalomarEinstein.E6.Waves1918.speed_two_residual_control
#print axioms PalomarEinstein.E6.Waves1918.speed_two_residual_nonzero
#print axioms PalomarEinstein.E6.Waves1918.longitudinal_harmonic_control
#print axioms PalomarEinstein.E6.Waves1918.gaugeSignWitness_harmonic
#print axioms PalomarEinstein.E6.Waves1918.wrong_gauge_sign_control
#print axioms PalomarEinstein.E6.Waves1918.untracedAmplitude_harmonic
#print axioms PalomarEinstein.E6.Waves1918.untracedAmplitude_spatial_trace_control
