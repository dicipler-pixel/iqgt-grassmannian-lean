# D1 — actual global Weierstrass/elliptic certificate

## Outcome

This directory contains a checked Lean extension of the accepted finite-matrix
certificate to the **actual Weierstrass construction**, global periodicity,
analytic pole charts, continuous normalized projectors on the quotient torus,
and several global open/fiber theorems.

It does **not** prove valency or topological degree two, signed Chern number,
an exhaustive four-point critical classification, manifold smoothness of the
matrix family, or the folded rank-one model. In particular, surjectivity and
the double pole are not silently treated as a degree proof.

| Global item | Status in this build |
|---|---|
| Actual convergent Weierstrass series | Reused from active Mathlib, not axiomatized |
| Global invariance under every lattice period | **Lean proved**, including pole values |
| Meromorphic order `-2` at each lattice point | **Lean proved** |
| Reciprocal pole chart: order `+2`, analytic removable value | **Lean proved** |
| Continuous `OnePoint ℂ` extension and descent to `ℂ/L` | **Lean proved** |
| Compact complex quotient torus | **Lean proved** |
| Accepted normalized projector, continuous through poles and on `ℂ/L` | **Lean proved** |
| Normalized spectral resolution and gap two | **Lean proved as matrix identities** |
| Openness and surjectivity of the torus elliptic map | **Lean proved** |
| Analytic local inverse at a regular finite point | **Lean proved** |
| Three finite half-period derivative zeros | **Lean proved** |
| Infinity fiber exactly the zero torus class | **Lean proved** |
| Two distinct preimages away from all half-period values | **Lean proved lower bound only** |
| Exact upper valency/total multiplicity two | **Not established** |
| Exhaustive critical set and simplicity | **Not established** |
| Topological degree two / `C_s = -2s` | **Not established** |
| Real-manifold smoothness of normalized matrices | Not assembled; continuity is proved |
| Folded model | Outside this extension |

Thus **global periodicity is proved (a)**. **Full elliptic degree two is not
established in this build (c)**, rather than reconstructed conditionally. The
old ordinary mathematical degree argument remains outside the Lean kernel.

## Definitions and source fidelity

The active library definition is

```lean
PeriodPair.weierstrassP L z =
  ∑' l : L.lattice, (1 / (z - l) ^ 2 - 1 / l ^ 2)
```

in `Mathlib.Analysis.SpecialFunctions.Elliptic.Weierstrass`. This is a genuine
lattice series, with its library summability/analytic/periodicity proofs. The
formal development does not introduce a replacement elliptic function.

`EllipticGlobal.lean` defines

```lean
ComplexTorus L := ℂ ⧸ L.lattice.toAddSubgroup
ellipticMap L z := if z ∈ L.lattice then ∞ else (L.weierstrassP z : OnePoint ℂ)
```

and `torusEllipticMap` by proved quotient descent. The `if` is essential: the
library's scalar totalization assigns the junk value `0` at a pole. It is not a
discontinuous plot choice or an assumption of continuity. Continuity is proved
both off the lattice and through poles using the negative meromorphic-order
limit theorem.

`ProjectorGlobal.lean` uses the unchanged accepted definition
`ChernLattice.proj` in two charts:

```lean
if z ∈ L.lattice then ChernLattice.proj 1 0
else ChernLattice.proj (L.weierstrassP z) 1
```

A full-neighborhood transition identifies this with
`proj 1 (weierstrassP z)⁻¹`. The proof uses eventual nonvanishing from finite
meromorphic order and the accepted `proj_smul` theorem. This avoids the false
affine-at-pole evaluation (`proj 0 1` instead of the pole limit `proj 1 0`).

`RiemannSphere.lean` proves inversion is an involutive homeomorphism of
`OnePoint ℂ`. It does not assume a projectivization homeomorphism or analytic
manifold structure absent from the library.

## Main checked results

* **Global analysis/periodicity:** `weierstrassP_global_periodic`,
  `weierstrassP_global_pole_order`, `derivWeierstrassP_global_pole_order`,
  `invWeierstrassP_order`, `invWeierstrassP_analyticAt`,
  `derivWeierstrassP_eq_zero_of_two_mul_mem`, and
  `derivWeierstrassP_half_periods`.
* **Global extension:** `continuous_ellipticMap`, `ellipticMap_periodic`,
  `continuous_torusEllipticMap`, and `complexTorusCompactSpace`.
* **Normalized matrices:** `ellipticProjector_pole_transition`,
  `continuous_ellipticProjector`, `continuous_torusEllipticProjector`,
  `ellipticProjector_periodic`, `ellipticProjector_idem`,
  `ellipticProjector_star`, `ellipticProjector_trace`,
  `ellipticHamiltonian_sq`, `ellipticHamiltonian_mul_projector`, and
  `ellipticHamiltonian_mul_complement`.
