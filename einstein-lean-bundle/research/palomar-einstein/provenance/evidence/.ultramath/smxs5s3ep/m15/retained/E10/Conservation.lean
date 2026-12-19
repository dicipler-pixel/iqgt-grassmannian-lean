import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Contracted second Bianchi identity and conservation

Component conventions: `D e a b c d = (∇_e R)_{a b c d}`, with all four
Riemann indices covariant. `u` is the inverse (upper-index) metric and `g`
the covariant metric. No signature-dependent formula occurs.
-/

namespace EinsteinSteps.Conservation

open scoped BigOperators

section SumHelpers

variable {ι : Type*} [Fintype ι]

lemma sum4_swap_ab (F : ι → ι → ι → ι → ℝ) :
    (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
      ∑ b, ∑ a, ∑ c, ∑ d, F a b c d := by
  exact Finset.sum_comm (s := Finset.univ) (t := Finset.univ)
    (f := fun a b => ∑ c, ∑ d, F a b c d)

lemma sum4_swap_cd (F : ι → ι → ι → ι → ℝ) :
    (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
      ∑ a, ∑ b, ∑ d, ∑ c, F a b c d := by
  apply Finset.sum_congr rfl
  intro a ha
  apply Finset.sum_congr rfl
  intro b hb
  exact Finset.sum_comm (s := Finset.univ) (t := Finset.univ)
    (f := fun c d => F a b c d)

lemma sum4_to_bdac (F : ι → ι → ι → ι → ℝ) :
    (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
      ∑ b, ∑ d, ∑ a, ∑ c, F a b c d := by
  rw [sum4_swap_ab F]
  apply Finset.sum_congr rfl
  intro b hb
  exact Finset.sum_comm_cycle

lemma sum4_to_cbad (F : ι → ι → ι → ι → ℝ) :
    (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
      ∑ c, ∑ b, ∑ a, ∑ d, F a b c d := by
  calc
    (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
        ∑ a, ∑ c, ∑ b, ∑ d, F a b c d := by
      apply Finset.sum_congr rfl
      intro a ha
      exact Finset.sum_comm
    _ = ∑ c, ∑ a, ∑ b, ∑ d, F a b c d := by
      let H : ι → ι → ι → ι → ℝ := fun a c b d => F a b c d
      exact sum4_swap_ab H
    _ = ∑ c, ∑ b, ∑ a, ∑ d, F a b c d := by
      apply Finset.sum_congr rfl
      intro c hc
      exact Finset.sum_comm

end SumHelpers

section LocalBianchi

variable {ι : Type*} [Fintype ι]

/-- `C a b c = Γ^a_{b c}` and `dC c a d b = ∂_c Γ^a_{d b}`.
The curvature convention is
`R^a_{b c d} = ∂_c Γ^a_{d b} - ∂_d Γ^a_{c b} + Γ^a_{c l}Γ^l_{d b}
- Γ^a_{d l}Γ^l_{c b}`. -/
def curvatureJet (C : ι → ι → ι → ℝ) (dC : ι → ι → ι → ι → ℝ)
    (a b c d : ι) : ℝ :=
  dC c a d b - dC d a c b +
    (∑ l, C a c l * C l d b) - (∑ l, C a d l * C l c b)

@[simp] lemma curvatureJet_of_connection_zero
    (C : ι → ι → ι → ℝ) (dC : ι → ι → ι → ι → ℝ)
    (hC : ∀ a b c, C a b c = 0) (a b c d : ι) :
    curvatureJet C dC a b c d = dC c a d b - dC d a c b := by
  simp [curvatureJet, hC]

/-- At a point with `Γ = 0`, the covariant derivative of curvature is the
ordinary derivative. `ddC c e a d b` denotes `∂_e ∂_c Γ^a_{d b}`. -/
def curvatureDerivativeJet (ddC : ι → ι → ι → ι → ι → ℝ)
    (e a b c d : ι) : ℝ :=
  ddC c e a d b - ddC d e a c b

omit [Fintype ι] in
/-- Mixed-index second Bianchi identity at a point where the connection
vanishes. Only equality of second mixed partial derivatives is used. -/
theorem second_bianchi_at_connection_zero
    (ddC : ι → ι → ι → ι → ι → ℝ)
    (hddC : ∀ p q a l b, ddC p q a l b = ddC q p a l b)
    (e a b c d : ι) :
    curvatureDerivativeJet ddC e a b c d +
      curvatureDerivativeJet ddC c a b d e +
        curvatureDerivativeJet ddC d a b e c = 0 := by
  unfold curvatureDerivativeJet
  rw [hddC c e a d b, hddC d c a e b, hddC d e a c b]
  ring

theorem curvatureJet_antisymm_last
    (C : ι → ι → ι → ℝ) (dC : ι → ι → ι → ι → ℝ) (a b c d : ι) :
    curvatureJet C dC a b d c = -curvatureJet C dC a b c d := by
  unfold curvatureJet
  ring

end LocalBianchi

section ContractedBianchi

variable {ι : Type*} [Fintype ι]

def bianchiScalar (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (k : ι) : ℝ :=
  ∑ a, ∑ b, ∑ c, ∑ d, u a c * u b d * D k a b c d

def bianchiDivTwo (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (k : ι) : ℝ :=
  ∑ a, ∑ b, ∑ c, ∑ d, u a c * u b d * D c a b d k

def bianchiDivThree (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (k : ι) : ℝ :=
  ∑ a, ∑ b, ∑ c, ∑ d, u a c * u b d * D d a b k c

def bianchiRicciDiv (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (k : ι) : ℝ :=
  ∑ a, ∑ b, ∑ c, ∑ d, u b c * u a d * D c a b d k

lemma bianchiDivTwo_eq_neg
    (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (hfirst : ∀ e a b c d, D e a b c d = -D e b a c d) (k : ι) :
    bianchiDivTwo u D k = -bianchiRicciDiv u D k := by
  unfold bianchiDivTwo bianchiRicciDiv
  have hrewrite :
      (∑ a, ∑ b, ∑ c, ∑ d, u a c * u b d * D c a b d k) =
        ∑ a, ∑ b, ∑ c, ∑ d, -(u a c * u b d * D c b a d k) := by
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro b hb
    apply Finset.sum_congr rfl
    intro c hc
    apply Finset.sum_congr rfl
    intro d hd
    rw [hfirst]
    ring
  rw [hrewrite]
  simp only [Finset.sum_neg_distrib]
  congr 1
  let F : ι → ι → ι → ι → ℝ := fun a b c d => u a c * u b d * D c b a d k
  change (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
    ∑ a, ∑ b, ∑ c, ∑ d, u b c * u a d * D c a b d k
  rw [sum4_swap_ab F]

lemma bianchiDivThree_eq_neg
    (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (hlast : ∀ e a b c d, D e a b c d = -D e a b d c) (k : ι) :
    bianchiDivThree u D k = -bianchiRicciDiv u D k := by
  unfold bianchiDivThree bianchiRicciDiv
  have hrewrite :
      (∑ a, ∑ b, ∑ c, ∑ d, u a c * u b d * D d a b k c) =
        ∑ a, ∑ b, ∑ c, ∑ d, -(u a c * u b d * D d a b c k) := by
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro b hb
    apply Finset.sum_congr rfl
    intro c hc
    apply Finset.sum_congr rfl
    intro d hd
    rw [hlast]
    ring
  rw [hrewrite]
  simp only [Finset.sum_neg_distrib]
  congr 1
  let F : ι → ι → ι → ι → ℝ := fun a b c d => u a c * u b d * D d a b c k
  change (∑ a, ∑ b, ∑ c, ∑ d, F a b c d) =
    ∑ a, ∑ b, ∑ c, ∑ d, u b c * u a d * D c a b d k
  rw [sum4_swap_cd F]
  apply Finset.sum_congr rfl
  intro a ha
  apply Finset.sum_congr rfl
  intro b hb
  apply Finset.sum_congr rfl
  intro c hc
  apply Finset.sum_congr rfl
  intro d hd
  dsimp [F]
  ring

/-- Twice-contracted second Bianchi identity, in component form. -/
theorem twice_contracted_second_bianchi
    (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (hfirst : ∀ e a b c d, D e a b c d = -D e b a c d)
    (hlast : ∀ e a b c d, D e a b c d = -D e a b d c)
    (hbianchi : ∀ k a b c d,
      D k a b c d + D c a b d k + D d a b k c = 0)
    (k : ι) :
    2 * bianchiRicciDiv u D k = bianchiScalar u D k := by
  have hzero : bianchiScalar u D k + bianchiDivTwo u D k +
      bianchiDivThree u D k = 0 := by
    unfold bianchiScalar bianchiDivTwo bianchiDivThree
    simp only [← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro a ha
    apply Finset.sum_eq_zero
    intro b hb
    apply Finset.sum_eq_zero
    intro c hc
    apply Finset.sum_eq_zero
    intro d hd
    calc
      (u a c * u b d * D k a b c d + u a c * u b d * D c a b d k) +
          u a c * u b d * D d a b k c =
          u a c * u b d * (D k a b c d + D c a b d k + D d a b k c) := by ring
      _ = 0 := by rw [hbianchi]; ring
  rw [bianchiDivTwo_eq_neg u D hfirst, bianchiDivThree_eq_neg u D hlast] at hzero
  linarith

/-- Covariant derivative of the Ricci tensor as a Riemann contraction. -/
def ricciDerivative (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (e b d : ι) : ℝ :=
  ∑ a, ∑ c, u a c * D e a b c d

/-- Covariant derivative of scalar curvature, using metric compatibility. -/
def scalarDerivative (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (k : ι) : ℝ :=
  ∑ b, ∑ d, u b d * ricciDerivative u D k b d

/-- `∇^a Ric_{a k}` with the inverse metric in symmetric form. -/
def ricciDivergence (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (k : ι) : ℝ :=
  ∑ c, ∑ b, u b c * ricciDerivative u D c b k

lemma scalarDerivative_eq_bianchiScalar
    (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (k : ι) :
    scalarDerivative u D k = bianchiScalar u D k := by
  let F : ι → ι → ι → ι → ℝ := fun a b c d => u a c * u b d * D k a b c d
  calc
    scalarDerivative u D k = ∑ b, ∑ d, ∑ a, ∑ c, F a b c d := by
      unfold scalarDerivative ricciDerivative
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro b hb
      apply Finset.sum_congr rfl
      intro d hd
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro c hc
      dsimp [F]
      ring
    _ = bianchiScalar u D k := by
      unfold bianchiScalar
      exact (sum4_to_bdac F).symm

lemma ricciDivergence_eq_bianchiRicciDiv
    (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (k : ι) :
    ricciDivergence u D k = bianchiRicciDiv u D k := by
  let F : ι → ι → ι → ι → ℝ := fun a b c d => u b c * u a d * D c a b d k
  calc
    ricciDivergence u D k = ∑ c, ∑ b, ∑ a, ∑ d, F a b c d := by
      unfold ricciDivergence ricciDerivative
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro c hc
      apply Finset.sum_congr rfl
      intro b hb
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro d hd
      dsimp [F]
      ring
    _ = bianchiRicciDiv u D k := by
      unfold bianchiRicciDiv
      exact (sum4_to_cbad F).symm

/-- The familiar contracted Ricci form `∇^a Ric_{a k} = (1/2) ∂_k R`. -/
theorem ricci_divergence_eq_half_scalarDerivative
    (u : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (hfirst : ∀ e a b c d, D e a b c d = -D e b a c d)
    (hlast : ∀ e a b c d, D e a b c d = -D e a b d c)
    (hbianchi : ∀ k a b c d,
      D k a b c d + D c a b d k + D d a b k c = 0)
    (k : ι) :
    ricciDivergence u D k = (2 : ℝ)⁻¹ * scalarDerivative u D k := by
  have h := twice_contracted_second_bianchi u D hfirst hlast hbianchi k
  rw [← scalarDerivative_eq_bianchiScalar, ← ricciDivergence_eq_bianchiRicciDiv] at h
  linarith

end ContractedBianchi

section EinsteinConservation

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Covariant derivative of `Ric_{jk} - (1/2) g_{jk} R + Λ g_{jk}` under
metric compatibility and constant `Λ`. -/
noncomputable def einsteinLambdaDerivative (u g : ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (e j k : ι) : ℝ :=
  ricciDerivative u D e j k - (2 : ℝ)⁻¹ * g j k * scalarDerivative u D e

/-- Covariant divergence `∇^j (Ric_{jk} - (1/2)g_{jk}R + Λg_{jk})`. -/
noncomputable def einsteinLambdaDivergence (u g : ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (k : ι) : ℝ :=
  ∑ e, ∑ j, u e j * einsteinLambdaDerivative u g D e j k

lemma einsteinLambdaDivergence_expand
    (u g : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (hu : ∀ e j, u e j = u j e)
    (hinv : ∀ e k, (∑ j, u e j * g j k) = if e = k then 1 else 0)
    (k : ι) :
    einsteinLambdaDivergence u g D k =
      ricciDivergence u D k - (2 : ℝ)⁻¹ * scalarDerivative u D k := by
  unfold einsteinLambdaDivergence einsteinLambdaDerivative
  simp_rw [mul_sub, Finset.sum_sub_distrib]
  congr 1
  · unfold ricciDivergence
    apply Finset.sum_congr rfl
    intro c hc
    apply Finset.sum_congr rfl
    intro b hb
    rw [hu]
  · have hterm : ∀ e,
        (∑ j, u e j * ((2 : ℝ)⁻¹ * g j k * scalarDerivative u D e)) =
          if e = k then (2 : ℝ)⁻¹ * scalarDerivative u D k else 0 := by
      intro e
      calc
        (∑ j, u e j * ((2 : ℝ)⁻¹ * g j k * scalarDerivative u D e)) =
            (2 : ℝ)⁻¹ * scalarDerivative u D e * (∑ j, u e j * g j k) := by
              rw [Finset.mul_sum]
              apply Finset.sum_congr rfl
              intro j hj
              ring
        _ = (2 : ℝ)⁻¹ * scalarDerivative u D e * (if e = k then 1 else 0) := by
              rw [hinv]
        _ = if e = k then (2 : ℝ)⁻¹ * scalarDerivative u D k else 0 := by
              split_ifs with h
              · subst e
                simp
              · simp
    simp_rw [hterm]
    simp

/-- Conservation of the Einstein tensor with a constant cosmological term.
`hinv` says that `u` and `g` are inverse matrices, not reciprocal entries. -/
theorem einsteinLambda_divergence_zero
    (u g : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (hu : ∀ e j, u e j = u j e)
    (hinv : ∀ e k, (∑ j, u e j * g j k) = if e = k then 1 else 0)
    (hfirst : ∀ e a b c d, D e a b c d = -D e b a c d)
    (hlast : ∀ e a b c d, D e a b c d = -D e a b d c)
    (hbianchi : ∀ k a b c d,
      D k a b c d + D c a b d k + D d a b k c = 0)
    (k : ι) :
    einsteinLambdaDivergence u g D k = 0 := by
  rw [einsteinLambdaDivergence_expand u g D hu hinv]
  rw [ricci_divergence_eq_half_scalarDerivative u D hfirst hlast hbianchi]
  ring

/-- Covariant divergence of an arbitrary covariant two-tensor derivative
`A e j k = ∇_e A_{jk}`. -/
def tensorDivergence (u : ι → ι → ℝ) (A : ι → ι → ι → ℝ) (k : ι) : ℝ :=
  ∑ e, ∑ j, u e j * A e j k

/-- Full Leibniz derivative of the Ricci contraction. Here `du` is the
covariant derivative of the inverse metric and `D` of all-covariant Riemann. -/
def fullRicciDerivative (u : ι → ι → ℝ) (du : ι → ι → ι → ℝ)
    (R : ι → ι → ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ) (e b d : ι) : ℝ :=
  ∑ a, ∑ c, (du e a c * R a b c d + u a c * D e a b c d)

/-- Full Leibniz derivative of scalar curvature. `ric` and `R` are the Ricci
and Riemann values; `D` is the covariant derivative of Riemann. -/
def fullScalarDerivative (u : ι → ι → ℝ) (du : ι → ι → ι → ℝ)
    (ric : ι → ι → ℝ) (R : ι → ι → ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (e : ι) : ℝ :=
  ∑ b, ∑ d, (du e b d * ric b d +
    u b d * fullRicciDerivative u du R D e b d)

/-- Full Leibniz derivative of `Ric - (1/2)g R + Λg`. In particular this
contains both `dg * R` and `Λ * dg`; `Λ` is a real constant. -/
noncomputable def fullEinsteinLambdaDerivative
    (u g : ι → ι → ℝ) (du dg : ι → ι → ι → ℝ)
    (ric : ι → ι → ℝ) (S : ℝ) (R : ι → ι → ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (Λ : ℝ) (e j k : ι) : ℝ :=
  fullRicciDerivative u du R D e j k -
    (2 : ℝ)⁻¹ * (dg e j k * S + g j k * fullScalarDerivative u du ric R D e) +
    Λ * dg e j k

/-- Divergence of the full product-rule expression. -/
noncomputable def fullEinsteinLambdaDivergence
    (u g : ι → ι → ℝ) (du dg : ι → ι → ι → ℝ)
    (ric : ι → ι → ℝ) (S : ℝ) (R : ι → ι → ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (Λ : ℝ) (k : ι) : ℝ :=
  ∑ e, ∑ j, u e j * fullEinsteinLambdaDerivative u g du dg ric S R D Λ e j k

omit [DecidableEq ι] in
/-- Metric compatibility reduces the full product-rule expression to the
reduced formula used in the contraction proof. -/
lemma fullEinsteinLambdaDivergence_eq_reduced
    (u g : ι → ι → ℝ) (du dg : ι → ι → ι → ℝ)
    (ric : ι → ι → ℝ) (S : ℝ) (R : ι → ι → ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (Λ : ℝ)
    (hdu : ∀ e a b, du e a b = 0) (hdg : ∀ e a b, dg e a b = 0) (k : ι) :
    fullEinsteinLambdaDivergence u g du dg ric S R D Λ k =
      einsteinLambdaDivergence u g D k := by
  simp only [fullEinsteinLambdaDivergence, fullEinsteinLambdaDerivative,
    fullScalarDerivative, fullRicciDerivative, einsteinLambdaDivergence,
    einsteinLambdaDerivative, scalarDerivative, ricciDerivative, hdu, hdg,
    zero_mul, add_zero, zero_add, mul_zero]
  apply Finset.sum_congr rfl
  intro e he
  apply Finset.sum_congr rfl
  intro j hj
  ring

/-- Full conservation statement with metric compatibility shown explicitly:
`∇g = 0`, `∇g⁻¹ = 0`, and constant `Λ`. -/
theorem full_einsteinLambda_divergence_zero
    (u g : ι → ι → ℝ) (du dg : ι → ι → ι → ℝ)
    (ric : ι → ι → ℝ) (S : ℝ) (R : ι → ι → ι → ι → ℝ)
    (D : ι → ι → ι → ι → ι → ℝ) (Λ : ℝ)
    (hdu : ∀ e a b, du e a b = 0) (hdg : ∀ e a b, dg e a b = 0)
    (hu : ∀ e j, u e j = u j e)
    (hinv : ∀ e k, (∑ j, u e j * g j k) = if e = k then 1 else 0)
    (hfirst : ∀ e a b c d, D e a b c d = -D e b a c d)
    (hlast : ∀ e a b c d, D e a b c d = -D e a b d c)
    (hbianchi : ∀ k a b c d,
      D k a b c d + D c a b d k + D d a b k c = 0)
    (k : ι) :
    fullEinsteinLambdaDivergence u g du dg ric S R D Λ k = 0 := by
  rw [fullEinsteinLambdaDivergence_eq_reduced u g du dg ric S R D Λ hdu hdg]
  exact einsteinLambda_divergence_zero u g D hu hinv hfirst hlast hbianchi k

/-- If the differentiated field equation is
`(G + Λg)_{jk;e} + κ T_{jk;e} = 0`, and `κ` is nonzero, then the geometric
conservation theorem gives covariant conservation of matter. -/
theorem matter_divergence_zero_of_field_equation
    (u g : ι → ι → ℝ) (D : ι → ι → ι → ι → ι → ℝ)
    (DT : ι → ι → ι → ℝ) (κ : ℝ) (hκ : κ ≠ 0)
    (hfield : ∀ e j k, einsteinLambdaDerivative u g D e j k + κ * DT e j k = 0)
    (hu : ∀ e j, u e j = u j e)
    (hinv : ∀ e k, (∑ j, u e j * g j k) = if e = k then 1 else 0)
    (hfirst : ∀ e a b c d, D e a b c d = -D e b a c d)
    (hlast : ∀ e a b c d, D e a b c d = -D e a b d c)
    (hbianchi : ∀ k a b c d,
      D k a b c d + D c a b d k + D d a b k c = 0)
    (k : ι) :
    tensorDivergence u DT k = 0 := by
  have hsum : einsteinLambdaDivergence u g D k + κ * tensorDivergence u DT k = 0 := by
    unfold einsteinLambdaDivergence tensorDivergence
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro e he
    apply Finset.sum_eq_zero
    intro j hj
    calc
      (u e j * einsteinLambdaDerivative u g D e j k + κ * (u e j * DT e j k)) =
          u e j * (einsteinLambdaDerivative u g D e j k + κ * DT e j k) := by ring
      _ = 0 := by rw [hfield]; ring
  rw [einsteinLambda_divergence_zero u g D hu hinv hfirst hlast hbianchi] at hsum
  have hmul : κ * tensorDivergence u DT k = 0 := by linarith
  exact (mul_eq_zero.mp hmul).resolve_left hκ

end EinsteinConservation

section SourceSteps1916

/-- Kronecker delta for Einstein's four mixed coordinates. -/
def delta4 (μ σ : Fin 4) : ℝ := if μ = σ then 1 else 0

/-- Einstein's algebraic reduction of (52) to (52a), isolated from its
unimodular-coordinate and tensor hypotheses. Here `A` is the geometric mixed
left side of (52), and `E = t + T`. The trace has four diagonal terms. -/
theorem reduce_52_to_52a
    (A E : Fin 4 → Fin 4 → ℝ) (κ : ℝ)
    (h52 : ∀ μ σ, A μ σ = -κ *
      (E μ σ - (2 : ℝ)⁻¹ * delta4 μ σ * ∑ ρ, E ρ ρ))
    (μ σ : Fin 4) :
    A μ σ - (2 : ℝ)⁻¹ * delta4 μ σ * (∑ ρ, A ρ ρ) = -κ * E μ σ := by
  simp_rw [h52]
  by_cases h : μ = σ
  · subst σ
    simp [delta4, Fin.sum_univ_four]
    ring
  · simp [delta4, h, Fin.sum_univ_four]

/-- In (55), `Q` is the second ordinary derivative of the geometric side of
(52a); in (56), `E` is the ordinary divergence of `t + T`. The cancellation
uses `κ ≠ 0`, an arithmetic hypothesis often left implicit in the prose. -/
theorem conservation_56_of_55_and_52a
    (κ Q E : ℝ) (h55 : Q = 0) (h52a : Q = -κ * E) (hκ : κ ≠ 0) : E = 0 := by
  rw [h55] at h52a
  have hmul : κ * E = 0 := by linarith
  exact (mul_eq_zero.mp hmul).resolve_left hκ

end SourceSteps1916

#print axioms second_bianchi_at_connection_zero
#print axioms twice_contracted_second_bianchi
#print axioms ricci_divergence_eq_half_scalarDerivative
#print axioms einsteinLambda_divergence_zero
#print axioms full_einsteinLambda_divergence_zero
#print axioms matter_divergence_zero_of_field_equation
#print axioms reduce_52_to_52a
#print axioms conservation_56_of_55_and_52a

end EinsteinSteps.Conservation
