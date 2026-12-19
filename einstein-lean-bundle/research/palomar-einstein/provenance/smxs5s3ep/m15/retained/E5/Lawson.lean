import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ext
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Lawson's popular exposition: checked algebraic core

Source anchors (authorised English translation by Robert W. Lawson):

* Appendix I, equations (5), (6), (7b), (8), (8a), (9), (10)--(11a),
  `https://www.gutenberg.org/files/30155/30155-h/30155-h.htm#chap34`.
  Independent printed witness: Einstein, *Relativity*, Henry Holt, 1921,
  Appendix I, pp. 139--145, Internet Archive `cu31924011804774`.
* Sections XI--XIII, XXVI and Appendix II, especially equation (12).

The electronic #30155 text omits `μ` from Appendix I (4); #5001's
`display-eqn.a4.svg` and the 1921 facsimile retain it.  #5001's
`display-f428.svg` repeats `a` where the derivation requires `b`; this file
uses the intended `b = (λ - μ)/2`.  These electronic defects are not
silently promoted to Einstein's equations.

Coordinates are real `(x,y,z,t)` except in `imaginary_time_identity`, which
is deliberately over `ℂ`.  The signature is `(+,+,+,-)` for the real
Minkowski interval.  No Christoffel symbols, inverse metric, curvature, or
field equations are defined here: the cited popular text does not develop
those objects at tensor level.
-/

namespace EinsteinSteps.E5Lawson

open Real

noncomputable section

/-- The radicand in Lawson's Lorentz factor, `1 - v²/c²`. -/
def κ (c v : ℝ) : ℝ := 1 - v ^ 2 / c ^ 2

/-- Lawson's `1 / √(1 - v²/c²)`, with real square root. -/
def lorentzFactor (c v : ℝ) : ℝ := 1 / Real.sqrt (κ c v)

lemma kappa_pos {c v : ℝ} (hc : 0 < c) (hv : |v| < c) : 0 < κ c v := by
  obtain ⟨hvlo, hvhi⟩ := abs_lt.mp hv
  have hleft : 0 < c - v := by linarith
  have hright : 0 < c + v := by linarith
  have hprod : 0 < (c - v) * (c + v) := mul_pos hleft hright
  have hc2 : 0 < c ^ 2 := sq_pos_of_pos hc
  have hv2 : v ^ 2 < c ^ 2 := by nlinarith
  have hdiv : v ^ 2 / c ^ 2 < 1 := (div_lt_one hc2).2 hv2
  exact sub_pos.mpr hdiv

lemma lorentzFactor_sq {c v : ℝ} (hκ : 0 < κ c v) :
    lorentzFactor c v ^ 2 = 1 / κ c v := by
  simp only [lorentzFactor, div_pow, one_pow, Real.sq_sqrt hκ.le]

lemma lorentzFactor_ne_zero {c v : ℝ} (hκ : 0 < κ c v) :
    lorentzFactor c v ≠ 0 := by
  exact one_div_ne_zero (ne_of_gt (Real.sqrt_pos.2 hκ))

lemma lorentzFactor_mul_kappa {c v : ℝ} (hκ : 0 < κ c v) :
    lorentzFactor c v * κ c v = Real.sqrt (κ c v) := by
  have hs : Real.sqrt (κ c v) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hκ)
  rw [lorentzFactor]
  field_simp [hs]
  exact (Real.sq_sqrt hκ.le).symm

lemma lorentzFactor_mul_sqrt {c v : ℝ} (hκ : 0 < κ c v) :
    lorentzFactor c v * Real.sqrt (κ c v) = 1 := by
  rw [lorentzFactor]
  field_simp [ne_of_gt (Real.sqrt_pos.2 hκ)]

/-- An event in real coordinates, with `t` (not `ct`) in the last slot. -/
@[ext] structure Event where
  x : ℝ
  y : ℝ
  z : ℝ
  t : ℝ

/-- Lawson's real interval, signature `(+,+,+,-)`. -/
def interval (c : ℝ) (e : Event) : ℝ :=
  e.x ^ 2 + e.y ^ 2 + e.z ^ 2 - c ^ 2 * e.t ^ 2

/-- Appendix I (8): the standard configuration boost of γ(`x-vt`, `t-vx/c²`),
with `y,z` unchanged by (9). -/
def boost (c v : ℝ) (e : Event) : Event where
  x := lorentzFactor c v * (e.x - v * e.t)
  y := e.y
  z := e.z
  t := lorentzFactor c v * (e.t - v * e.x / c ^ 2)

