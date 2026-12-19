# Working notes — order-bound and tangency phase

1. Scope is the finite-target quotient-fiber count in `problem.md`, plus the
   separately accepted corrected tangency helper. No coordinate-leaf count,
   unique-infinity-fiber fact, or merely regular critical lower bound was
   allowed to pass as the global multiplicity proof.

2. Regularity is accepted in its existing corrected source and preserved copy.
   `PHASE-01-TANGENCY.md`, `differential/`, and `verified-phase1/` document the
   unchanged theorem statement, actual normalized-norm derivative,
   `HasFDerivAt.unique`, 21 permitted axiom reports and original failed draft.
   Current hashes are `34f9df…676f37`, `f0a9b7…1d9a398`, and
   `25270d…d664d214` for the candidate, audit and verifier respectively, with
   `verified-phase1` byte-identical.

3. The primary solution is in `valency/`, accepted from m1 and independently
   replayed by the coordinator. It proves
   `sum_zeroMultiplicity_le_two` exactly in the form requested, and the stronger
   `exists_exact_zeroMultiplicity_count` with an exhaustive, quotient-distinct
   finite representative set of total multiplicity two for every period pair
   and finite target.

4. Mathematical reading of the primary argument:
   * differentiate the genuine cubic identity on the connected lattice
     complement to obtain `℘'' = 6℘² - g₂/2`, without cancelling the derivative
     at an unknown critical point;
   * apply genuine real-time ODE uniqueness to `(f,f')`, then analytic isolated
     zeros, to identify local solutions with equal value and derivative;
   * identify Weierstrass translates globally on their common regular domain.
     If the translation were not by a period, its translated pole has genuine
     meromorphic order `-2` while the other translate is analytic there;
   * derivative squares and evenness therefore reduce each fiber modulo the
     period lattice to `z` or `-z`;
   * an order at least three has the same first two jets as a constant solution
     of the same second-order ODE, forcing a contradicted local constancy;
   * order zero derivative implies `2z ∈ L`; a critical finite fiber has one
     quotient class with weight two. Otherwise there are at most two simple
     classes. Exact two follows using accepted surjectivity only to choose an
     initial finite preimage, then splitting on whether `z` and `-z` are the
     same quotient class.

5. Naturalization happens only after proving the `WithTop ℤ` order at an
   attained zero is exactly one or two. No `untop₀.toNat` truncation discards a
   `⊤` multiplicity. The equal-derivative pole comparison uses punctured
   neighborhoods and never treats Mathlib's scalar pole value as a limit.

6. Coordinator replay: job `jmxthmgvj`, all six proof sources byte-identical
   to the member sources. Only the coordinator verifier's project-root
   calculation changed. Every module exited zero; all 15 reports in its
   fresh logs have exactly `propext`, `Classical.choice`, and `Quot.sound`.
   Source and build scans pass. m8 independently rebuilt all accepted
   dependencies and the upper and exact wrappers and found no discrepancy.
   `valency/coordinator-verify.log` and `audit/valency/` are the receipts.

7. m2, m7, and m6 are accepted only at their narrower scopes, after independent
   coordinator replay:
   * `alternative/AlgebraicValency.lean`: local cubic regularity, order one or
     lower order two, degree-three cubic roots and a cardinality-three bound;
     ten permitted reports.
   * `computation/`: general local order guards and literal square-lattice
     rotation identities; 14 permitted reports and 41 reproduced
     exact/non-theorem diagnostics with byte-identical JSON. Finite-series
     residuals are not analytic tail bounds.
   * `library/`: 23 unconditional order/cell axiom reports, actual translated
     fundamental-domain geometry, and two explicitly conditional count
     reports (an earlier "25 unconditional" wording is corrected in
     `library/AUDIT-ADDENDUM.md`). Its `hsum` is still an analytic premise.
   All exact source hashes match; no passing compilation is being confused
   with source fidelity or a global degree theorem.

8. m5's regular-only topological package was independently checked after it
   abandoned the general critical-fiber extension. Five modules and all 33
   axiom reports pass, including actual compact covering propagation and
   exclusion of other preimages outside the pole chart. It gives an exact
   `Fin 2` fiber equivalence only for `a ∈ goodComplex L`; it was not an
   accepted all-values report. The local normal form/root exhaustion lemmas
   and proof boundaries are retained in `topological/`.

9. m3's contour branch was stopped after the primary goal was independently
   proved. `argument-principle/` preserves all its development snapshots and
   a fresh replay of the disk argument principle, local logarithmic-derivative
   area integrability, and point-set cell equivalence. Four reports have the
   permitted axioms. Periodic averaging, Fubini/tiling interchanges and the
   unweighted translated-cell divisor result remain unfinished. The swarm
   ended solved due to the accepted primary proof, not completion of every
   alternative route.

10. A manifold degree `2` or `c₁=-2s` certificate is not exported by these
    modules. The previous ordinary mathematical proof and this new analytic
    multiplicity theorem must not be relabelled as that separate bridge.
    The exact outstanding obligation is in `OPEN-DEGREE-BRIDGE.md`.
