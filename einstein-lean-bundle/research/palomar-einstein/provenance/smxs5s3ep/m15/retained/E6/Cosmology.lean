import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Analysis.Calculus.Deriv.Basic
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

namespace EinsteinSteps.E6

noncomputable section

namespace Cosmology1917

/-- The three-dimensional Kronecker delta as a real number. -/
def δ (i j : Fin 3) : ℝ := if i = j then 1 else 0

/-- The first jet at the pole of `δ_ij + x_i x_j / (R² - |x|²)`, with
`K = 1/R²`: `∂_d Γ^a_(bc) = K δ_da δ_bc`. This formula is also verified
independently in the accompanying report. -/
def sphericalDGamma (K : ℝ) (d a b c : Fin 3) : ℝ :=
  if d = a then K * δ b c else 0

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

/-- Harmonic-gauge residual for a plane wave along coordinate `0` and with
imaginary time coordinate `3`. -/
def harmonicResidual (a : Fin 4 → Fin 4 → ℂ) (μ : Fin 4) : ℂ :=
  a μ 0 + Complex.I * a μ 3

/-- The two genuinely propagating transverse polarizations. Coordinates
`1,2` are perpendicular to propagation; the spatial trace is zero. -/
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

end Waves1918

end

end EinsteinSteps.E6

#print axioms EinsteinSteps.E6.Cosmology1917.standardRicciZero_spherical
#print axioms EinsteinSteps.E6.Cosmology1917.einsteinScalar_spherical
#print axioms EinsteinSteps.E6.Cosmology1917.fieldResiduals_zero_iff
#print axioms EinsteinSteps.E6.Cosmology1917.zero_lambda_incompatible_with_positive_dust
#print axioms EinsteinSteps.E6.Cosmology1917.mass_forms
#print axioms EinsteinSteps.E6.Waves1918.planeWave_vacuum
#print axioms EinsteinSteps.E6.Waves1918.ttAmplitude_harmonic
#print axioms EinsteinSteps.E6.Waves1918.ttAmplitude_spatial_trace
