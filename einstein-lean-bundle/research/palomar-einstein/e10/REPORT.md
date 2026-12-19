# E10 conservation — coordinator recovery, conditional finite component layer

## Provenance and status

Member `m10` of `smxszekzx` ended without a submitted solution. No `REPORT.md`
was created for that member and no submission is fabricated here. This is a
separate coordinator recovery from the accepted historical E10 artifact, not an
acceptance verdict on `m10` and not proof that all fifteen directions were
completed by their assigned agents.

The historical Lean and independent exact-arithmetic script are copied
byte-identically:

- `PalomarEinstein/E10/Historical/Conservation.lean`, from
  `.ultramath/smxs5s3ep/m10/Conservation.lean`, SHA-256
  `a0da85b2b72eb27f1465a0899117f67128ed1927f17868994d7a4aa235763c53`.
- `scripts/check_linearized.py`, from the same accepted lane, SHA-256
  `27bbe77e347108aa39d880435726f860bfba772f245ed523b57d22394c58c369`.

The historical namespace remains `EinsteinSteps.Conservation`. A thin integrated
module exports the reviewed results under `PalomarEinstein.E10.Conservation`.
The dependency DAG is historical → public wrapper → {umbrella, controls → audit}.
There are no cross-lane imports and no claimed analytic E9-to-E10 instantiation.

## What is proved

At the finite real component level:

1. mixed second-Bianchi cyclic algebra at zero connection, from commuting mixed
   derivatives;
2. the supplied twice-contracted all-covariant differential-Bianchi hypotheses,
   yielding Ricci divergence equal to one-half scalar derivative;
3. conservation of the supplied Einstein + constant-Λ derivative expression,
   with an explicit inverse identity, symmetric inverse, both Riemann-pair
   antisymmetries and differential-Bianchi hypothesis;
4. the full Leibniz form, with independently supplied `du` and `dg` "covariant
   derivative" arrays and their explicit zero hypotheses;
5. conditional matter conservation from the differentiated field equation and
   `κ ≠ 0`;
6. the exact four-dimensional `(52) → (52a)` trace reduction and the separate
   arithmetic inference from supplied `(55)`/`(52a)` scalar equations.

`D e a b c d` means `(∇_e R)_abcd`, `u` is the inverse metric, `g` the covariant
metric. No signature-dependent contraction is used by these general algebraic
results. The state variables are supplied arrays, not hidden smooth fields.

## New compiled controls

`Controls.lean` imports the recovered public layer and checks its missing-input
boundaries:

- A two-dimensional direction-dependent array `D` satisfies both pair
  antisymmetries and the differential-Bianchi cyclic condition. With a symmetric
  but non-inverse raising matrix, the reduced Einstein divergence is `-1`, not 0.
  `inverse_metric_is_necessary` packages this with all the other non-inverse
  assumptions available. The fixture is coefficient algebra, not a new spacetime.
- A Fin 1 full-Leibniz fixture gives `-1/2` when the ordinary `dg*S` term is not
  discarded. Another gives `1/2` when an inverse-metric product/jet term is not
  discarded. The second includes the full scalar derivative, not just a local
  Riemann contraction.
- The source trace-reduction implication fails in Fin 2 with `A = 0`, `E = I`,
  `κ = 1`: the four-dimensional trace count is essential.
- A zero-coupling scalar fixture has both supplied `(55)`/`(52a)` premises but a
  nonzero matter residual, showing why `κ ≠ 0` cannot be omitted.

The initial controls development failed on diagonal-form, implicit-arity and
fixture-value errors. Those failed logs are retained separately. The successful
claims below concern only the corrected source and are never inferred from an
earlier `sorryAx` development log.

## Reproduction and verified checks

From `research/palomar-einstein/e10/`:

```bash
bash scripts/build_focused.sh
```

This rejects startup, with status 75, if two compilers are already active. It
preserves configured `LEAN_PATH`, adds only its own object directory, checks Lean
4.35.0 and mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`, compiles
five jobs serially with `lean -j1`, and verifies the numerical script. Each log
contains the exact command, source hash and actual status. `verify_artifacts.py`
requires current hash/axiom receipts, five nonempty objects, 17 unique audited
declarations, permitted axioms only, no forbidden constructs, and unchanged
accepted history. Its final marker is `E10_RECOVERY_GATE_PASS`.

The in-place gate `logs/FINAL_REVIEW.log` exited 0 with Lean 4.35.0, five
nonempty objects and 17 unique audited declarations using only the permitted
axioms. A separate source-only copy is independently rebuilt below; its exact
receipt is `logs/COLD_FINAL_REVIEW.log`. The numerical check runs
1,024 cyclic-Bianchi identities, all four Ricci-divergence/equal-half-scalar
components, and all four Einstein + constant-Λ components; it has 72 nonzero
normal-point `D` entries and 216 coordinate-dependent entries.

## Exact unproved remainder and source boundary

This does **not** construct a smooth metric/connection, derive the general
Riemann symmetries or differential-Bianchi theorem, extract the supplied `D`
from a metric, derive source equation (55), or prove coordinate covariance.
The accepted source's full three-dimensional/mixed-index expansions and
Hamiltonian/pseudotensor steps remain unproved. An E9-to-E10 adapter needs an
explicit lower-symmetry argument; E12 separately proves a Ricci-contraction
sign difference. No unconditional identification is introduced here.

Source anchors are retained from the accepted 1916/1917 audit: 1916 (52), (52a),
(55), (56), and the separate constant term in 1917 (13a). Source equation (55)
remains an input to the conditional scalar proposition. No physical
conservation-law generalization, full GR, full-corpus or externally certified
Palomar status is claimed.

`manifests/LAKE_ENTRY.proposed.toml` is a proposal to P1, not an assertion that
the root aggregate has incorporated this recovery. P1/P15 may integrate it only
after validating these exact current files. The abandoned member direction and
its lack of a submission remain part of the honest final report.
