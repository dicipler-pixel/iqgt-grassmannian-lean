# Global Chern-lattice extension: active library audit and checked probes

## Outcome

The installed Mathlib does **not** have the old blocker "there is no Weierstrass
`wp`". It has the actual convergent lattice-series definition, global lattice
periodicity, analyticity away from the lattice, meromorphicity, the double-pole
order, and the elliptic differential equation.

This directory adds three source-checked developments:

1. `EllipticLibraryProbe.lean` proves global periodicity, the half-period
   critical-point argument, the triple-pole order of `wp'`, and analyticity and
   exact order two of the reciprocal target coordinate at every lattice pole.
2. `OnePointEllipticProbe.lean` defines a genuine map to `OnePoint ℂ`, assigning
   infinity at lattice points, and proves it is globally continuous and globally
   lattice-periodic, including at the poles.
3. `DegreeLibraryProbe.lean` records the active signatures and axiom dependencies
   of the available covering, winding, sphere, homotopy, differential-form, and
   Jacobian ingredients. It makes no new mathematical claim.

These are substantive elliptic global results. They are **not** a proof of
valency/degree two, a manifold-smooth normalized-projector certificate, or a
Chern-number theorem. The active library has no ready-made general manifold
mapping-degree framework, regular-value degree theorem, Poincare--Hopf,
manifold de Rham integration/Stokes, or Chern-class construction in the sources
inspected. In particular, the unique regular north preimage of the elementary
model is not, by itself, a formal degree argument.

## Environment and provenance

Actual checks used:

```
Lean (version 4.35.0, x86_64-unknown-linux-gnu,
 commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
Mathlib HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679
```

The revision was read without changing Git configuration by

```
git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD
```

The `/opt/nucleus/docs` index describes an older Lean 4.27.0 / Mathlib
`a3a10db...` snapshot. It was used only for navigation. All signatures below
were checked against `/opt/mathlib/Mathlib` and the active Lean compiler.

No accepted artifact, other campaign, system directory, or external service was
modified. All work is confined to this member directory.

## 1. Actual Weierstrass material in the active library

Source: `Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean`.
Its active-source SHA-256 is
`9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff`.

The important declarations are genuine definitions/theorems, not assumptions:

```lean
PeriodPair.weierstrassP (L : PeriodPair) (z : ℂ) : ℂ
-- ∑' l : L.lattice, (1 / (z - l) ^ 2 - 1 / l ^ 2)

PeriodPair.weierstrassP_add_coe
  (L : PeriodPair) (z : ℂ) (l : L.lattice) :
  L.weierstrassP (z + l) = L.weierstrassP z

PeriodPair.periodic_weierstrassP
  (L : PeriodPair) (l : L.lattice) :
  Function.Periodic L.weierstrassP l

PeriodPair.analyticOnNhd_weierstrassP :
  AnalyticOnNhd ℂ L.weierstrassP L.latticeᶜ

PeriodPair.meromorphic_weierstrassP :
  Meromorphic L.weierstrassP

PeriodPair.order_weierstrassP
  (L : PeriodPair) (z : ℂ) (hz : z ∈ L.lattice) :
  meromorphicOrderAt L.weierstrassP z = -2

PeriodPair.derivWeierstrassP_add_coe
  (L : PeriodPair) (z : ℂ) (l : L.lattice) :
  L.derivWeierstrassP (z + l) = L.derivWeierstrassP z

PeriodPair.derivWeierstrassP_neg
  (L : PeriodPair) (z : ℂ) :
  L.derivWeierstrassP (-z) = -L.derivWeierstrassP z

PeriodPair.deriv_weierstrassP :
  deriv L.weierstrassP = L.derivWeierstrassP

PeriodPair.derivWeierstrassP_sq (z : ℂ) (hz : z ∉ L.lattice) :
  L.derivWeierstrassP z ^ 2 =
    4 * L.weierstrassP z ^ 3 - L.g₂ * L.weierstrassP z - L.g₃
```

### Critical junk-value warning

The library intentionally assigns `wp` a junk finite value at lattice points:

```lean
PeriodPair.weierstrassP_zero : L.weierstrassP 0 = 0
PeriodPair.weierstrassP_coe (l : L.lattice) : L.weierstrassP l = 0
PeriodPair.not_continuousAt_weierstrassP ...
```

