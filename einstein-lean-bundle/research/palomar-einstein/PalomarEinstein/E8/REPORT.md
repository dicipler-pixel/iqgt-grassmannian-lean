# E8 — integrated finite tensor core, inverse metricity, polar fixture, and controls

## Outcome and honest scope

Integrated and strengthened the accepted E8 artifact under the **provisional local
Palomar-style working standard**. This is not an externally certified Palomar
artifact and not a claim of full GR. The production wrapper is
`PalomarEinstein.E8`. The frozen accepted source, local finite refinements, a new
inverse-metric calculus proof, the production wrapper, controls, and the final axiom
consumer were all compiled at their installed paths with Lean 4.35.0. A source-only
cold-copy lane rebuild also passed.

The accepted covariant metricity and componentwise Levi-Civita uniqueness results
are preserved. New proved results are:

1. metric/inverse contractions and covariant metricity with inverse hypotheses only
   at the selected point (while retaining symmetry of the metric function);
2. the genuine `fderiv` product/sum derivative of the inverse identity, and
   covariant constancy of the inverse metric under explicit differentiability,
   symmetry, torsion-freeness, metricity, and invertibility assumptions;
3. genuine Lean polar-coordinate bracket and metricity computations, replacing the
   previous Python-only fixture by formal proofs;
4. five kernel-checked negative controls for degeneracy, non-flatness, a missing
   half, wrong-index raising, and wrong sign.

The final local audit found **43 permitted axiom reports**, **29 declaration/source
links**, **12 current source hashes**, **8 successful execution receipts**, and
**7 nonempty `.olean` artifacts**. Every axiom set is contained in
`{propext, Classical.choice, Quot.sound}`. Final receipts are warning-free and
contain no `sorryAx`; sources contain no `sorry`, `admit`, `native_decide`, `unsafe`,
or custom `axiom` declaration. `E8.Controls` is not imported by the production
wrapper.

This remains a finite real-coordinate/genuine-local-calculus layer. It is not a
smooth-manifold tensor bundle, coordinate-covariance, curvature/Bianchi,
geodesic-variational, or Einstein field-equation proof.

## Ownership and DAG

Only this member directory and `PalomarEinstein/E8*` below
`research/palomar-einstein/` were edited. P1 owns the root Lakefile and aggregate;
no root configuration or earlier accepted artifact was changed by this lane.

```text
Mathlib finite sums/matrices/tactics/fderiv
  -> PalomarEinstein.E8.Historical.TensorCore (byte-identical accepted source)
       -> PalomarEinstein.E8.TensorCore
            -> PalomarEinstein.E8.Polar
       -> PalomarEinstein.E8.InverseMetric
  TensorCore + InverseMetric + Polar -> PalomarEinstein.E8
  Polar -> PalomarEinstein.E8.Controls (test only)
  E8 + Controls -> PalomarEinstein.E8.Audit (axiom/test consumer)
```

There are no inter-lane imports or cycles. `manifests/COVERAGE.tsv` gives 29 actual
declaration/module/anchor links, checked by `checks/audit_lane.py`.

## Input provenance

* Accepted source `.ultramath/smxs5s3ep/m8/Lean/TensorCore.lean`, copied
  byte-identically to `Historical/TensorCore.lean`, SHA-256
  `212999f3d8a1c3b606943cc279679b75d58c546f61dcdc06996e37f28914924a`.
* Accepted independent polar script, SHA-256
  `cb01d044a17a667c78c85ed137edc11d8b20972a6893e4a057971c580de03225`.
  The integrated script is derived from it, adds negative controls, and has its own
  current hash; it is not mislabeled byte-identical.
