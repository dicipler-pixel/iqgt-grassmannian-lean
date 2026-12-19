import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Ext
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Lawson Appendix I: coefficients and boost geometry

This finite real-coordinate layer covers Appendix I (5)--(11a) and the direct
Section XI light-ray check.  The standard-configuration ansatz, origin
relation, reciprocal unit-rod equation (7b), positive-root choice, `c > 0`,
and signed sublight domain `|v| < c` remain explicit.  It is not a uniqueness
proof for arbitrary null-cone-preserving coordinate transformations.
-/

namespace PalomarEinstein.E5Lawson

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
 


#print axioms PalomarEinstein.E5Lawson.appendixI_coefficients
#print axioms PalomarEinstein.E5Lawson.sourceBoost_eq_boost
#print axioms PalomarEinstein.E5Lawson.boost_interval
#print axioms PalomarEinstein.E5Lawson.positive_light_ray

end
end PalomarEinstein.E5Lawson
