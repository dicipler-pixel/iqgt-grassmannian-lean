# Order-bound independent audit summary

## Outcome at the audited phase

Both requested implementations have independently rebuilt with Lean 4.35.0,
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, and only the permitted
axioms.

1. **Global Weierstrass upper count, upgraded to exact finite-fiber count.**
   The m1 ODE-based candidate proves the finite upper theorem
   `sum_zeroMultiplicity_le_two` for arbitrary quotient-independent finite
   fiber representatives. Its newer wrapper
   `exists_exact_zeroMultiplicity_count` produces an exhaustive,
   duplicate-free finite representative system for every `PeriodPair` and
   every finite target, with total genuine zero multiplicity exactly two.
   Regular targets have two simple quotient preimages; folded attained
   half-periods have one double preimage. The accepted infinity pole is the
   separate one-point order-two case. The actual lattice-series
   `PeriodPair.weierstrassP` is used throughout, with no discarded `WithTop ℤ`
   top case and no evaluation of the scalar pole junk value.

   See [the upper-count report](valency/REPORT.md) and, controlling for the
   latest scope, [the exact-count addendum](valency/exact/REPORT.md). Frozen
   source hashes, full signatures, axiom output, exact serial commands,
   timestamps, and raw logs are under [valency/check](valency/check/) and
   [valency/exact/check](valency/exact/check/).

   The exact count is not being relabelled as a manifold mapping-degree or
   Chern-class theorem. The old contour argument principle remains
   unnecessary for this proof route. The report's earlier upper-only boundary
   is intentionally retained as phase history and explicitly superseded by
   the exact addendum.

2. **Regularity tangency repair.** Candidate SHA-256
   `34f9df3282ddf4af9fb6acbb72bba6fff5a0198985b5988b674f074a76676f37`
   rebuilds with the exact public theorem
   `dot (N p) (fderiv ℝ N p v) = 0` for all `p,v : ℝ × ℝ`. The proof first
   identifies the same norm-square function for `HasFDerivAt.unique`, forms
   equality of continuous linear maps, evaluates at arbitrary `v`, explicitly
   reduces the zero map, and divides the doubled identity by two. Raw,
   fderiv-decomposition, normalized-triple, and conditional nonvanishing
   statements also print only permitted axioms.

   See [the differential audit](differential/REPORT.md), its independent
   [AuditDifferential.lean](differential/AuditDifferential.lean), and its raw
   [check receipts](differential/check/). The original unaccepted draft stays
   unchanged at SHA-256 `5919f20ad194f6aa77b5c98251ade0297111e43eac198397f2c14318013ed66d`.
   The corrected candidate has not been used to overwrite first-stage history.

## Preservation and integration boundary

The later `differential-final` and `elliptic-alternative-final` manifests were
rechecked and every entry remains `OK`. The older first-stage manifest has only
the already documented differential verifier-path mismatch; every theorem
source/report there retains its original hash, and the revised verifier matches
the later phase manifest. See [preservation/REPORT.md](preservation/REPORT.md)
and the raw logs in that directory. The historical statement remains exactly
six accepted first-stage reports, with the old degree-focused and auditor lanes
stopped without submission; this new audit does not rewrite that history.

All new compiler checks were serial `lean -j1` runs against the configured
inherited `LEAN_PATH`, never a Mathlib rebuild. No GitHub operation, external
publication, installation, or `/opt` modification occurred. The proof and
helper candidates listed here are **independently audited**, not silently
coordinator-integrated; any subsequent source change requires rechecking its
hash before using these verdicts.