Consequently `affineH (L.weierstrassP z)` is periodic but is not the accepted
smooth pole-chart Hamiltonian and has the wrong value at a lattice pole.
Periodicity of such an expression would be a misleading certificate. The new
one-point extension below assigns infinity instead.

## 2. New checked elliptic declarations

### 2.1 Periodicity, critical half-periods, and reciprocal pole chart

`EllipticLibraryProbe.lean` proves the following exact public theorem types.

```lean
theorem weierstrassP_add_lattice
  (L : PeriodPair) (z l : ℂ) (hl : l ∈ L.lattice) :
  L.weierstrassP (z + l) = L.weierstrassP z

theorem derivWeierstrassP_halfPeriod
  (L : PeriodPair) {a : ℂ} (ha : 2 * a ∈ L.lattice) :
  L.derivWeierstrassP a = 0

theorem meromorphicOrderAt_derivWeierstrassP
  (L : PeriodPair) {z : ℂ} (hz : z ∈ L.lattice) :
  meromorphicOrderAt L.derivWeierstrassP z = -3

theorem meromorphicOrderAt_inv_weierstrassP
  (L : PeriodPair) {z : ℂ} (hz : z ∈ L.lattice) :
  meromorphicOrderAt (L.weierstrassP)⁻¹ z = 2

theorem analyticAt_inv_weierstrassP
  (L : PeriodPair) {z : ℂ} (hz : z ∈ L.lattice) :
  AnalyticAt ℂ (L.weierstrassP)⁻¹ z

theorem inv_weierstrassP_add_lattice
  (L : PeriodPair) (z l : ℂ) (hl : l ∈ L.lattice) :
  (L.weierstrassP (z + l))⁻¹ = (L.weierstrassP z)⁻¹
```

The half-period proof is just oddness and periodicity. It uses no valency
assumption. The reciprocal analyticity proof uses
`AnalyticAt.of_meromorphicOrderAt_pos`, with value zero supplied by the scalar
function's junk value at the pole and positivity supplied by order two. The
reciprocal coordinate is therefore a genuine removable analytic target chart,
not an arbitrary extension.

All six `#print axioms` reports contain exactly
`[propext, Classical.choice, Quot.sound]`.

### 2.2 A continuous global map to the one-point compactification

`OnePointEllipticProbe.lean` defines:

```lean
noncomputable def weierstrassPOnePoint
  (L : PeriodPair) (z : ℂ) : OnePoint ℂ := by
  classical
  exact if z ∈ L.lattice then ∞ else (L.weierstrassP z : OnePoint ℂ)
```

It proves:

```lean
theorem tendsto_coe_weierstrassP_infty
  (L : PeriodPair) {z : ℂ} (hz : z ∈ L.lattice) :
  Tendsto (fun w => (L.weierstrassP w : OnePoint ℂ)) (𝓝[≠] z) (𝓝 ∞)

theorem continuousAt_weierstrassPOnePoint_of_mem
  (L : PeriodPair) {z : ℂ} (hz : z ∈ L.lattice) :
  ContinuousAt (weierstrassPOnePoint L) z

theorem continuousAt_weierstrassPOnePoint_of_notMem
  (L : PeriodPair) {z : ℂ} (hz : z ∉ L.lattice) :
  ContinuousAt (weierstrassPOnePoint L) z

theorem continuous_weierstrassPOnePoint (L : PeriodPair) :
  Continuous (weierstrassPOnePoint L)

theorem weierstrassPOnePoint_add_lattice
  (L : PeriodPair) (z l : ℂ) (hl : l ∈ L.lattice) :
  weierstrassPOnePoint L (z + l) = weierstrassPOnePoint L z
```

At a lattice pole, `order_weierstrassP` gives the punctured cobounded limit.
`Metric.cobounded_eq_cocompact` and `Filter.coclosedCompact_eq_cocompact` connect
this with `OnePoint.tendsto_coe_infty`. Punctured lattice discreteness identifies
the piecewise extension with the coerced scalar function near the pole. Away
from the lattice, continuity follows from the library's analyticity theorem.

All five public theorem reports contain exactly the three standard axioms.

