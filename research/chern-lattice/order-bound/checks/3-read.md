# Reading of entry #3

Kind: `model` (the supplied proofs were read by this coordinator, not authored
by this coordinator).

## Quantifiers and case coverage

* Both the upper bound and exact count quantify over every `L : PeriodPair`
  and every finite `a : ℂ`; they use the actual `PeriodPair.weierstrassP`.
  The upper bound carries exactly the stated finite-set regularity, fiber, and
  quotient-independence hypotheses. No regular-target or square-lattice
  restriction was added.
* The exact set is not a convenient subfibre: every regular plane preimage is
  congruent modulo the actual lattice to a member, and no two members collapse
  to the same quotient class.
* Equal values at `z,w` lead to equal or opposite derivatives using the cubic.
  Equal derivatives give a period difference; opposite derivatives use `-w`.
  Both plus/minus output cases are explicitly used later.
* Critical and noncritical finite-set cases are proved separately. In the
  former, every critical point is a half-period and the whole represented fibre
  is at most one class with weight two. In the latter, every root is simple
  and plus/minus gives at most two classes. Empty and singleton finite sets
  are included in the finite-set proof.
* Exact count follows from accepted all-target surjectivity only for choosing
  an initial finite preimage. If `z = -z` in the quotient then the set is a
  singleton with genuine order two; otherwise it is a quotient-distinct pair
  of simple roots. Both branches prove fiber exhaustiveness.
* Triple-order refusal uses all of the first three jets and the shared constant
  solution of the same ODE. Pole-order comparison uses a punctured
  neighborhood; neither step silently evaluates `wp` at a lattice point.
  Natural-number multiplicities are formed only after a `WithTop ℤ` order is
  shown to be one or two at attained zeros.
* Regularity compares the actual normalized coordinate-square derivative to
  the constant norm-square derivative after an eventual-equality congruence,
  uses continuous-linear-map uniqueness and evaluation at arbitrary `v`, and
  divides the two equal contributions by two. It does not require `rawDelta ≠ 0`
  and does not alter any public statement.

## Verdict

No gap found in the requested finite-target upper/exact multiplicity argument
or the corrected helper. The count is not a proof of oriented mapping degree
or Chern number; those remain outside the goal and are not invoked by it.
The alternative contour averaging and critical topological routes were not
used as dependencies. Their partial sources are deliberately not promoted to
completed proofs.
