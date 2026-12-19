# Independent referee report: global Weierstrass upper order count

## Verdict

The five-module candidate in
`.ultramath/smxtgmnim/m1/research/chern-lattice/order-bound/valency/`
establishes the requested **global upper multiplicity bound**, in the following
explicit finite-quotient formulation, and passed an independent copied rebuild
by this audit:

```lean
ChernLattice.OrderBound.sum_zeroMultiplicity_le_two
  (L : PeriodPair) (a : ℂ) (s : Finset ℂ)
  (hsreg : ∀ z ∈ s, z ∉ L.lattice)
  (hsval : ∀ z ∈ s, L.weierstrassP z = a)
  (hsinj : ∀ z ∈ s, ∀ w ∈ s,
    (z : ChernLattice.Global.ComplexTorus L) = (w : ℂ) → z = w) :
  ∑ z ∈ s, zeroMultiplicity L a z ≤ 2
```

Thus, for **every** period pair and **every finite target**, every finite set of
pairwise quotient-distinct representatives in that target's genuine fiber has
total zero multiplicity at most two. No lattice shape, translated boundary,
square-lattice, nonvanishing-discriminant, regular-value, surjectivity,
periodicity, or desired-count premise is hidden in the theorem. The object is
Mathlib's actual `PeriodPair.weierstrassP L`, not a replacement function.

The audited `WeierstrassOrderCount.lean` identity is

```text
15b1f76a72f86d0ee68e9d27a3716e93db8bec5cdb6dee354542b7a279e304d6
```

The final audit probe checks the exact statement above and prints only
`[propext, Classical.choice, Quot.sound]` for it and the other principal
results. No `sorry`, `sorryAx`, `admit`, `native_decide`, custom axiom, or unsafe
construct was found in the copied sources or independent logs.

### Precise boundary of this verdict

The theorem is a Finset statement, not yet a separately exported `finsum`
statement named after a particular translated `periodCell`. Since it quantifies
over **every** quotient-independent finite subcollection, it supplies exactly
the finitary total-order upper bound over a quotient/cell once its root set is
packaged as such a Finset. The library lane has independently proved finite
zero/pole support for translated period cells. A named `finsum ≤ 2` wrapper or
literal `periodCell` corollary is integration work, not a new analytic
obstruction. Until that wrapper is exported, reports should quote this theorem
rather than silently substituting a differently shaped claim.

The result is an **upper** count. This snapshot does not itself export the
exact-two sum for every finite fiber, an exact regular-fiber type, or a
translated argument-principle calculation. Surjectivity and the old two-lower-
preimage theorem are not used to fake the upper bound. The existing accepted
infinity fiber (one quotient point, pole order two) is separate from this
finite-target theorem. No manifold mapping-degree or Chern-class statement is
proved or claimed here.

## Mathematical audit of the proof route

### 1. Genuine second-order equation

`WeierstrassSecondOrder.lean` differentiates the installed identity
`℘'² = 4℘³ - g₂℘ - g₃` on the connected complement of the actual period
lattice. It rewrites the result as the product of `℘'` and the residual
`℘'' - 6℘² + g₂/2` vanishing. Analytic vanishing-product uniqueness gives two
cases. The globally zero-derivative alternative would make `℘` constant on
that connected open complement, contradicting the accepted genuine
non-local-constancy theorem. Therefore

```lean
deriv L.derivWeierstrassP z =
  6 * L.weierstrassP z ^ 2 - L.g₂ / 2
```

holds at every non-lattice `z`. This does not cancel `℘'` pointwise at an
unknown critical point.

### 2. Complexity-correct analytic ODE uniqueness

`AnalyticSecondOrder.lean` proves generic local uniqueness for two
complex-analytic solutions of `f'' = 6 f² + c` with equal value and derivative
at zero. It restricts trajectories `(f, f')` to real time, applies the actual
locally Lipschitz ODE uniqueness theorem, then propagates equality from a real
sequence tending to zero to a complex neighborhood using analytic isolated
zeros. Its hypotheses are only the explicit analyticity, initial-jet, and
eventual second-order equations. The independent `#check` confirms that no
Weierstrass-specific or global-count premise was inserted into this bridge.

### 3. Global fiber classification without pole junk values

For equal values and derivatives at non-lattice `z,w`, translated solutions are
identified first near zero and then throughout the connected complement of the
union of both translated pole lattices. Equality is transferred to the
punctured neighborhood of `-z`. The first translate has meromorphic order `-2`
there; if `w-z` were not a period, the second would be analytic and hence have
nonnegative order. This contradiction proves `w-z ∈ L.lattice`.