**Source fidelity:** this is a topological one-point-compactification model of
`wp`. It is not yet the explicit normalized matrix projector from the accepted
certificate. Nor is it a proof that `OnePoint ℂ` carries the desired complex
manifold structure. It does, however, establish genuine global elliptic
continuity and periodicity with no pole exception.

## 3. What is still needed for full elliptic valency/degree two

The new results supply these local/global inputs:

- actual lattice-series `wp` and global period invariance;
- a continuous periodic extension to infinity;
- double-pole order `-2` and triple-pole order `-3` for the derivative;
- reciprocal target-chart analyticity with order `2`;
- vanishing of `wp'` at every half-period.

They do not prove that there are no other critical points, that the three
non-lattice half-period zeros are simple, or that a generic value has exactly
two preimages. The ordinary proof needs the global zero-minus-pole count on a
period parallelogram (or an independently proved replacement). Active searches
found local meromorphic order/divisor APIs and Jensen formulas on disks, but no
ready-made global argument-principle theorem summing orders over a period cell.

Thus the exact remaining analytic gap is the global order count, followed by a
justified branched-cover or signed-degree interpretation. The local pole order
alone does not establish valency two. Describing this as "degree two from the
double pole" would silently assume the missing global count.

The topological one-point extension also does not by itself supply manifold
smoothness of the accepted normalized projectors. That still requires the
explicit finite/infinite stereographic charts and their matrix normalization.

## 4. Sphere, projective-line, and bundle infrastructure

### Available

- `Geometry/Manifold/Instances/Sphere.lean` has genuine stereographic manifold
  charts and smooth sphere instances. The checked signature is

  ```lean
  stereographic (hv : ‖v‖ = 1) :
    OpenPartialHomeomorph (Metric.sphere 0 1) (ℝ ∙ v)ᗮ
  ```

- `Topology/Compactification/OnePoint/Sphere.lean` proves

  ```lean
  onePointEquivSphereOfFinrankEq
    (h : finrank ℝ V + 1 = Fintype.card ι) :
    OnePoint V ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ ι) 1
  ```

- There are general topological vector bundles, pullbacks, and smooth sections.

### Limitations relevant to this task

- `OnePoint.equivProjectivization` is only an `Equiv`. Its source explicitly
  leaves a homeomorphism upgrade as a TODO. Active searches found no charted
  complex-manifold instance on `OnePoint ℂ` or the projectivization and no ready
  Riemann-sphere elliptic-map declaration.
- The abstract one-point/sphere homeomorphism chooses an arbitrary continuous
  linear equivalence. Composing with it does not prove equality with the
  accepted stereographic formula or projector sign convention.
- No Chern-class, first-Chern-class, or tautological-line-bundle degree API was
  found. General bundle existence is not a Chern-number theorem.

## 5. Degree, winding, homology, and integration audit

### Covering maps

The active checking log verifies:

```lean
IsCoveringMapOn.of_isLocalHomeomorphOn
  [T2Space E] [T2Space X] [CompactSpace E]
  (hf : Continuous f)
  (h : IsLocalHomeomorphOn f (f ⁻¹' s)) :
  IsCoveringMapOn f s
```

This can package a proved inverse-function/local-homeomorphism argument on a
set of regular values. It does not supply signed local degrees, handle branch
points, or prove global degree from one regular fiber. The covering source does
not contain a cardinal-valued covering-degree theorem.

### Circle winding

The active circle library proves:

```lean
AddCircle.windingNumberIso (x : AddCircle p) :
  FundamentalGroup (AddCircle p) x ≃* Multiplicative ℤ

AddCircle.windingNumber_eq_div
  (γ : Path x x) (f : C(I, ℝ))
  (hf : (↑) ∘ f = γ) :
  (AddCircle.windingNumber (.of (.mk γ)) : ℝ) = (f 1 - f 0) / p

AddCircle.windingNumber_zsmulLoop (x : ℝ) (n : ℤ) :
  AddCircle.windingNumber (.of (.mk (AddCircle.zsmulLoop p x n))) = n
```

This is useful for a genuinely constructed clutching/winding proof. It is not a
sphere-to-sphere degree theorem, and no such reduction was found ready-made.

