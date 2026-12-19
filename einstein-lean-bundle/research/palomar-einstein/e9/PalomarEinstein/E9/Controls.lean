import PalomarEinstein.E9.Historical.CurvatureExamples
import PalomarEinstein.E9.Geometry

/-!
# Adversarial controls for equations (43) and (44)

Each countermodel below is finite arithmetic over `ℝ`.  These are logical
hypothesis guards, not physical spacetimes: their role is to show precisely
which coefficient identities are needed by the source-faithful contraction.
-/

namespace PalomarEinstein.E9

open PalomarEinstein.E9.Historical

open scoped BigOperators

/-- In the nonzero fixture the (E) piece alone vanishes at `(0,0)`. -/
theorem toy_einsteinR_00 : einsteinR toyGamma toyDGamma 0 0 = 0 := by
  norm_num [einsteinR, toyGamma, toyDGamma, secondChristoffel, toyH,
    delta, Fin.sum_univ_two]

/-- The determinant-dependent piece supplies the whole `(0,0)` contraction. -/
theorem toy_einsteinS_00 : einsteinS toyGamma toyL toyQ 0 0 = 1 := by
  norm_num [einsteinS, toyGamma, toyL, toyQ, Fin.sum_univ_two]

/-- Omitting the determinant term is not a general-coordinate identity. -/
theorem toy_contract_ne_einsteinR :
    contract43 toyGamma toyDGamma 0 0 ≠ einsteinR toyGamma toyDGamma 0 0 := by
  rw [toy_contract43_00, toy_einsteinR_00]
  norm_num

/-- Wrong-sign regression for the mixed component `B⁰_{101}`. -/
theorem toy_eq43_wrong_sign : eq43 toyGamma toyDGamma 0 1 0 1 ≠ 1 := by
  rw [toy_eq43_B0101]
  norm_num

/-- Factor-two regression for the fully covariant normal-point component. -/
theorem toy_normalRiemann_wrong_factor : normalRiemann toyH 0 1 0 1 ≠ -2 := by
  rw [toy_normalRiemann_0101]
  norm_num

/-- The general two-dimensional formula specializes to the retained fixture. -/
theorem toy_scalar_delta_two_dim_checked : scalar delta (normalRiemann toyH) = 2 := by
  rw [scalar_delta_two_dim (normalRiemann toyH)
    (normalRiemann_antisymm_first toyH) (normalRiemann_antisymm_last toyH),
    toy_normalRiemann_0101]
  norm_num

/-- A nonsymmetric raising array, deliberately not an inverse metric. -/
def nonsymmetricH : Fin 2 → Fin 2 → ℝ :=
  fun a l => if a = 0 ∧ l = 1 then 1 else 0

theorem nonsymmetricH_not_symmetric : nonsymmetricH 0 1 ≠ nonsymmetricH 1 0 := by
  norm_num [nonsymmetricH]

/-- Curvature symmetries alone do not make the Ricci contraction symmetric. -/
theorem toy_ricci_nonsymmetricH_01 : ricci nonsymmetricH (normalRiemann toyH) 0 1 = -1 := by
  norm_num [ricci, nonsymmetricH, normalRiemann, toyH, Fin.sum_univ_two]

theorem toy_ricci_nonsymmetricH_10 : ricci nonsymmetricH (normalRiemann toyH) 1 0 = 0 := by
  norm_num [ricci, nonsymmetricH, normalRiemann, toyH, Fin.sum_univ_two]

theorem ricci_symm_requires_inverse_symmetry_control :
    ricci nonsymmetricH (normalRiemann toyH) 0 1 ≠
      ricci nonsymmetricH (normalRiemann toyH) 1 0 := by
  rw [toy_ricci_nonsymmetricH_01, toy_ricci_nonsymmetricH_10]
  norm_num

/-- Zero coefficient data in dimension two. -/
def zeroDG2 : Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ := fun _ _ _ _ => 0

def zeroL2 : Fin 2 → ℝ := fun _ => 0

def zeroQ2 : Fin 2 → Fin 2 → ℝ := fun _ _ => 0

/-- A connection-array countermodel with zero diagonal traces but without
lower-index symmetry. -/
def nonsymGamma : Fin 2 → Fin 2 → Fin 2 → ℝ :=
  fun μ σ ρ =>
    if μ = 0 ∧ σ = 0 ∧ ρ = 0 then 1
    else if μ = 0 ∧ σ = 1 ∧ ρ = 0 then -1
    else if μ = 0 ∧ σ = 1 ∧ ρ = 1 then -1 else 0