In particular, the proof does **not** evaluate `weierstrassP` at the pole and
does not use its conventional scalar junk value. If only the original values
are equal, the proved cubic differential equation gives derivative squares
equal, hence equal or opposite derivatives. Negating the second point reduces
the opposite case, yielding

```lean
L.weierstrassP z = L.weierstrassP w →
  w - z ∈ L.lattice ∨ w + z ∈ L.lattice
```

for arbitrary non-lattice representatives. This bounds distinct quotient roots
by two, not by invoking the earlier two-preimage lower theorem.

### 4. Critical points and multiplicity cap

`WeierstrassMultiplicity.lean` assumes analytic order at least three, obtains
vanishing value, first derivative, and second derivative from the analytic-jet
API, and compares the translated Weierstrass solution with the constant
solution of the same second-order equation. ODE uniqueness would force local
constancy, contradicting accepted nonconstancy. Consequently every non-
lattice point and every finite level satisfies `meromorphicOrderAt (℘-a) ≤ 2`.
Every actual zero is then classified as order exactly one or exactly two;
nonzero derivative gives order one.

The `WithTop ℤ` issue is handled before natural-number conversion. At an actual
zero, the order is first proved to be the finite integer `1` or `2`. Only then
is `zeroMultiplicity` evaluated using `untop₀.toNat`; there is no unexamined
`⊤ ↦ 0` case contributing to the sum.

`WeierstrassOrderCount.lean` also proves that every non-lattice zero-derivative
point is a half-period, by applying the equal-value/equal-derivative theorem to
`z` and `-z`. In the finite sum, a critical point therefore forces every root
to its sole quotient class and its weight is at most two. With no critical
point, all weights are one and the plus/minus classification shows there are at
most two distinct quotient classes. The two branches give the displayed upper
count directly.

## Independent compiler receipt and frozen identities

Environment: Lean `4.35.0`, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`, configured inherited
`LEAN_PATH`. I copied the candidate plus the two required accepted elliptic
modules into member-owned scratch and ran only one compiler at a time with
`-j1`; the process precheck prevented exceeding the two-process campaign cap.
The successful full chain was:

```text
lean -j1 -o EllipticGlobal.olean EllipticGlobal.lean
lean -j1 -o EllipticTopology.olean EllipticTopology.lean
lean -j1 -o AnalyticSecondOrder.olean AnalyticSecondOrder.lean
lean -j1 -o WeierstrassSecondOrder.olean WeierstrassSecondOrder.lean
lean -j1 -o WeierstrassFiberClassification.olean WeierstrassFiberClassification.lean
lean -j1 -o WeierstrassMultiplicity.olean WeierstrassMultiplicity.lean
lean -j1 -o WeierstrassOrderCount.olean WeierstrassOrderCount.lean
lean -j1 -o ValencyAudit.olean ValencyAudit.lean
```

Every command exited `0`. Exact timestamps/statuses and raw logs are under
`check/`; `check/ValencyAudit.lean.audit.log` contains all principal full
signatures and axiom reports. `ValencyAudit.lean` has SHA-256
`4be82176df13d64aa019952da937f2b1890173e3e5f9c940ea4df41113c9fd43`.

Frozen candidate/dependency identities:

```text
16aea8625594df35984b44794cfbff44a53d104568ae3b91128a315e50bbd260  AnalyticSecondOrder.lean
908a00fa428e978a103258ad96a38f43eb12551396f81764a9544274d599794c  WeierstrassSecondOrder.lean
c849240d06d903cf776993821daafc24a5c65bb3a2f1b32acc866325b77ebccb  WeierstrassFiberClassification.lean
4904a0fb2ddde804fac96c0811a36e7fa322893b455ba1f127f6a74ab080f97c  WeierstrassMultiplicity.lean
15b1f76a72f86d0ee68e9d27a3716e93db8bec5cdb6dee354542b7a279e304d6  WeierstrassOrderCount.lean
d85d2626391f7f3a380fb411f47bee9d27705f7c7da3ad359c89a68b28378aa3  accepted EllipticGlobal.lean
c9b8557646b8696ba7cbbe5441a1bbc4b72875200a8bc052559a6d425477da4f  accepted EllipticTopology.lean
```

The accepted dependency copies are byte-identical to the stable integrated
sources. At the end of the audit, all five candidate copies were compared
again with the m1 sources and remained identical. Earlier intermediate failure
logs were not mistaken for passing proofs; this report applies only to the prior
hashes named here. No earlier accepted source/report was edited and no
coordinator integration is assumed.