/-- Appendix I (5), before the coefficients are evaluated. -/
def sourceBoost (a b c : ℝ) (e : Event) : Event where
  x := a * e.x - b * c * e.t
  y := e.y
  z := e.z
  t := (a * c * e.t - b * e.x) / c

/-- The quadratic calculation behind Appendix I (8a), in `(x,F)` coordinates;
taking `F = ct` gives the two-dimensional part of the interval. -/
theorem source_quadratic_invariant (a b x u : ℝ)
    (h : a ^ 2 - b ^ 2 = 1) :
    (a * x - b * u) ^ 2 - (a * u - b * x) ^ 2 = x ^ 2 - u ^ 2 := by
  calc
    (a * x - b * u) ^ 2 - (a * u - b * x) ^ 2
        = (a ^ 2 - b ^ 2) * (x ^ 2 - u ^ 2) := by ring
    _ = x ^ 2 - u ^ 2 := by rw [h]; ring

/-- The origin-of-`K′` step immediately before Appendix I (6). -/
theorem origin_velocity {a b c v t : ℝ} (ht : t ≠ 0)
    (hx : a * (v * t) - b * c * t = 0) : a * v = b * c := by
  have hfactor : (a * v - b * c) * t = 0 := by
    calc
      (a * v - b * c) * t = a * (v * t) - b * c * t := by ring
      _ = 0 := hx
  have hzero : a * v - b * c = 0 := (mul_eq_zero.mp hfactor).resolve_right ht
  linarith

/-- Appendix I (6), solved for `b`. -/
theorem origin_b {a b c v : ℝ} (hc : c ≠ 0) (h : a * v = b * c) :
    b = a * v / c := by
  apply (eq_div_iff hc).2
  calc
    b * c = a * v := h.symm

/-- Appendix I (6) and (7b) determine `a,b`, after choosing the positive root
for `a`.  Equation (7b), the mutual unit-rod snapshot condition, is an input;
this theorem does not pretend that light-cone preservation alone proves it. -/
theorem appendixI_coefficients {a b c v : ℝ}
    (hc : 0 < c) (hv : |v| < c) (ha : 0 < a)
    (horigin : a * v = b * c)
    (h7b : a ^ 2 = 1 / κ c v) :
    a = lorentzFactor c v ∧
      b = lorentzFactor c v * v / c ∧ a ^ 2 - b ^ 2 = 1 := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  have hc0 : c ≠ 0 := ne_of_gt hc
  have hb : b = a * v / c := origin_b hc0 horigin
  have hinv : a ^ 2 - b ^ 2 = 1 := by
    calc
      a ^ 2 - b ^ 2 = a ^ 2 * κ c v := by
        rw [hb]
        simp only [κ]
        field_simp [hc0]
       
      _ = (1 / κ c v) * κ c v := by rw [h7b]
      _ = 1 := by field_simp [ne_of_gt hκ]
  have hprod_sq : (a * Real.sqrt (κ c v)) ^ 2 = 1 := by
    rw [mul_pow, h7b, Real.sq_sqrt hκ.le]
    field_simp [ne_of_gt hκ]
  have hprod_pos : 0 < a * Real.sqrt (κ c v) :=
    mul_pos ha (Real.sqrt_pos.2 hκ)
  have hprod : a * Real.sqrt (κ c v) = 1 := by
    have hfac : (a * Real.sqrt (κ c v) - 1) *
        (a * Real.sqrt (κ c v) + 1) = 0 := by nlinarith [hprod_sq]
    rcases mul_eq_zero.mp hfac with h | h <;> nlinarith
  have ha_eval : a = lorentzFactor c v := by
    rw [lorentzFactor]
    exact (eq_div_iff (ne_of_gt (Real.sqrt_pos.2 hκ))).2 hprod
  refine ⟨ha_eval, ?_, hinv⟩
  rw [← ha_eval]
  exact hb

/-- The evaluated Appendix I transformation really is the standard boost. -/
theorem sourceBoost_eq_boost {a b c v : ℝ} (hc : c ≠ 0)
    (ha : a = lorentzFactor c v) (hb : b = lorentzFactor c v * v / c)
    (e : Event) : sourceBoost a b c e = boost c v e := by
  ext <;> simp only [sourceBoost, boost, ha, hb] <;> field_simp [hc]

