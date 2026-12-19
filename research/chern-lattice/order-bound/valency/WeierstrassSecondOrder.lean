import EllipticTopology
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FunProp

/-!
# The second-order equation for Weierstrass's function

Differentiating `PeriodPair.derivWeierstrassP_sq` on the connected lattice
complement gives `℘' (℘'' - 6℘² + g₂/2) = 0`.  The first factor cannot vanish
on this whole domain, since `IsOpen.eqOn_of_deriv_eq` would make `℘` constant.
Analytic vanishing-product uniqueness therefore gives the second factor.
-/

namespace ChernLattice.OrderBound

open Filter Function Set Topology
open scoped Topology

noncomputable section

/-- Away from the period lattice, Weierstrass's function satisfies
`℘'' = 6℘² - g₂/2`. -/
theorem derivWeierstrassP_secondOrder (L : PeriodPair) {z : ℂ}
    (hz : z ∉ L.lattice) :
    deriv L.derivWeierstrassP z = 6 * L.weierstrassP z ^ 2 - L.g₂ / 2 := by
  let U : Set ℂ := (L.lattice : Set ℂ)ᶜ
  let R : ℂ → ℂ := fun w ↦ deriv L.derivWeierstrassP w -
    (6 * L.weierstrassP w ^ 2 - L.g₂ / 2)
  have hU : IsPreconnected U :=
    (ChernLattice.Global.isConnected_compl_lattice L).isPreconnected
  have hR : AnalyticOnNhd ℂ R U := by
    intro w hw
    have hD := L.analyticOnNhd_derivWeierstrassP w hw
    have hP := L.analyticOnNhd_weierstrassP w hw
    dsimp [R]
    fun_prop
  have hprod : ∀ w ∈ U, L.derivWeierstrassP w * R w = 0 := by
    intro w hw
    have hloc : (fun y ↦ L.derivWeierstrassP y ^ 2) =ᶠ[𝓝 w]
        (fun y ↦ 4 * L.weierstrassP y ^ 3 - L.g₂ * L.weierstrassP y - L.g₃) := by
      filter_upwards [L.isClosed_lattice.isOpen_compl.mem_nhds hw] with y hy
      exact L.derivWeierstrassP_sq y hy
    have hdiff := hloc.deriv_eq
    have hP : HasDerivAt L.weierstrassP (L.derivWeierstrassP w) w := by
      have h := (L.analyticOnNhd_weierstrassP w hw).differentiableAt.hasDerivAt
      rwa [L.deriv_weierstrassP] at h
    have hD : HasDerivAt L.derivWeierstrassP (deriv L.derivWeierstrassP w) w :=
      (L.analyticOnNhd_derivWeierstrassP w hw).differentiableAt.hasDerivAt
    have hleft : deriv (fun y ↦ L.derivWeierstrassP y ^ 2) w =
        2 * L.derivWeierstrassP w * deriv L.derivWeierstrassP w := by
      change deriv (L.derivWeierstrassP ^ 2) w = _
      simpa using (hD.pow 2).deriv
    have hright : deriv (fun y ↦
        4 * L.weierstrassP y ^ 3 - L.g₂ * L.weierstrassP y - L.g₃) w =
        4 * (3 * L.weierstrassP w ^ 2 * L.derivWeierstrassP w) -
          L.g₂ * L.derivWeierstrassP w := by
      simpa using ((HasDerivAt.const_mul 4 (hP.pow 3)).sub
        (HasDerivAt.const_mul L.g₂ hP) |>.sub_const L.g₃).deriv
    rw [hleft, hright] at hdiff
    dsimp [R]
    linear_combination hdiff / 2
  rcases L.analyticOnNhd_derivWeierstrassP.eq_zero_or_eq_zero_of_mul_eq_zero
      hR hprod hU with hzero | hsecond
  · exfalso
    have hderiv : EqOn (deriv L.weierstrassP)
        (deriv (fun _ : ℂ ↦ L.weierstrassP z)) U := by
      intro w hw
      rw [L.deriv_weierstrassP, hzero w hw, deriv_const]
    have heq : EqOn L.weierstrassP (fun _ : ℂ ↦ L.weierstrassP z) U :=
      IsOpen.eqOn_of_deriv_eq L.isClosed_lattice.isOpen_compl hU
        L.analyticOnNhd_weierstrassP.differentiableOn (differentiableOn_const (L.weierstrassP z))
        hderiv hz rfl
    apply ChernLattice.Global.weierstrassP_not_eventually_const L hz
    filter_upwards [L.isClosed_lattice.isOpen_compl.mem_nhds hz] with w hw
    exact heq hw
  · have h := hsecond z hz
    dsimp [R] at h
    exact sub_eq_zero.mp h

#print axioms derivWeierstrassP_secondOrder

end
end ChernLattice.OrderBound
