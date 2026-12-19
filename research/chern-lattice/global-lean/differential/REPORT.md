# D5 — global analytic normalization and north differential

## Outcome

**PASS for the stated differential/matrix scope.** The two new Lean files give a
real-analytic normalized trigonometric sphere-coordinate map on all of `ℝ²`, a
true Fréchet derivative and rank-two certificate at the north preimage, and
analytic normalized Pauli band projectors with exact involution/idempotence.
There is no assumed periodicity, degree, Chern number, or global geometric
hypothesis in these results.

This is not a topological-degree certificate and not an elliptic-function
certificate. The complementary elementary quotient/periodicity and abstract
closed-degree work belongs to other swarm lanes.

## 1. Formal theorem types (key public results)

`GlobalDifferential.lean` defines
`raw p = ![sin p.1, sin p.2, -1 + cos p.1 + cos p.2]`,
`radius = sqrt(radiusSq)`, and `normalized = radius⁻¹ • raw`. Its main formal
statements are:

```lean
lemma normalized_sq_sum (p : ℝ × ℝ) :
  normalized p 0 ^ 2 + normalized p 1 ^ 2 + normalized p 2 ^ 2 = 1

lemma analyticOnNhd_normalized :
  AnalyticOnNhd ℝ normalized Set.univ

lemma hasFDerivAt_normalized_zero :
  HasFDerivAt normalized northTangent (0, 0)

lemma fderiv_normalized_zero :
  fderiv ℝ normalized (0, 0) = northTangent

lemma northCoordinates_northTangent (v : ℝ × ℝ) :
  (northTangent v 0, northTangent v 1) = v

lemma finrank_range_fderiv_normalized_zero :
  Module.finrank ℝ
    (LinearMap.range (fderiv ℝ normalized (0, 0)).toLinearMap) = 2
```

Here `northTangent v = ![v.1, v.2, 0]`. The file also proves its injectivity,
characterizes every vector with zero third coordinate as a value of this map,
and proves the exact radius identity and bounds:

```lean
radiusSq p = 1 + 2 * (1 - cos p.1) * (1 - cos p.2)
1 ≤ radiusSq p
radiusSq p ≤ 9
```

`ProjectorBridge.lean` defines the actual normalized Pauli matrix and selected
matrix formula:

```lean
def vectorH (v : Fin 3 → ℝ) : ChernLattice.M2 :=
  !![(v 2 : ℂ), (v 0 : ℂ) - I * (v 1 : ℂ);
     (v 0 : ℂ) + I * (v 1 : ℂ), -(v 2 : ℂ)]

def bandProjector (s : ℝ) (p : ℝ × ℝ) : ChernLattice.M2 :=
  (2 : ℂ)⁻¹ • (1 + (s : ℂ) • vectorH (normalized p))
```

It proves:

```lean
lemma normalizedH_sq (p : ℝ × ℝ) :
  vectorH (normalized p) * vectorH (normalized p) = 1

lemma bandProjector_idempotent {s : ℝ} (hs : s ^ 2 = 1) (p : ℝ × ℝ) :
  bandProjector s p * bandProjector s p = bandProjector s p

lemma analyticOnNhd_bandProjector (s : ℝ) :
  AnalyticOnNhd ℝ (bandProjector s) Set.univ
```

The explicit `+1` and `-1` idempotence corollaries are separate public lemmas.

## 2. Relation to the accepted certificate

At the common north/stereographic value `w = 0`, the new elementary matrices
are identified with the **existing accepted definitions**, not replacements:

```lean
lemma bandProjector_north_eq_affine :
  bandProjector 1 (0, 0) = ChernLattice.affineProj 0

lemma bandProjector_north_eq_homogeneous :
  bandProjector 1 (0, 0) = ChernLattice.proj 0 1

lemma complementaryProjector_north_eq_affine :
  bandProjector (-1) (0, 0) = ChernLattice.affineComplProj 0
```

The homogeneous equalities use the accepted `affineProj_eq` and
`affineComplProj_eq`; the selected value also uses accepted `proj_zero`.
This pointwise bridge does **not** identify the elementary map with Weierstrass
`wp` or assert a global affine-chart representation away from its south pole.

The accepted source hashes checked by `verify.sh` remain exactly:

```text
98623b38a6dc45af6fde00e437876f6079ffc710af0cf4f8ac80f5387f3f3546  ChernProjector.lean
60a54a970725e9d73e8b97d4b04901a178830b1a62e25bce5b694b39aee84bd5  Ramification.lean
13006a5fe481e2436da8f4208e32e58f3b931cefee9ad919fb0cec3da366a309  verify.sh
```

No accepted file was edited.

## 3. Source fidelity and ordinary interpretation (separate)

* The base here is `ℝ × ℝ`, the universal-cover coordinate space, **not** a new
  formal quotient-manifold construction. Periodicity on the actual elementary
  quotient must come from the separate periodic-model certificate.
* The codomain is `Fin 3 → ℝ`, not a bundled sphere manifold subtype. The exact
  `normalized_sq_sum = 1` statement supplies the unit-sphere coordinate fact.
* `northTangent` is a genuine continuous linear map between normed vector
  spaces, not a finite-difference approximation or a claimed manifold tangent
  object. `finrank_range = 2` is its exact linear rank. The north-coordinate
  identity is the oriented identity in the `(q₀,q₁)` north chart; ordinary
  degree theory would infer local sign `+1` from it.
* That last inference is **not** promoted into a Lean degree theorem. No
  regular-value, closed-degree, covering, Chern-class, or topological integer
  theorem is introduced as a premise.
* `vectorH (normalized p)` is the normalized companion `n·σ`, whose square is
  `I`; it is not a claim that the physical Hamiltonian `d·σ` has square `I`.
  The physical `2|d|` spectrum/gap belongs to the separate complete periodic
  model.
* Globally real-analytic formulas and idempotence are proved, but this lane does
  not independently reprove all quotient Hermitian/rank/gap/fiber facts already
  covered by the periodic-model lane.

## 4. Explicit non-results

| Requested scope | Status in these D5 files |
|---|---|
| Elementary analytic normalization on `ℝ²` | Lean proved |
| Elementary north differential, rank and oriented north coordinates | Lean proved as stated vector-space/chart identities |
| Analytic normalized Pauli matrices and idempotent `P_s`, `s²=1` | Lean proved |
| Accepted affine/homogeneous bridge | Lean proved at `w=0` for both signs |
| Actual quotient-torus periodic projector | Not proved here; separate periodic-model lane |
| Topological `deg n = 1`, `C_s = -s` | **Not established here** |
| Weierstrass `wp`, lattice poles or global elliptic periodicity | **Not established here** |
| Elliptic valency/degree 2 or elliptic Chern number | **Not established here** |

Thus nothing in this lane removes a remaining global degree or elliptic bridge;
it supplies checked analytic and oriented-local ingredients for those bridges.

## 5. Reproduction and axioms

From this member directory, with the configured `LEAN_PATH` inherited:

```bash
bash verify.sh
echo $?   # observed 0
```

The final run used Lean 4.35.0 and exact Mathlib HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679`, verified using read-only Git
commands. All Lean invocations were sequential with `-j1`; no Mathlib rebuild,
installation, or `/opt` modification occurred. The accepted core was rebuilt
from its unchanged source into this member's `.check` directory before the
bridge was compiled.

Final new-source hashes:

```text
e9306930e8782212e9931c17aa47c3b02af96a224793ba2053db6f1e2783f25b  GlobalDifferential.lean
a589a78bbff4123b63df876dca686c8ddf2c3270d27b57bd342300c32fc6fd32  ProjectorBridge.lean
6ea21d5163a764a098c841b9c4e2d81c1d3b64d59c6f5ee3a574d6f7e1f14bc2  verify.sh
```

Every printed public result in both new files depends only on
`[propext, Classical.choice, Quot.sound]`. The source scan found no `sorry`,
`admit`, `native_decide`, or custom axiom, and the build-log scan found no
`sorryAx` or declaration-use error. Raw commands and outputs are in:

* `.check/GlobalDifferential-build.log`
* `.check/AcceptedCore-rebuild.log`
* `.check/ProjectorBridge-build.log`
* `.check/verify-output.log` and `.check/verify-status.txt` (`0`)
* `.check/source-hashes.txt` and `.check/accepted-source-hashes.txt`