### Homotopy and homology

`Topology/Homotopy/HomotopyGroup.lean` defines general homotopy groups but lists
`π_n(S^n) = ℤ` among its TODOs. The singular-homology modules provide basic
functoriality, homotopy invariance, and an `H₀` result, not the required sphere
or torus computations. A `HomotopyGroup.Pi` wrapper around the normalized map
would therefore rename the problem, not solve it.

### Jacobian change of variables

The checked exact signature is:

```lean
MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul
  (μ : Measure E) [μ.IsAddHaarMeasure]
  (hs : MeasurableSet s)
  (hf' : ∀ x ∈ s, HasFDerivWithinAt f (f' x) s x)
  (hf : Set.InjOn f s) (g : E → F) :
  ∫ x in f '' s, g x ∂μ =
    ∫ x in s, |(f' x).det| • g (f x) ∂μ
```

This is usable for explicit injective chart calculations. It requires `InjOn`
and uses the **absolute** determinant. It supplies neither global covering
multiplicity nor oriented degree by itself. A solid-angle route must partition
into justified charts, control overlaps/boundaries, and prove the orientation
signs rather than citing this as a degree theorem.

### Differential forms and Poincare--Hopf

`Analysis/Calculus/DifferentialForm/Basic.lean` defines exterior derivatives on
normed spaces and explicitly says manifold forms are "not defined yet".
`Geometry/Manifold/PartitionOfUnity.lean` still lists a framework for manifold
integration of differential forms as a TODO. No Poincare--Hopf/index theorem or
manifold Stokes/de Rham degree result was found. These routes cannot be invoked
as existing library lemmas.

All positive declarations reported by `DegreeLibraryProbe.lean` also print only
the three standard axioms. The negative statements in this report are source
inventory results, not fabricated Lean propositions asserting nonexistence.

## 6. Formal-versus-ordinary completion matrix

| Claim | Status established in this directory |
|---|---|
| Actual `wp` defined by a convergent lattice series | Existing Mathlib definition and summation theorem |
| Global `wp(z+l)=wp(z)` for every lattice vector | Genuine Lean theorem |
| Continuous value infinity at every lattice pole | Genuine Lean theorem for the new one-point extension |
| Global periodicity of the continuous one-point extension | Genuine Lean theorem |
| Reciprocal target coordinate analytic and of order two at each pole | Genuine Lean theorem |
| `wp'` vanishes at each half-period | Genuine Lean theorem |
| `wp'` has pole order three | Genuine Lean theorem |
| Explicit normalized sphere/matrix projector smooth in both charts | Not established here |
| Exactly four critical points, each local multiplicity two | Not established here |
| Generic valency/degree two | Not established here |
| Elliptic Chern number `-2s` | Not established here |
| Full analytic/topological elliptic construction | **(c) not established in this build** |
| Elementary torus global periodic projectors | Belongs to the separate periodic-model development; not proved in these files |
| Elementary degree one | Not proved by the library audit; no unsupported claim |
| General regular-value degree/Chern framework available | Not found in this Mathlib source revision |

The middle two elliptic gaps should not be hidden by the successful periodicity
and pole-chart results. Conversely, the periodicity/pole results must not be
incorrectly reported as the old "no `wp` exists" obstruction.

## 7. Reproduction and identities

Run serially in this directory:

```sh
bash verify_library.sh 2>&1 | tee verify_library.log
```

The script checks Lean and the exact Mathlib revision, invokes one `lean -j1`
process at a time for each of the three files, records source hashes and logs,
and scans for prohibited holes/custom axioms. No Mathlib rebuild is requested.

Current source identities:

```
32f5d6f8e4a7c3e99ff178f1f76aa706c7876fe821eb22519f6aa2692da8ea2b  EllipticLibraryProbe.lean
822ae1309bdfc1abdf790233411af62bf6b8b7f0ef0a52fb4f0562ab78b7fd82  OnePointEllipticProbe.lean
e577acd495539ce4ca5347a9011957faa0042f95b0c0dfd8cc0c92780f79752f  DegreeLibraryProbe.lean
```

The corresponding `.log` files contain actual compiler status and all `#print
axioms` output. The verifier hash is recorded in `verify_library.sha256` after
its final run.
