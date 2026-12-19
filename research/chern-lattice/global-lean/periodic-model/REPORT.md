# Global periodic elementary model — Lean certificate

## Outcome

**PASS for the elementary global periodic-model scope.** `PeriodicModel.lean`
constructs the accepted mass-minus-one trigonometric two-band model directly on

```lean
abbrev Torus := Real.Angle × Real.Angle
```

Here `Real.Angle` is `AddCircle (2 * Real.pi)`, hence the base is the actual
quotient `(ℝ / 2πℤ)²`. The file proves global normalization, continuous
quotient descent, exact physical-gap identities and bounds, the global
projector spectral resolution, and the unique north fiber. It introduces no
periodicity, degree, or Chern-number premise.

**The topological degree `deg n = 1` and `C_s = -s` are not proved in this
file.** The north-fiber theorem is not called a degree theorem. No Weierstrass
function, elliptic periodicity, elliptic valency, or elliptic degree result is
defined or claimed here.

## Source fidelity, separate from the formal consequences

The universal-cover source formula is checked definitionally by

```lean
lemma planeD_eq (x y : ℝ) :
  planeD x y = vec (Real.sin x) (Real.sin y)
    (-1 + Real.cos x + Real.cos y) := rfl
```

Thus this is exactly the accepted mass-minus-one model
`d=(sin x, sin y, -1+cos x+cos y)`, not the different mass-plus-one model in
the older independent audit. The following two theorems expose the periodic
provenance rather than merely postulating edge equality:

```lean
lemma angle_sin_eq_periodic_lift (θ : Real.Angle) :
  θ.sin = Real.sin_periodic.lift θ := rfl
lemma angle_cos_eq_periodic_lift (θ : Real.Angle) :
  θ.cos = Real.cos_periodic.lift θ := rfl
```

`H = pauli ∘ d` is the physical Hamiltonian, whereas
`normalizedH = pauli ∘ normalized` is its unit-gap companion. The selected
projector is definitionally `P s p = (I + s * normalizedH p)/2`.

## Formal theorem types

### Global denominator, normalized sphere map, and gap

The main formal statements include:

```lean
lemma radiusSq_eq (p : Torus) :
  radiusSq p = 1 + 2 * (1 - p.1.cos) * (1 - p.2.cos)
lemma one_le_radiusSq (p : Torus) : 1 ≤ radiusSq p
lemma radiusSq_le_nine (p : Torus) : radiusSq p ≤ 9
lemma normalized_normSq (p : Torus) : normSq (normalized p) = 1
lemma two_le_gap (p : Torus) : 2 ≤ 2 * radius p
lemma gap_le_six (p : Torus) : 2 * radius p ≤ 6
lemma gap_origin : 2 * radius ((0, 0) : Torus) = 2
lemma gap_pi_pi :
  2 * radius (((Real.pi : ℝ) : Real.Angle),
    ((Real.pi : ℝ) : Real.Angle)) = 6
```

The denominator positivity used by normalization is proved as
`radius_pos (p : Torus) : 0 < radius p`; it is not a hypothesis.

`UnitSphere` is `{v : R3 // normSq v = 1}` and
`sphereMap : Torus → UnitSphere` packages the normalized map. Continuous
descent is certified by `continuous_d`, `continuous_normalized`,
`continuous_H`, `continuous_normalizedH`, `continuous_P`, and
`continuous_sphereMap`.

### Periodicity on the universal cover

For each of `planeD`, `planeNormalized`, `planeH`, and `planeP`, separate
`Function.Periodic` theorems prove period `2 * Real.pi` in each coordinate.
For example:

```lean
lemma planeP_periodic_x (s : ℝ) (y : ℝ) :
  Function.Periodic (fun x => planeP s x y) (2 * Real.pi)
lemma planeP_periodic_y (s : ℝ) (x : ℝ) :
  Function.Periodic (fun y => planeP s x y) (2 * Real.pi)
```

These are equalities at every real input, derived using
`AddCircle.coe_add_period` on the quotient-defined objects, not assumptions
about a fundamental cell.

### Hamiltonian and projector spectral resolution

```lean
lemma H_sq (p : Torus) : H p * H p = (radiusSq p : ℂ) • (1 : M2)
lemma normalizedH_sq (p : Torus) : normalizedH p * normalizedH p = 1
lemma P_idem {s : ℝ} (hs : s * s = 1) (p : Torus) :
  P s p * P s p = P s p
lemma P_star (s : ℝ) (p : Torus) : star (P s p) = P s p
lemma trace_P (s : ℝ) (p : Torus) : Matrix.trace (P s p) = 1
lemma P_add_neg (s : ℝ) (p : Torus) : P s p + P (-s) p = 1
lemma P_mul_neg {s : ℝ} (hs : s * s = 1) (p : Torus) :
  P s p * P (-s) p = 0
lemma H_mul_P {s : ℝ} (hs : s * s = 1) (p : Torus) :
  H p * P s p = ((s * radius p : ℝ) : ℂ) • P s p
lemma H_mul_compl {s : ℝ} (hs : s * s = 1) (p : Torus) :
  H p * (1 - P s p) = ((-(s * radius p) : ℝ) : ℂ) • (1 - P s p)
```

Accordingly the physical selected/complementary eigenvalues are `s*r` and
`-s*r`, with gap `2*r` for `s=±1`. Separately `normalizedH_sq` and the generic
`spectralProjector_mul` give the normalized companion's gap `2`. The certificate
does not conflate these scales. Trace/idempotence/star/complementarity are used
as the exact spectral-resolution certificate; no separate general matrix-rank
library theorem is claimed.

### Exact north fiber, without a degree overclaim

```lean
lemma normalized_eq_north_iff (p : Torus) :
  normalized p = north ↔ p = (0, 0)
lemma sphereMap_eq_north_iff (p : Torus) :
  sphereMap p = northSphere ↔ p = (0, 0)
```

The proof uses `Real.Angle.sin_eq_zero_iff`, the positive normalization radius,
and the four angle representatives `0, π` in each coordinate. It does not use a
finite grid. A closed regular-value/topological-degree theorem, the north
derivative, orientation, degree integration, and the Chern sign remain outside
this file.

## Reproduction and audit

Run `bash verify.sh` in this member directory with the configured `LEAN_PATH`.
The final observed run exited `0` and used the actual command

```text
lean -j1 -o .check/PeriodicModel.olean PeriodicModel.lean
```

Environment and results:

- Lean `4.35.0` (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`).
- Actual and expected Mathlib HEAD:
  `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- Clean output-module rebuild: `lean_status=PASS`.
- Prohibited-hole/custom-axiom scan: `PASS`.
- `#print axioms` on every one of the 70 public lemmas: all exactly
  `[propext, Classical.choice, Quot.sound]`; `axiom_policy=PASS`.
- No `sorry`, `sorryAx`, `admit`, `native_decide`, custom axiom, or unsafe
  semantic shortcut.

Source SHA-256 from the verified run:

```text
eb5f34581dcfb1ef719f697a5c0c3b65d96ce613be6263983ea49d704270b3df  PeriodicModel.lean
1bb0b6779b9a3278f5ae02e2486006ab42933f68fb17aa3f0dd43a5c05098522  verify.sh
```

The full receipt is `verify-output.log`; the clean Lean log, source-hash file,
and output module are under `.check/`. The accepted `research/chern-lattice`
files were read for scope and source fidelity but were not edited.