theorem nonsymGamma_trace : ∀ a, (∑ ρ, nonsymGamma a ρ ρ) = zeroL2 a := by
  intro a
  fin_cases a <;> norm_num [nonsymGamma, zeroL2, Fin.sum_univ_two]

theorem nonsymGamma_not_lower_symmetric :
    nonsymGamma 0 1 0 ≠ nonsymGamma 1 0 0 := by
  norm_num [nonsymGamma]

theorem nonsymGamma_second :
    ∀ μ ν, (∑ ρ, zeroDG2 μ ρ ρ ν) = zeroQ2 ν μ := by
  intros
  simp [zeroDG2, zeroQ2]

theorem zeroQ2_comm : ∀ μ ν : Fin 2, zeroQ2 μ ν = zeroQ2 ν μ := by
  intros
  rfl

/-- With every other (44) hypothesis available, lower-index asymmetry makes
the proposed determinant split fail at `(0,0)`. -/
theorem nonsymGamma_eq44_fails :
    contract43 nonsymGamma zeroDG2 0 0 ≠
      einsteinR nonsymGamma zeroDG2 0 0 +
        einsteinS nonsymGamma zeroL2 zeroQ2 0 0 := by
  norm_num [contract43, eq43, einsteinR, einsteinS, nonsymGamma, zeroDG2,
    zeroL2, zeroQ2, Fin.sum_univ_two]

/-- Constant connection array in one dimension: lower symmetry is automatic,
but the required Christoffel/log-determinant trace is false. -/
def oneGamma : Fin 1 → Fin 1 → Fin 1 → ℝ := fun _ _ _ => 1

def zeroDG1 : Fin 1 → Fin 1 → Fin 1 → Fin 1 → ℝ := fun _ _ _ _ => 0

def zeroL1 : Fin 1 → ℝ := fun _ => 0

def zeroQ1 : Fin 1 → Fin 1 → ℝ := fun _ _ => 0

theorem oneGamma_lower_symmetric : ∀ μ σ ρ, oneGamma μ σ ρ = oneGamma σ μ ρ := by
  intros
  rfl

theorem oneGamma_second : ∀ μ ν, (∑ ρ, zeroDG1 μ ρ ρ ν) = zeroQ1 ν μ := by
  intros
  simp [zeroDG1, zeroQ1]

theorem zeroQ1_comm : ∀ μ ν : Fin 1, zeroQ1 μ ν = zeroQ1 ν μ := by
  intros
  rfl

theorem oneGamma_trace_fails : (∑ ρ, oneGamma 0 ρ ρ) ≠ zeroL1 0 := by
  norm_num [oneGamma, zeroL1]

theorem oneGamma_eq44_fails :
    contract43 oneGamma zeroDG1 0 0 ≠
      einsteinR oneGamma zeroDG1 0 0 + einsteinS oneGamma zeroL1 zeroQ1 0 0 := by
  norm_num [contract43, eq43, einsteinR, einsteinS, oneGamma, zeroDG1,
    zeroL1, zeroQ1]

/-- Asymmetric coefficient data for a purported second logarithmic derivative. -/
def badQ : Fin 2 → Fin 2 → ℝ :=
  fun μ ν => if μ = 1 ∧ ν = 0 then 1 else 0

/-- Derivative data chosen so its mixed trace is exactly `badQ ν μ`. -/
noncomputable def badDG : Fin 2 → Fin 2 → Fin 2 → Fin 2 → ℝ :=
  fun μ σ ρ τ => if σ = ρ then badQ τ μ / 2 else 0

theorem badDG_second : ∀ μ ν, (∑ ρ, badDG μ ρ ρ ν) = badQ ν μ := by
  intro μ ν
  fin_cases μ <;> fin_cases ν <;>
    norm_num [badDG, badQ, Fin.sum_univ_two]

theorem badQ_not_comm : badQ 0 1 ≠ badQ 1 0 := by
  norm_num [badQ]

/-- Even symmetric zero connections and correct trace/second-trace equations
do not prove (44) for asymmetric `Q`; actual smooth determinant data supply
this final symmetry analytically. -/
theorem badQ_eq44_fails :
    contract43 (fun _ _ _ => 0 : Fin 2 → Fin 2 → Fin 2 → ℝ) badDG 0 1 ≠
      einsteinR (fun _ _ _ => 0 : Fin 2 → Fin 2 → Fin 2 → ℝ) badDG 0 1 +
        einsteinS (fun _ _ _ => 0 : Fin 2 → Fin 2 → Fin 2 → ℝ)
          zeroL2 badQ 0 1 := by
  norm_num [contract43, eq43, einsteinR, einsteinS, badDG, badQ, zeroL2,
    Fin.sum_univ_two]

end PalomarEinstein.E9
