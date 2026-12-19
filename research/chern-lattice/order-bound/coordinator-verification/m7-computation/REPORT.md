# D6 — exact Weierstrass order guards and square-lattice adversary

## Outcome and hard scope boundary

**PASS for the local order guards and the literal square-lattice special case.**
This is not a proof of the global upper multiplicity bound, exact valency two,
or topological degree two.  No target fiber receives a global at-most-two count
from this lane.  In particular, a local order `= 1` or `≥ 2` is not a sum over
a fundamental cell.

The two Lean files use the configured genuine `PeriodPair.weierstrassP` and
`PeriodPair.derivWeierstrassP`, including the library's regularized `tsum`.
They introduce no degree premise, replacement lattice, replacement `wp`, custom
axiom, or numerical hypothesis.  The original accepted files were not edited.

## General all-`PeriodPair` results (`OrderGuards.lean`)

The following are checked for every `L : PeriodPair`.

* At a non-lattice point with nonzero derivative,
  `analyticOrderAt_weierstrassP_sub_eq_one` and
  `meromorphicOrderAt_weierstrassP_sub_eq_one` prove that the centered function
  `w ↦ L.weierstrassP w - L.weierstrassP z` has order exactly one.
* At a non-lattice point with zero derivative,
  `two_le_analyticOrderAt_weierstrassP_sub_of_deriv_eq_zero` and
  `two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero` prove the lower
  bound two.  The meromorphic statement stays in `WithTop ℤ`; it does not
  truncate a potentially infinite order to a natural number.
* `derivWeierstrassP_eq_zero_of_two_mul_mem` proves the half-period critical
  identity.  Consequently
  `two_le_meromorphicOrderAt_weierstrassP_sub_of_two_mul_mem` gives local zero
  order at least two at every finite half-period.
* `halfPeriod_value_isCubicRoot` uses the public active-library equation
  `PeriodPair.derivWeierstrassP_sq` to prove
  `4 * a^3 - L.g₂ * a - L.g₃ = 0` at every attained finite half-period value.
* `derivWeierstrassP_ne_zero_of_not_isCubicRoot` and
  `meromorphicOrderAt_weierstrassP_sub_const_eq_one` prove that if
  `4 * a^3 - L.g₂ * a - L.g₃ ≠ 0`, then every attained finite `a`-preimage is
  regular and the zero of `wp - a` there has meromorphic order exactly one.

These results leave the cardinality or total order of preimages in a cell
entirely unresolved.  They also do not prove order `≤ 2` at a critical point.

`squarePeriodPair` is literally `(ω₁,ω₂) = (1,I)`, constructed from
`Complex.basisOneI.linearIndependent`.  `squarePeriodPair_isZLattice` exposes
Mathlib's actual `IsZLattice ℝ squarePeriodPair.lattice` instance.

## Exact square-lattice results (`SquareLattice.lean`)

Multiplication by `I` is implemented as an equivalence of the literal square
lattice subtype.  Reindexing the defining Weierstrass sum proves

```lean
square_weierstrassP_mul_I (z : ℂ) :
  squarePeriodPair.weierstrassP (Complex.I * z) =
    -squarePeriodPair.weierstrassP z
```

The summand calculation includes the `l = 0` term and the field totalization;
it does not delete singular terms or substitute a variant series.  Two
corollaries and the invariant calculation are

```lean
square_weierstrassP_I_half :
  ℘(I/2) = -℘(1/2)
square_weierstrassP_diagonal_half :
  ℘((1+I)/2) = 0
square_g₃ : squarePeriodPair.g₃ = 0
```

For the diagonal half-period, the proof uses `I*z = z-1` and one genuine period
translation.  `square_g₃` then follows from the general half-period cubic-root
theorem.  These identities are special to the square lattice and are not
quantified over arbitrary period pairs.

## Exact and numerical adversarial script

`weierstrass_adversary.py` has two deliberately separated components.

1. Exact SymPy/rational arithmetic checks the single-summand rotation identity,
   two, three, and fourfold lattice rotations, and the diagonal coordinate
   identity.  It also certifies pole avoidance on the boundaries of three
   rational translates of a closed square cell: all four fixed edge coordinates
   are nonintegral.  Each such record has `zero_boundary_certificate = false`;
   avoiding poles does not avoid zeros of `wp-a` and proves no contour premise.
2. Direct finite truncations of the same series are evaluated on a square and a
   skew lattice at generic complex points, and at all three square finite
   half-periods.  At radius 80, the two generic period residuals are below
   `0.00024`, and the differential-relation residuals are below `0.0029`.
   The square axial half values print as approximately `±6.87514723926`; the
   diagonal value has magnitude approximately `7.72e-5`.  These decaying
   truncation residuals are not formal tail bounds.

The full JSON is `.check/weierstrass-adversary-output.json`.  All 41 exact
assertions/numerical diagnostics passed, with status
`CHECKS_PASSED_NON_THEOREM`.  No grid integration, contour winding computation,
or finite-sample fiber count is used.  Numerical nonvanishing never discharges
a Lean hypothesis, and no counterexample to the expected exact identities was
found.

## Reproduction, source identity, axioms, and phase preservation

Run `bash verify.sh` from this directory.  The final observed run exited `0`;
its complete receipt is `.check/verify-output.log` and status is in
`.check/verify-status.txt`.  The verifier checks Lean 4.35.0 and read-only
Mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`.  The active
Weierstrass source has SHA-256
`9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff`.

The exact sequential build commands were

```text
lean -j1 -o .check/OrderGuards.olean OrderGuards.lean
LEAN_PATH=$PWD/.check:$LEAN_PATH lean -j1 -o .check/SquareLattice.olean SquareLattice.lean
PYTHONDONTWRITEBYTECODE=1 python3 weierstrass_adversary.py
```

The two Lean commands exited `0`, with logs in
`.check/OrderGuards-build.log` and `.check/SquareLattice-build.log`.  Exactly
14 `#print axioms` reports were checked: every one is a subset of
`{propext, Classical.choice, Quot.sound}`.  The source scan passed for holes,
`native_decide`, custom axioms, and unsafe shortcuts.  No Mathlib rebuild or
installation occurs.  Python output was regenerated and byte-compared
successfully.

New source hashes:

```text
ada1d3b3b3ee4a0cc0343f8b8d60fe63369197aa7bb675eb91bf57691dd6d39f  OrderGuards.lean
b13e9223c2a85cc7854e4515629ae25c806c4d20cb2dab25d9ddc6cec69893a9  SquareLattice.lean
801e8e696c0773620f8a149196dfb8ce55047413ff643e21b4b00530bd5c27ce  weierstrass_adversary.py
8e703dd3eca44ad504cb2c4258b882859f5b7b8565c338b5ce3b62444096b9ef  verify.sh
```

Preservation is checked by phase.  `differential-final.sha256` and
`elliptic-alternative-final.sha256` pass.  Every entry in
`accepted-first-stage.sha256` passes except the already documented
project-facing replay-path change to `differential/verify.sh`; its current bytes
match `differential-final.sha256`.  The verifier excludes that one path only
from the old-manifest check and records the reason in `.check/phase-note.txt`.
It does not change the accepted manifest or any earlier artifact.

## Exact next obligation outside this lane

To obtain the requested global bound, one must still prove, for arbitrary `L`
and target `a`, that the sum of positive orders of `wp-a` over representatives
of `ℂ/L` is at most two (ideally exactly two), including half-period critical
fibers.  The regular/critical local guards and square special values here do
not supply that global analytic theorem.  Regularity's separate `dot_N_fderiv`
repair is also outside this D6 artifact; its original draft and failure log
were read but not edited.
