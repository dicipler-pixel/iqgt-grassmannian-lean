# D5 algebraic Weierstrass regularity certificate (partial)

## Outcome and non-claims

`AlgebraicValency.lean` is a compilable **partial** module for every `L : PeriodPair`, using Mathlib's genuine `PeriodPair.weierstrassP`. It proves local branch/multiplicity facts from the proved Weierstrass differential equation and packages the possible critical target values into a finite set of cardinality at most three.

It does **not** prove the global at-most-two or exact-two order count, a sum over a fundamental cell, a topological degree theorem, or a Chern number. Part II's Regularity repair is not part of this lane. No accepted first-stage source or report was edited.

## Exact theorem-versus-source scope

Let `P_L(a) = 4*a^3 - L.g₂*a - L.g₃`, implemented as `weierstrassCubic L a`.

* `derivWeierstrassP_sq_eq_cubic` restates the installed `PeriodPair.derivWeierstrassP_sq` with no change of function.
* `derivWeierstrassP_ne_zero_of_cubic_ne_zero`: if `z ∉ L.lattice`, `℘ z = a`, and `P_L(a) ≠ 0`, then `℘' z ≠ 0`.
* `meromorphicOrderAt_weierstrassP_sub_eq_one_of_cubic_ne_zero`: under those same hypotheses, `meromorphicOrderAt (fun w => ℘ w - a) z = 1`. The order is genuinely in `WithTop ℤ`; the proof uses `AnalyticAt.meromorphicOrderAt_eq`, not a finite-integer coercion assumption.
* `weierstrassCubic_eq_zero_of_derivWeierstrassP_eq_zero`: a non-lattice zero-derivative point makes its target value a cubic root.
* `two_le_meromorphicOrderAt_weierstrassP_sub_of_deriv_eq_zero`: at every non-lattice preimage with zero derivative, `(2 : WithTop ℤ) ≤ meromorphicOrderAt (℘ - a) z`. This is only a lower bound, not exact multiplicity two.
* `halfPeriod_cubic_eq_zero_and_two_le_order`: for `z ∉ L.lattice` and `2*z ∈ L.lattice`, the target `℘ z` is a cubic root and its local multiplicity is at least two. Oddness and periodicity prove the derivative zero directly.
* `weierstrassCubicPolynomial_natDegree`: the actual complex polynomial `C 4 * X^3 - C L.g₂ * X - C L.g₃` has `natDegree = 3`.
* `exists_finset_criticalValues_card_le_three`: there is a `Finset ℂ` of cardinality at most three whose membership iff is exactly `P_L(a)=0`. These are **possible** critical target values. The theorem does not claim all are attained, nor independently identify the true critical set.
* The evaluator theorem identifies the polynomial with the scalar cubic used in all local results.

The module gives no upper bound on the number of preimages for any finite target `a`; hence every finite target fiber remains unresolved by this lane with respect to the requested global upper-count theorem. It also does not turn the half-period lower bound into exact order two.

## Algebraic-route blocker

The installed analytic source `Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean` supplies the differential equation but no addition theorem, difference-factorization theorem, or sigma function. A source-wide search found algebraic elliptic-curve group laws elsewhere, but no uniformization theorem connecting the actual lattice-series `℘` to those laws. Consequently the proposed algebraic route cannot exclude a third preimage from the currently installed identities alone. A genuine analytic addition/difference theorem or a separate global order-count argument remains necessary. The differential equation alone proves the local facts above, not the global sum.

## Build and axiom receipt

Environment: Lean 4.35.0; Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`; inherited `LEAN_PATH`; no rebuild of Mathlib. Command from this directory:

```text
/opt/lean/bin/lean -j1 AlgebraicValency.lean
```

Last status: `0`. Raw output is `.check/AlgebraicValency-build.log`; status and exact command are in `.check/command-status.tsv`. Every one of the ten `#print axioms` reports in the build log is exactly `[propext, Classical.choice, Quot.sound]`. There are no `sorry`, `sorryAx`, `admit`, `native_decide`, custom axioms, or unsafe declarations in the source. Successful compilation is not being used as evidence of the absent global count.

Mathlib Weierstrass source SHA-256: `9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff`.
New source SHA-256 and verifier hash are recorded in `SHA256SUMS`. `verify.sh` rechecks revision, source identity, compilation status, and forbidden-token absence using one ordered `lean -j1` process.
