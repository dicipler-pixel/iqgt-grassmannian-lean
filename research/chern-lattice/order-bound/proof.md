# Focused Weierstrass order count and Regularity certificate

**Status:** **PROVED #3.** The argument was checked by: **lean, model.** The
ledger gate records the full six-module rebuild, independent source-fidelity
reading, and m8's independent reconstruction and review. The scoped claim is
the finite-target Weierstrass upper multiplicity bound and the unchanged
corrected `dot_N_fderiv` helper. A manifold-degree/Chern bridge is separately
open; alternative contour averaging and critical topological proofs were not
completed and are not dependencies.

## Main theorem

For every `L : PeriodPair`, finite `a : ℂ`, and finite set `s` of regular plane
representatives with `wp z = a`, quotient-independence
`(z : ComplexTorus L) = (w : ComplexTorus L) → z = w`, the genuine multiplicity
sum satisfies

```lean
ChernLattice.OrderBound.sum_zeroMultiplicity_le_two :
  ∑ z ∈ s, zeroMultiplicity L a z ≤ 2
```

The stronger `exists_exact_zeroMultiplicity_count` constructs a finite
representative system of the entire quotient fiber, with no duplicate classes,
whose `zeroMultiplicity` sum is exactly two. Its exhaustiveness covers every
non-lattice plane preimage. This covers both two-simple-root fibers and the
folded singleton of multiplicity two. The complete exact signatures are in
`valency/WeierstrassOrderCount.lean` and `valency/WeierstrassExactCount.lean`.

## Proof mechanism

1. On the connected lattice complement, differentiate the genuine cubic
   relation. Vanishing-product uniqueness yields
   $wp''=6wp^2-g_2/2$, not merely a claim in a punctured neighborhood of a
   noncritical point.
2. Local uniqueness for the second-order ODE is proved by restricting the
   trajectory $(f,f')$ to real time and using the analytic isolated-zero
   theorem. Equal value and derivative identify Weierstrass translates first
   locally, then on the connected complement of both translated pole lattices.
3. At a translated pole, one translate has genuine meromorphic order $-2$.
   The other is analytic if the point difference is not a period. The punctured
   equality contradicts that, yielding the plus/minus quotient-fiber
   classification with no scalar value at a pole.
4. Order at least three supplies value, first-derivative and second-derivative
   data of a constant ODE solution. Local constancy follows and conflicts with
   nonconstancy of genuine Weierstrass. Zero derivative then implies a
   half-period; each zero has genuine `WithTop ℤ` order one or two before its
   natural-valued multiplicity is evaluated.
5. In a finite represented fiber, a critical point collapses all classes to its
   half-period class with weight two. Otherwise plus/minus bounds the number of
   classes by two and all weights are one. Used only to choose a first finite
   preimage, existing surjectivity then upgrades this to the exhaustive exact
   count in the singleton-double and two-simple cases.

## Tangency helper and supporting artifacts

The earlier correction to `dot_N_fderiv` remains accepted and unchanged in
`differential/` and `verified-phase1/`. Its 21-report verifier compares the
correct derivative of the actual normalized squared norm and forms the
continuous-linear-map equality before evaluating at an arbitrary vector.

All other modules are explicitly scoped in `PHASE-02-VALENCY.md`: local cubic
regularity; exact square/regular order guards together with 41 non-theorem
numerical diagnostics; 23 unconditional order/cell reports and two explicitly
conditional divisor-count reports; regular-only topological fibers; and
partial disk argument-principle/local-integrability infrastructure. Only m1's
genuine ODE/meromorphic order route is required for the requested all-finite-
targets global upper and exact count.

## Verification

The six main modules independently compiled with `lean -j1 -o`; all 15 axiom
reports are exactly `propext`, `Classical.choice`, and `Quot.sound`. Source
and build scans pass. The fresh coordinator relative-path-only verifier has
hash `fcca89bdafb6cdec24861ee139a83b681501211cbc373753233c5b31b1f85bc0`;
all proof-source hashes are byte-identical to the member hashes recorded in
`valency/MEMBER-SHA256SUMS`. Its raw receipt is
`valency/coordinator-verify.log`. Regularity retains source hash
`34f9df3282ddf4af9fb6acbb72bba6fff5a0198985b5988b674f074a76676f37`.

The independent m8 audit is in `audit/valency/`, `audit/valency/exact/`, and
`audit/differential/`. The coordinator replayed all narrower accepted
packages and both partial routes, with records under `coordinator-verification/`
or their own `coordinator-verify.log`. No earlier mathematical source was
rewritten. No degree or Chern theorem is inferred from raw cardinality or from
this order count; see `OPEN-DEGREE-BRIDGE.md`.

The exact gate text and status are in `checks/gate.txt` and
`checks/ledger-status.txt`. The append-only ledger itself is `ledger.md`.