* Controlling 54-page Einstein 1916 original scan, SHA-256
  `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.
* CPAE vol. 6 Doc. 30 scholarly comparison, SHA-256
  `4eed2062fb0bd56bbaa0e333f5d6904454e1f6138b27be10267da912b079b395`.
* Accepted source-fidelity text and equation ledger were used as evidence and left
  untouched. The transcription is not presented as an unaltered facsimile.

`SOURCE_MAP.md` records the exact source anchors (pp. 778, 787, 791–799), variable
roles, hypotheses, and cross-lane comparison. Compilation alone is not claimed to
certify original glyph fidelity.

## Formal results

### Accepted core, preserved with meaningful public names

The historical `EinsteinSteps.E8` module defines `Coords n = Fin n → ℝ`, genuine
coordinate `fderiv`, first/second Christoffel brackets, covector and covariant
rank-two extensions, lowering, and the Einstein `(-,-,-,+)` flat fixture. Zero-based
`Fin 4` time index is `3`; general identities use arbitrary finite `Fin n` and need
no signature. The retained equations are (21), (23), (26), (27), (33), (36), and the
§12 covariant-metric identity.

Public wrapper aliases include `covariant_metric_eq_zero`,
`covariant_covector_curl`, `lowered_eq_christoffelFirst`,
`leviCivita_component_uniqueness`, `minkowski_signature`, `christoffelFirst_flat`,
`christoffel_flat`, and `minkowski_christoffel_flat`.

The uniqueness theorem explicitly requires metric symmetry, connection lower-index
symmetry, `covariant02 Γ g = 0`, and the left inverse identity
`∑ τ, h α τ * g τ ν = δ α ν`; it does not silently require differentiability or a
Lorentzian signature. The retained contraction/metricity theorems spell out any
additional inverse-symmetry requirement. As in the accepted source, `fderiv` is
zero where no derivative exists, so selected-value algebraic theorems do not assert
existence of derivatives.

### Local inverse/metricity refinements

`christoffel_mul_metric_at`, `christoffel_mul_metric_right_at`, and
`covariant_metric_eq_zero_at` require inverse data only at the selected point.
Metric symmetry remains a hypothesis about the function `g`, not just its value:
pointwise symmetry alone would not imply symmetry of its derivatives. This
precise weakening is what permits the polar fixture on its nondegenerate radial
domain without claiming an inverse at `r=0`.

### New inverse-metric covariant constancy

`covariant20 Γ h` is the explicit contravariant rank-two extension

$$D_\sigma h^{\mu\nu}
 + \sum_\tau \Gamma^\mu_{\tau\sigma}h^{\tau\nu}
 + \sum_\tau \Gamma^\nu_{\tau\sigma}h^{\mu\tau}.$$

`coordDeriv_inverse_contract` applies actual scalar `fderiv` product and finite-sum
rules to $HG=I$. It requires componentwise `DifferentiableAt` of `g` and `h` at `x`
and the inverse identity at every coordinate point. Its conclusion is

$$\sum_\tau\left((D_\sigma h_{\alpha\tau})g_{\tau\nu}
 +h_{\alpha\tau}D_\sigma g_{\tau\nu}\right)=0.$$

`covariant_inverse_eq_zero` adds symmetry of `g,h` and lower-subscript symmetry of
`Γ` at `x`, plus metric compatibility there. The opposite inverse identity is
obtained by transposition from the two symmetries, not by an unstated invertibility
axiom. A finite-matrix lemma then performs the inverse-jet elimination and gives
`covariant20 Γ h = 0`.

`christoffel_covariant_inverse_eq_zero` specializes this to the defined Christoffel
connection, using global metric/inverse symmetry and inversion, with componentwise
`DifferentiableAt g h` at the conclusion point. No continuity beyond those stated
component hypotheses, determinant formula, signature, positive-definiteness, or
smooth-manifold structure is assumed.

### Flat and polar fixtures

The accepted flat results prove all first/second brackets vanish for constant
metrics, including the exact 1916 diagonal `(-1,-1,-1,+1)` example.

For the positive-signature modern fixture
`g = diag(1,r²)`, `h = diag(1,(r²)⁻¹)`, the Lean proofs give

$$[01,1]=r,\qquad [11,0]=-r,\qquad [01,0]=0,$$
$$\{01,1\}=r^{-1}\quad (r\ne0),\qquad \{11,0\}=-r.$$

`polar_inverse` and `polar_covariant_metric_eq_zero` explicitly require `r ≠ 0`;
negative radii are not excluded by the Lean algebra. The SymPy cross-check uses the
smaller convenient domain `r > 0`. Metric symmetry and all eight covariant metric
components are covered by the general local theorem with genuine coordinate
`fderiv` calculations, not just numerical evaluation.

### Negative controls

| Declaration | Concrete falsification |
|---|---|
| `polar_zero_admits_no_inverse` | At zero radius no arbitrary `h` can satisfy the needed inverse identity at `(1,1)`. |
| `polar_first_nonzero` | `[11,0] = -1 ≠ 0` at unit radius, so the fixture is not disguised flatness. |
| `dropping_half_rejected` | At unit radius removing `1/2` gives `2` rather than the correct `1`. |
| `wrong_raising_rejected` | At `r=2`, raising with covariant `g` gives `8`, while inverse `h` gives `1/2`. |
| `wrong_sign_rejected` | At `r=2`, `{11,0}=-2`, not the sign-reversed `+2`. |

These are proved propositions, not expected-compiler-failure tests.

## Cross-reference and source-fidelity critique

E11's accepted `lower D` and `upper h D` have the same variable roles, derivative
order, factor, and raising contraction as E8 after the explicit identification
`D ρ μ ν = ∂_ρ g μ ν`. No inter-lane adapter is asserted without that jet premise.
E11's capital `einsteinConnection = -upper` remains distinct from the Christoffel
brace; E1's `(+---)` convention is not identified with this GR layer's
`(-,-,-,+)` example.

E9's curvature/index audit uses lower-lower-upper connection data; other coefficient
APIs using upper-first or different derivative slots require explicit permutation
and lower-symmetry hypotheses. No unconditional E8/E9/E10 adapter is supplied here.

Current Mathlib was searched before the finite abstraction was retained. It has
`CovariantDerivative.IsLeviCivitaConnection` and manifold uniqueness, but no bridge
from these coordinate arrays to that theorem is claimed. The Lean strengthenings
(the local hypotheses, inverse constancy, Koszul uniqueness wording, and polar
fixture) are not relabeled as verbatim Einstein source equations.

## Actual reproducible execution

Environment used for every final Lean command:

* Lean **4.35.0**, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`;
* `/opt/mathlib` resolved to `/opt/mathlib.4.35.0-56a005855ea1`, HEAD
  `56a005855ea17e0b0958f73ec801ae140b0a1679`;