/-- Appendix I (8a), extended by (9): the full real interval is invariant. -/
theorem boost_interval {c v : ℝ} (hc : 0 < c) (hv : |v| < c) (e : Event) :
    interval c (boost c v e) = interval c e := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  have hc0 : c ≠ 0 := ne_of_gt hc
  have hg : lorentzFactor c v ^ 2 * κ c v = 1 := by
    rw [lorentzFactor_sq hκ]
    field_simp [ne_of_gt hκ]
  have hab : lorentzFactor c v ^ 2 - (lorentzFactor c v * v / c) ^ 2 = 1 := by
    calc
      lorentzFactor c v ^ 2 - (lorentzFactor c v * v / c) ^ 2
          = lorentzFactor c v ^ 2 * κ c v := by
              simp only [κ]
              field_simp [hc0]
             
      _ = 1 := hg
  have hsource := source_quadratic_invariant
    (lorentzFactor c v) (lorentzFactor c v * v / c) e.x (c * e.t) hab
  have hplane :
      (lorentzFactor c v * (e.x - v * e.t)) ^ 2 -
        c ^ 2 * (lorentzFactor c v * (e.t - v * e.x / c ^ 2)) ^ 2 =
          e.x ^ 2 - c ^ 2 * e.t ^ 2 := by
    calc
      (lorentzFactor c v * (e.x - v * e.t)) ^ 2 -
          c ^ 2 * (lorentzFactor c v * (e.t - v * e.x / c ^ 2)) ^ 2
        = (lorentzFactor c v * e.x - lorentzFactor c v * v / c * (c * e.t)) ^ 2 -
            (lorentzFactor c v * (c * e.t) - lorentzFactor c v * v / c * e.x) ^ 2 := by
              field_simp [hc0]
             
      _ = e.x ^ 2 - (c * e.t) ^ 2 := hsource
      _ = e.x ^ 2 - c ^ 2 * e.t ^ 2 := by ring
  simp only [interval, boost]
  linear_combination hplane

/-- Section XI's positive-`x` light ray retains velocity `c` after the boost. -/
theorem positive_light_ray {c v : ℝ} (hc : c ≠ 0) (t : ℝ) :
    (boost c v ⟨c * t, 0, 0, t⟩).x =
      c * (boost c v ⟨c * t, 0, 0, t⟩).t := by
  simp only [boost]
  field_simp [hc]
 

/-- Exact time-coordinate difference for two events simultaneous in `K`. -/
theorem simultaneity_shift (c v x₁ x₂ t : ℝ) :
    (boost c v ⟨x₁, 0, 0, t⟩).t - (boost c v ⟨x₂, 0, 0, t⟩).t =
      -lorentzFactor c v * v * (x₁ - x₂) / c ^ 2 := by
  simp only [boost]
  ring

/-- Spatially distinct events simultaneous in `K` are not simultaneous in `K′`
for nonzero subluminal boost velocity. -/
theorem relativity_of_simultaneity {c v x₁ x₂ t : ℝ}
    (hc : 0 < c) (hv : |v| < c) (hv0 : v ≠ 0) (hx : x₁ ≠ x₂) :
    (boost c v ⟨x₁, 0, 0, t⟩).t ≠ (boost c v ⟨x₂, 0, 0, t⟩).t := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  have hg : lorentzFactor c v ≠ 0 := lorentzFactor_ne_zero hκ
  have hc0 : c ≠ 0 := ne_of_gt hc
  intro heq
  have hshift := simultaneity_shift c v x₁ x₂ t
  rw [heq, sub_self] at hshift
  have hnum : lorentzFactor c v * v * (x₁ - x₂) = 0 := by
    have hden : c ^ 2 ≠ 0 := pow_ne_zero 2 hc0
    have := congrArg (fun q : ℝ => q * c ^ 2) hshift.symm
    field_simp [hden] at this
    nlinarith [this]
  have hxne : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx
  exact hxne ((mul_eq_zero.mp hnum).resolve_left (mul_ne_zero hg hv0))

/-- At a common `K`-time, a rod with endpoints `x=vt` and `x=L+vt` has rest
length `γL` as calculated from its `K′` endpoint coordinates. -/
theorem moving_rod_rest_length (c v L t : ℝ) :
    (boost c v ⟨L + v * t, 0, 0, t⟩).x -
      (boost c v ⟨v * t, 0, 0, t⟩).x = lorentzFactor c v * L := by
  simp only [boost]
  ring

