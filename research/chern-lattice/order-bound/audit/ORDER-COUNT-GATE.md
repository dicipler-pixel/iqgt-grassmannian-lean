# Referee gate for the global Weierstrass order count

This note defines what a successful candidate must establish. It is not itself
a proof of any item below.

## Required quantifiers and genuine source

The exported result must quantify over an arbitrary `(L : PeriodPair)` and the
stated target value, and use `PeriodPair.weierstrassP L` (definitionally the
active Mathlib lattice series). A square/lemniscatic lattice theorem, a fixed
fundamental square, a numerical quadrature, or a replacement even elliptic
function is only a subcase. Periodicity, surjectivity, the double-pole order,
the differential equation, two distinct preimages, or the desired count must
not appear as unexplained premises of the final theorem.

For a finite `a : ℂ`, the zero function to count is genuinely
`fun z => L.weierstrassP z - a`. Its zero locations are outside `L.lattice`.
For `a = ∞`, the accepted sphere-valued `ellipticMap` must be used to avoid the
scalar junk value at a pole; the infinity class has multiplicity two.

## What “upper multiplicity count” must mean

A statement only saying that `z` and `-z` supply two preimages is a lower
bound. A statement only bounding the cardinality of selected representatives
is incomplete unless it also bounds the order of a multiple zero by two.
Likewise a translated-cell identity for one specially chosen `a` does not give
every target fiber unless arbitrary values and translation choices are proved.

The following independent pieces suffice for the full finite-fiber exact-two
statement when formalized together:

1. **Classification/distinct upper count:** any two roots of `wp-a` in one
   quotient are either the same class or negatives, so there are at most two
   distinct quotient roots.
2. **Regular roots are simple:** nonzero `derivWeierstrassP` gives order one,
   and regular `z` cannot satisfy `z = -z` modulo the lattice, since the proved
   half-period argument would force derivative zero.
3. **Critical-root cap:** any zero of `wp-a` with derivative zero has
   meromorphic order at most two (and analyticity plus zero derivative gives
   order at least two).
4. **Existence and evenness:** the accepted global surjectivity and `wp(-z)=wp z`
   are used only as existence/symmetry inputs. Together with (1)–(3), they give
   one double quotient root at a critical attained value and two simple roots
   otherwise.

If only (1) is proved, attained half-period multiplicities remain unresolved.
If only (3) and the pole order are proved, additional extra preimages remain
unresolved. If a candidate has at-most-two total order but not existence,
lower-count arguments are still needed for the **exact** total two.

## `WithTop ℤ` and divisor guard

`meromorphicOrderAt` has type `WithTop ℤ`. For `wp-a` a genuine zero has a
finite positive integer order; at the scalar lattice poles `wp-a` has order
`-2`. Local identically-zero behavior gives `⊤`.

`MeromorphicOn.divisor_apply` uses `(meromorphicOrderAt f z).untop₀`. Thus an
`untop₀` sum without a `meromorphicOrderAt f z ≠ ⊤` proof can silently turn
the top case into zero. For the actual Weierstrass function this case is
excluded mathematically, but a formal candidate must derive it from analytic
non-local-constancy (or an equivalent finite-order factorization), not assume
that `.untop₀` is always the desired multiplicity. Every conversion from a
contour/Jensen/divisor sum to a natural or integer upper count must preserve
this guard.

In the translated-cell argument principle, the same care applies to boundary
conditions. One needs an actual translated fundamental parallelogram with no
zero or pole on its boundary, a residue/count theorem covering that contour,
and periodic opposite-edge cancellation for `logDeriv (wp-a)`. Cauchy–Goursat
alone is not the residue count. If circles are averaged instead, the proof
must explicitly establish the counting/Fubini interchange that recovers the
period-cell divisor sum; a disk-only local bound is insufficient.

## Not implied by this target

An exact counted-fiber theorem is not automatically a manifold mapping-degree
or Chern-class theorem. Regular-value exact fiber types, signed orientation,
critical behavior, and any subsequent topological interpretation must remain
separately labelled. In particular, an accepted order-count candidate need not
claim to complete the old elementary degree problem.