* **Regular/open theory:** `weierstrassP_not_eventually_const`,
  `invWeierstrassP_not_eventually_const`, `exists_analytic_local_inverse`,
  `riemannInvHomeomorph`, `isOpenMap_ellipticMap`,
  `isOpenMap_torusEllipticMap`, `surjective_torusEllipticMap`, and
  `ellipticMap_surjective_on_plane`.
* **Fibers:** `ellipticMap_eq_infty_iff`,
  `torusEllipticMap_eq_infty_iff`, `ellipticMap_neg`, and
  `exists_two_distinct_preimages_of_not_halfPeriod_value`.

`EllipticCertificate.lean` packages the central conjunction as
`global_elliptic_topological_certificate`. Its printed axiom report is
exactly `[propext, Classical.choice, Quot.sound]`.

### Formal meaning versus ordinary interpretation

The normalized gap result consists of the formal matrix identities

```lean
ellipticHamiltonian L z ^ 2 = 1
ellipticHamiltonian L z * ellipticProjector L z = ellipticProjector L z
ellipticHamiltonian L z * ellipticComplement L z = -ellipticComplement L z
```

for every `z`. These certify selected energy `+1`, complementary energy `-1`,
and separation two of the normalized companion. They are not stated as a new
general spectral-library theorem and are not the elementary physical model's
`2 |d|` gap.

Similarly, `torusEllipticProjector` is a continuous matrix family on the actual
quotient. This report does not upgrade that type to a `ContMDiff` line-bundle
statement. The analytic scalar chart and local-inverse results are recorded
separately and must not be confused with a completed manifold certificate.

## Exact degree obstruction

The proved results give existence of preimages, openness, pole order two,
global evenness, and a lower bound of two distinct preimages whenever the
value is avoided at every half-period. They do not rule out further preimages.

A completion must prove, without adding it as a premise, an assertion such as:

> For every finite value `a`, the total positive meromorphic order of
> `weierstrassP - a` over one fundamental parallelogram is two, with the
> translated-cell/no-boundary-singularity conditions handled; equivalently,
> produce a regular value with exactly two preimages and establish the
> global oriented degree framework used to propagate that count.

The inspected active sources contain rectangle Cauchy–Goursat and circle
formulas, but no torus argument principle, rectangle winding/counting theorem,
or mapping-degree theorem that closes this statement. Meromorphic orders and
divisors alone do not supply its global sum. The D7 active-library audit
independently records the same missing degree framework. No custom `degree`
constant is introduced to disguise this gap.

The three finite half-period zeros are existence results only. Exhaustiveness,
simplicity, and the exact critical set remain unproved. The folded construction
is untouched.

## Reproduction and hashes

Run `bash verify.sh` from this member directory. It verifies the exact
Mathlib revision, rebuilds the unchanged accepted core and every new module
sequentially with `lean -j1`, prints axiom reports, and scans both source and
build logs for prohibited dependencies.

Last run: Lean 4.35.0, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`, exit `0`, with
`global_elliptic_certificate_status=PASS` and both scans passing. See
`.check/verify-output.log`, individual `*-build.log` files,
`.check/source-hashes.txt`, and `.check/dependency-hashes.txt`.

Current new source hashes:

```text
d85d2626391f7f3a380fb411f47bee9d27705f7c7da3ad359c89a68b28378aa3  EllipticGlobal.lean
d3b518fbe5da94af34dfe15a2862fe66fda9d3912c0174637b041341384d498d  ProjectorGlobal.lean
c9b8557646b8696ba7cbbe5441a1bbc4b72875200a8bc052559a6d425477da4f  EllipticTopology.lean
7d89a4d3f59d36df9566d8e2f81a2753e9bcc7189b4605c5b98bdf82bf012cea  RiemannSphere.lean
883d4f7c3074bec815f69900935ede34eb34892b4d60d37844f6314e1fdb001f  EllipticOpen.lean
6a14fcc2c0e6ba3fdf02744eb655c21fcd7000ff659199f053c05d7752a122b8  EllipticFibers.lean
848aefa4ef99c340fa5c0f0cd1e15a253a3dac2a599f954491e5f0341b541ad6  EllipticCertificate.lean
7ba346c452001d18bc9f3b1dccc6308e11b6d011f04d3c664696e99d6f2fa4fb  verify.sh
```

The accepted core remains at its accepted hash `98623b38…3f3546`; the used
Mathlib Weierstrass source hashes to
`9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff`.
No accepted artifact was edited. There are 67 new axiom reports: every
public theorem in the seven modules, plus the inversion-homeomorphism
structure. The independent D8 lane also reported clean rebuilds of the same
mathematical definitions/proofs before the last audit-only change; that change
solely added the remaining `#print axioms` commands.