* normal configured `LEAN_PATH`, with only the lane build path prepended;
* one `lean -j 1` process at a time, no `/opt` writes, dependency update, network
  mutation, or new toolchain installation.

From `research/palomar-einstein/`:

```bash
PalomarEinstein/E8/checks/build_lane.sh
python3 PalomarEinstein/E8/checks/audit_lane.py
```

`build_lane.sh` executes the seven direct `lean -j 1 -o <lane artifact> <source>`
commands in DAG order and then the exact SymPy script. Every log prints the expanded
command, Lean version, full mathlib HEAD, all seven Lean source hashes, elapsed time,
maximum RSS, and exit status. `09-local-audit.log` independently checks hashes,
forbidden constructs, warning-free receipts, axiom subsets, declaration rows, and
nonempty artifacts.

### Final-path receipts

| Log | Exit | Elapsed s | Maximum RSS KiB |
|---|---:|---:|---:|
| `01-historical.log` | 0 | 1.96 | 2,468,048 |
| `02-tensor-core.log` | 0 | 1.53 | 2,452,648 |
| `03-inverse-metric.log` | 0 | 1.66 | 2,574,364 |
| `04-polar.log` | 0 | 1.94 | 2,574,864 |
| `05-production-wrapper.log` | 0 | 1.99 | 2,535,484 |
| `06-controls.log` | 0 | 1.54 | 2,568,808 |
| `07-axioms.log` | 0 | 1.45 | 2,556,860 |
| `08-symbolic.log` | 0 | 0.69 | 56,568 |
| `09-local-audit.log` | 0 | — | — |

The earlier first final-path attempt stalled in the first import for 180 seconds
while the VM had heavy aggregate load and was killed before producing an artifact or
status. Its receipt is preserved as `logs/attempts/01-historical.interrupted-180s.log`
and is **not** counted as a pass. One sequential retry after the other compiles had
finished completed all final-path commands in about 13 seconds. No repeated
short-timeout compile campaign was used.

### Source-only cold-copy lane gate

A new member-local `cold/` directory was populated only with the final E8 sources,
scripts, and manifests, with no `.olean` files or prior logs. The same build and
audit both exited zero. All eight cold elapsed/RSS receipts and `09-local-audit.log`
are retained under `logs/cold/`; cold maximum RSS was 2,529,308 KiB. This is a
**lane-only cold-copy rebuild**, not a claim of a whole-repository clean clone.

**Root Lake status:** board finding `f54` supplies P1 with the exact modules and DAG.
These direct and cold lane receipts do not by themselves assert that P1 has added
E8 to the root aggregate or that a root Lake build including E8 has passed. Any
such result must be read from P1's actual root receipts before being added here.

## Exact remaining gaps

Not proved in this lane: the transformation/covariance law of the connection, an
arbitrary-dimensional smooth-manifold tensor semantics or bridge to Mathlib's
manifold Levi-Civita API, normal-coordinate existence, curvature/Bianchi and Einstein
conservation equations, general contravariant/mixed tensor calculus beyond
`covariant20`, geodesic existence/variation, physical causal regularity, and the
Einstein field equations. The general inverse-jet theorem deliberately keeps its
stated global inverse premise rather than claiming a not-yet-written open-germ
variant. Corpus coverage outside the listed E8 source anchors is untouched.
