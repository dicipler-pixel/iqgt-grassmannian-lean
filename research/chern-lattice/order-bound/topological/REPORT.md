# Topological regular-value certificate (supporting, not the all-values solution)

## Outcome and exact limitation

This lane proves an alternative **regular-value** exact fiber theorem for the
actual accepted Weierstrass quotient map:

- `natCard_torusEllipticMap_good_eq_two`: for every `PeriodPair L` and every
  finite `a ∈ goodComplex L`, the actual torus fiber above `(a : OnePoint ℂ)`
  has `Nat.card = 2`.
- `goodFiberEquivFinTwo`: that fiber is explicitly equivalent to `Fin 2`.

Here `goodComplex L` is the complement of the roots of the genuine cubic
`4 X^3 - L.g₂ X - L.g₃`. **Cubic-root (branch/critical) fibers are outside this
lane's conclusion.** No all-values upper count, manifold mapping-degree, Chern
class, or elementary degree-one claim is made here. m1's separate
`WeierstrassExactCount.lean` addresses the all-values problem and is not
replaced by this restricted report. m4's independently accepted differential
repair is also untouched.

## Checked ingredients

1. `LocalNormalForm.lean`: analytic order `n > 0` at a point gives an analytic
   local change of coordinate `Φ` and nonzero `c` with `f z = c * Φ z^n`, then
   precisely `n` solutions in a fixed source neighborhood for every sufficiently
   small nonzero target. The strengthened theorem accepts a source neighborhood
   `T` and proves both `S ⊆ T` and exhaustiveness of the root Finset.
2. `FiniteCovering.lean`: on a compact source, covering-fiber `Nat.card` is
   locally constant and thus constant on a preconnected selected target.
3. `TorusRegular.lean`: the accepted genuine `torusEllipticMap L` is a covering
   over `goodValues L`, using the actual differential equation and analytic
   inverse function theorem. The target is connected because a finite root set
   has connected complement in `ℂ`.
4. `BaseTwo.lean`: applies order two to the actual analytic pole chart
   `(L.weierstrassP z)⁻¹`. Compactness excludes any preimage outside a single
   quotient pole chart. A good inverse-chart parameter supplied through the
   accepted `riemannInvFinite` gives one actual quotient fiber of cardinality 2.
5. `GoodValency.lean`: propagates that base value to every regular value and
   packages the exact fiber equivalence.

Critical-order notation is not naturalized: `analyticOrderAt` remains in `ℕ∞`
in the local theorem. The separate accepted inverse-pole order in `WithTop ℤ`
is converted to analytic order only by the explicit proof
`analyticOrderAt_invWeierstrassP_zero`; no hidden local-zero/infinite-order
assumption is introduced.

## Formal gate and receipts

Toolchain checked: Lean 4.35.0 and the exact Mathlib revision below,
with inherited `LEAN_PATH` prefixed only by this lane's `.check` and the
accepted elliptic `.check` inputs.

Exact full revision used: `56a005855ea17e0b0958f73ec801ae140b0a1679`.

Run `bash verify.sh` from this directory. It checks the revision and Lean
version, then sequentially runs one `lean -j1 -o .check/MODULE.olean MODULE.lean`
command per module, in dependency order. No parallel Lean process is launched,
no Mathlib file is changed or rebuilt, and only this lane is written.

Final recorded run: `verify-output.log`, exit status **0**, ending
`TOPOLOGICAL_REGULAR_CERTIFICATE_STATUS=PASS`. At invocation there was one
other Lean job (`dev/PeriodicCell.lean`), so this run itself added only the
second permitted process, one at a time.

There are 33 public axiom reports in the five `.check/*-build.log` files. Every
one is exactly `[propext, Classical.choice, Quot.sound]`; scans found neither
`error:` nor `sorryAx`. Source scan rejects `sorry`, `admit`, `native_decide`,
custom `axiom`, and `unsafe` declarations in the accepted five modules.
Probe files and earlier iterative logs are **not accepted modules**.

The source hashes, including the unchanged accepted elliptic dependency files
and genuine Mathlib Weierstrass source, are in `.check/source-hashes.txt`.
No earlier first-stage proof/report artifact was edited.

## What was not done

This lane did not finish its alternative critical-fiber perturbation argument
and therefore does not submit a global all-value valency proof. Any use of
`natCard_torusEllipticMap_good_eq_two` at a cubic root is a type/hypothesis
error by design: callers must provide `a ∈ goodComplex L`.