/-- Thus, if `R` is the rest length computed in `K′`, the laboratory length
satisfies `R√κ = L`; equivalently `L = R√κ`. -/
theorem moving_rod_length_contraction {c v L t : ℝ}
    (hc : 0 < c) (hv : |v| < c) :
    ((boost c v ⟨L + v * t, 0, 0, t⟩).x -
      (boost c v ⟨v * t, 0, 0, t⟩).x) * Real.sqrt (κ c v) = L := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  rw [moving_rod_rest_length]
  calc
    lorentzFactor c v * L * Real.sqrt (κ c v)
        = (lorentzFactor c v * Real.sqrt (κ c v)) * L := by ring
    _ = L := by rw [lorentzFactor_mul_sqrt hκ]; ring

/-- Section XII: elapsed `K′` time at the boosted origin is `√κ` times `K`
time. -/
theorem proper_time_at_boosted_origin {c v : ℝ}
    (hc : 0 < c) (hv : |v| < c) (t : ℝ) :
    (boost c v ⟨v * t, 0, 0, t⟩).t = Real.sqrt (κ c v) * t := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  have hc0 : c ≠ 0 := ne_of_gt hc
  simp only [boost]
  calc
    lorentzFactor c v * (t - v * (v * t) / c ^ 2)
        = (lorentzFactor c v * κ c v) * t := by
            simp only [κ]
            field_simp [hc0]
           
    _ = Real.sqrt (κ c v) * t := by rw [lorentzFactor_mul_kappa hκ]

/-- The same clock relation in Section XII's coordinate-time form `t = γt′`.
In particular, the left side of the unit-tick relation is `t`, not `t′`. -/
theorem coordinate_time_of_proper_time {c v : ℝ}
    (hc : 0 < c) (hv : |v| < c) (t : ℝ) :
    lorentzFactor c v * (boost c v ⟨v * t, 0, 0, t⟩).t = t := by
  have hκ : 0 < κ c v := kappa_pos hc hv
  rw [proper_time_at_boosted_origin hc hv]
  calc
    lorentzFactor c v * (Real.sqrt (κ c v) * t)
        = (lorentzFactor c v * Real.sqrt (κ c v)) * t := by ring
    _ = t := by rw [lorentzFactor_mul_sqrt hκ]; ring

/-- Section XIII (B): relativistic one-dimensional velocity addition. -/
def addVelocity (c v w : ℝ) : ℝ := (v + w) / (1 + v * w / c ^ 2)

theorem addVelocity_equation {c v w : ℝ}
    (hden : 1 + v * w / c ^ 2 ≠ 0) :
    addVelocity c v w * (1 + v * w / c ^ 2) = v + w := by
  simp [addVelocity, hden]

theorem addVelocity_unique {c v w W : ℝ}
    (hden : 1 + v * w / c ^ 2 ≠ 0)
    (hW : W * (1 + v * w / c ^ 2) = v + w) : W = addVelocity c v w := by
  exact (eq_div_iff hden).2 hW

/-- The Section XIII calculation `x′=wt′`, run backwards from the stated
relativistic velocity-addition formula. -/
theorem boost_worldline_velocity_addition {c v w : ℝ}
    (hden : 1 + v * w / c ^ 2 ≠ 0) (t : ℝ) :
    (boost c v ⟨addVelocity c v w * t, 0, 0, t⟩).x =
      w * (boost c v ⟨addVelocity c v w * t, 0, 0, t⟩).t := by
  have hW := addVelocity_equation (c := c) (v := v) (w := w) hden
  have halg : addVelocity c v w - v =
      w * (1 - v * addVelocity c v w / c ^ 2) := by
    linear_combination hW
  simp only [boost]
  calc
    lorentzFactor c v * (addVelocity c v w * t - v * t)
        = lorentzFactor c v * t * (addVelocity c v w - v) := by ring
    _ = lorentzFactor c v * t *
          (w * (1 - v * addVelocity c v w / c ^ 2)) := by rw [halg]
    _ = w * (lorentzFactor c v *
          (t - v * (addVelocity c v w * t) / c ^ 2)) := by ring

/-- The exact difference between the two successive truncations in the Fizeau
passage of Section XIII.  This remainder, not an exact identity, is what is
neglected at second order. -/
theorem fizeau_first_order_remainder (c v w : ℝ) :
    (v + w) * (1 - v * w / c ^ 2) =
      (w + v * (1 - w ^ 2 / c ^ 2)) - v ^ 2 * w / c ^ 2 := by
  ring

/-- Section XIII's definition `n = c/w` converts the retained Fizeau term to
precisely `1 - 1/n²`. -/
theorem fizeau_refractive_index {c w n : ℝ}
    (hc : c ≠ 0) (hw : w ≠ 0) (hn : n = c / w) (v : ℝ) :
    w + v * (1 - w ^ 2 / c ^ 2) = w + v * (1 - 1 / n ^ 2) := by
  subst n
  field_simp [hc, hw]

/-- Section XIX: in a fixed field `g`, `m_g*g = m_i*a` gives the universal
ratio `m_g/m_i = a/g`, assuming the stated denominators are nonzero. -/
theorem gravitational_inertial_ratio {mᵢ m_g a g : ℝ}
    (hmi : mᵢ ≠ 0) (hg : g ≠ 0) (h : m_g * g = mᵢ * a) :
    m_g / mᵢ = a / g := by
  field_simp [hmi, hg]
  linear_combination h

/-- Appendix II's four-coordinate sum uses the *complex* `x₄ = ict`. -/
def complexEuclideanInterval (c : ℝ) (e : Event) : ℂ :=
  (e.x : ℂ) ^ 2 + (e.y : ℂ) ^ 2 + (e.z : ℂ) ^ 2 +
    (Complex.I * (c : ℂ) * (e.t : ℂ)) ^ 2

def complexMinkowskiInterval (c : ℝ) (e : Event) : ℂ :=
  (e.x : ℂ) ^ 2 + (e.y : ℂ) ^ 2 + (e.z : ℂ) ^ 2 -
    (c : ℂ) ^ 2 * (e.t : ℂ) ^ 2

/-- Appendix II (12) is formally Euclidean only after imaginary time is used;
it is not a positive-definite metric on real `(x,y,z,t)`. -/
theorem imaginary_time_identity (c : ℝ) (e : Event) :
    complexEuclideanInterval c e = complexMinkowskiInterval c e := by
  have hsquare : (Complex.I * (c : ℂ) * (e.t : ℂ)) ^ 2 =
      -((c : ℂ) * (e.t : ℂ)) ^ 2 := by
    calc
      (Complex.I * (c : ℂ) * (e.t : ℂ)) ^ 2
          = Complex.I ^ 2 * ((c : ℂ) * (e.t : ℂ)) ^ 2 := by ring
      _ = -((c : ℂ) * (e.t : ℂ)) ^ 2 := by rw [Complex.I_sq]; ring
  simp only [complexEuclideanInterval, complexMinkowskiInterval, hsquare]
  ring

/-- Section XXV's two-dimensional Gaussian coefficients are covariant metric
components, not inverse-metric components; off-diagonal terms carry factor 2. -/
def gaussianLineElement2 (g₁₁ g₁₂ g₂₂ du dv : ℝ) : ℝ :=
  g₁₁ * du ^ 2 + 2 * g₁₂ * du * dv + g₂₂ * dv ^ 2

theorem gaussian_cartesian (du dv : ℝ) :
    gaussianLineElement2 1 0 1 du dv = du ^ 2 + dv ^ 2 := by
  simp [gaussianLineElement2]

end
end EinsteinSteps.E5Lawson

#print axioms EinsteinSteps.E5Lawson.appendixI_coefficients
#print axioms EinsteinSteps.E5Lawson.boost_interval
#print axioms EinsteinSteps.E5Lawson.relativity_of_simultaneity
#print axioms EinsteinSteps.E5Lawson.proper_time_at_boosted_origin
#print axioms EinsteinSteps.E5Lawson.moving_rod_length_contraction
#print axioms EinsteinSteps.E5Lawson.coordinate_time_of_proper_time
#print axioms EinsteinSteps.E5Lawson.boost_worldline_velocity_addition
#print axioms EinsteinSteps.E5Lawson.imaginary_time_identity
#print axioms EinsteinSteps.E5Lawson.fizeau_first_order_remainder
#print axioms EinsteinSteps.E5Lawson.fizeau_refractive_index
#print axioms EinsteinSteps.E5Lawson.gravitational_inertial_ratio
#print axioms EinsteinSteps.E5Lawson.gaussian_cartesian
