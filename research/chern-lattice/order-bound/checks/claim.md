# Clean claim and proof copies reviewed

The scoped statement is `problem.md`. Below are the unchanged source reports read as the supplied claims. The coordinator read all proof source modules separately; compilation does not replace fidelity checking.


---

# Weierstrass finite-fiber valency and exact order count

## Outcome

The six Lean modules in this directory prove the missing global upper order
count, and in fact an exact count of two, for the genuine Mathlib Weierstrass
series over **every** `PeriodPair L` and **every finite** target `a : ℂ`.
They do not use contour integration, numerical quadrature, a supplied degree,
or a supplied global-periodicity premise.

The final theorem is

```lean
theorem exists_exact_zeroMultiplicity_count (L : PeriodPair) (a : ℂ) :
    ∃ s : Finset ℂ,
      (∀ z ∈ s, z ∉ L.lattice) ∧
      (∀ z ∈ s, L.weierstrassP z = a) ∧
      (∀ z ∈ s, ∀ w ∈ s,
        (z : ChernLattice.Global.ComplexTorus L) = (w : ℂ) → z = w) ∧
      (∑ z ∈ s, zeroMultiplicity L a z = 2) ∧
      (∀ w : ℂ, w ∉ L.lattice → L.weierstrassP w = a →
        ∃ z ∈ s, (w : ChernLattice.Global.ComplexTorus L) = (z : ℂ))
```

Thus `s` has one representative of each quotient point of the finite fiber
and no duplicates: the last conjunct proves exhaustiveness, the first two
prove membership, and the third proves quotient-distinctness. Its counted
multiplicity sum is exactly two. This is a cell-independent formulation that
can be pulled back to any fundamental-cell enumeration of quotient classes.
The separate upper-bound theorem `sum_zeroMultiplicity_le_two` applies to every
finite subset of quotient-distinct representatives, without surjectivity or a
finite-support assumption in its hypotheses.

## Mathematical argument

1. `AnalyticSecondOrder.lean` proves uniqueness at zero for analytic solutions
   of `f'' = 6 f² + c`, given equal values and first derivatives. Real-time
   ODE uniqueness is applied to the trajectory `(f, deriv f)`, after which a
   positive sequence converging to zero and the analytic isolated-zero theorem
   give equality on a complex neighborhood.
2. `WeierstrassSecondOrder.lean` differentiates the actual installed theorem
   `PeriodPair.derivWeierstrassP_sq`. On the connected lattice complement this
   yields `℘' (℘'' - 6℘² + g₂/2) = 0`. Vanishing-product uniqueness eliminates
   the first alternative using `IsOpen.eqOn_of_deriv_eq` and the already proved
   global nonconstancy of `℘`.
3. `WeierstrassFiberClassification.lean` applies ODE uniqueness to translated
   `℘` functions on the connected common regular domain. If values and first
   derivatives agree at two regular points, it proves `w-z ∈ L`. Equality is
   transferred only on a punctured neighborhood of the translated pole, and
   the meromorphic order `-2` is compared there; no proof evaluates the scalar
   lattice series at its junk-value pole. The installed cubic square relation
   then gives equal or opposite derivatives, and evenness turns the latter
   case into `w+z ∈ L`.
4. `WeierstrassMultiplicity.lean` rules out a zero of order at least three. The
   first three jets would identify the translate of `℘` with a constant having
   the same initial data for the same second-order ODE, contradicting proved
   nonlocal constancy. Consequently every regular-point order of `℘-a` is at
   most two, every actual zero has order one or two, and a zero with nonzero
   derivative is simple.
5. `WeierstrassOrderCount.lean` shows that a critical point must be a
   half-period. A critical finite fiber therefore collapses to one quotient
   class; away from that case all zeros are simple and there are at most the
   two classes represented by `z` and `-z`.
6. `WeierstrassExactCount.lean` uses the accepted global surjectivity theorem
   to choose a first preimage. If the two candidate classes coincide, the
   exhaustive set is a singleton double zero; otherwise it consists of two
   simple representatives. Hence its order sum is exactly two.

## Source fidelity and non-claims

The development uses the library definition
`PeriodPair.weierstrassP L z = ∑' l : L.lattice, (1/(z-l)^2 - 1/l^2)` through
its public analytic and algebraic theorems. It does not define a replacement
elliptic function. The accepted definitions `ComplexTorus` and `ellipticMap`
are used unchanged for quotient and surjectivity statements.

`zeroMultiplicity L a z` is `untop₀.toNat` of the genuine
`meromorphicOrderAt (fun w => L.weierstrassP w - a) z : WithTop ℤ`.
This conversion is used at actual zeros only after proving that their order is
one or two. The direct `WithTop ℤ` theorem
`meromorphicOrderAt_weierstrassP_sub_le_two` does not assume finiteness. Thus
infinite local order (`⊤`, for a locally zero function) is not silently turned
into zero in any count here.

The new final statement covers every finite target; all six public main
results are fully quantified over arbitrary `L`. No finite interval, chosen
square/lemniscatic lattice, numerical approximation, manifold-degree premise,
or hidden exact-valency premise occurs.

This is **not** a named translated-cell `finsum` wrapper, a manifold mapping
degree theorem, or a Chern-class theorem. It does not by itself construct a
manifold target-fiber subtype. The existing infinity fiber and reciprocal
order-two results remain accepted separate artifacts; the new existential
finite-fiber theorem is not advertised as a unified sphere-divisor package.
The independently accepted D4 Regularity repair is also separate; none of its
support files is imported or modified here.

## Phase preservation

The earlier accepted elliptic sources were read only. The verifier records
hashes for `EllipticGlobal`, `EllipticTopology`, `RiemannSphere`,
`EllipticOpen`, and `EllipticFibers`, together with the installed Mathlib
Weierstrass source. No first-stage theorem, report, log, Regularity artifact,
or Git history was altered.

## Clean verification

Run `bash verify.sh` in this directory with the configured inherited
`LEAN_PATH`. The observed clean run exited `0`, using Lean `4.35.0` and
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Each command was exactly
`lean -j1 -o .check/<Module>.olean <Module>.lean`, serially and in dependency
order. Every module returned exit `0`; see `.check/command-status.tsv`,
`.check/<Module>-build.log`, and `.check/verify-output.log`. There are only
nonfatal style/linter warnings in the fresh logs.

The 15 public theorem axiom reports printed by these builds are exactly
`[propext, Classical.choice, Quot.sound]`. The fresh source scan and build-log
scan both returned `PASS` for prohibited holes/custom axioms. There is no
`sorry`, `admit`, `native_decide`, custom axiom, or unsafe declaration in the
six proof sources. These six modules are a compilable new candidate package,
not a relabelling of the earlier accepted phase or an independently claimed
coordinator verdict.

Current source hashes from that run:

```text
16aea8625594df35984b44794cfbff44a53d104568ae3b91128a315e50bbd260  AnalyticSecondOrder.lean
908a00fa428e978a103258ad96a38f43eb12551396f81764a9544274d599794c  WeierstrassSecondOrder.lean
c849240d06d903cf776993821daafc24a5c65bb3a2f1b32acc866325b77ebccb  WeierstrassFiberClassification.lean
4904a0fb2ddde804fac96c0811a36e7fa322893b455ba1f127f6a74ab080f97c  WeierstrassMultiplicity.lean
15b1f76a72f86d0ee68e9d27a3716e93db8bec5cdb6dee354542b7a279e304d6  WeierstrassOrderCount.lean
e64f9de1db3a3f65fd3564c7635d0c0482a9e63157a17cb118a317998feccda5  WeierstrassExactCount.lean
11e634982c6cd413cf648a571f65c58da2c7409c0cc7de45526c28fc09d9c2e0  verify.sh
```

---

# D4 differential helper — corrected candidate, not integrated

## Outcome

The previously unsubmitted `Regularity` draft is repaired in the new file
`Regularity.lean`. Its intended public theorem is unchanged:

```lean
lemma dot_N_fderiv (p v : Base) : dot (N p) (fderiv ℝ N p v) = 0
```

Here `Base` is definitionally `ℝ × ℝ`, `N` is the existing genuine plane
normalization from `GlobalDegree`, and `dot` is the three-coordinate Cartesian
dot product. The theorem has no `rawDelta`, periodicity, degree, or topological
hypothesis. The old raw derivative, normalized derivative decompositions,
`normTriple_eq_inv_cube_rawDelta`, and `normTriple_ne_zero` all compile with
their original statements.

This is **D4 only**. It does not prove the Weierstrass order-count upper bound,
valency two, an elementary mapping degree, or a Chern-class theorem. This file
has not been integrated into or used to overwrite the accepted `global-lean`
artifacts, and is not labelled coordinator-accepted.

## Proof repair and source fidelity

The proof differentiates the three coordinate squares using the actual
`HasFDerivAt` of `N`. It separately obtains zero derivative for the genuinely
constant function `q ↦ normSq (N q)` from the all-point identity
`normalized_normSq (planeToTorus q)`. Instead of asking `simpa` to identify two
different dependent function forms, `hn.congr_of_eventuallyEq` explicitly proves
for every `q` that `normSq (N q)` is the expanded coordinate-square expression.
`HasFDerivAt.unique` then compares derivatives of the *same* function and gives
an equality of continuous linear maps before evaluation at arbitrary `v`.

After evaluation, explicit `comp_apply`, `proj_apply`, `smul_apply`, and
`zero_apply` reductions give twice the desired dot product equal to zero;
`linear_combination (1 / 2 : ℝ) * hv` closes exactly that identity. Thus the
previous residual `0 v * (1 / 2) = 0` is removed by simplifying the zero map,
not by an arithmetic workaround.

The only source diff against the original member draft is the added
`Mathlib.Tactic.LinearCombination` import and the `dot_N_fderiv` proof block.
The original draft and both original failure records are copied byte-for-byte
under `provenance/`; the accepted sources themselves were not edited. The
original member-draft SHA-256 remains
`5919f20ad194f6aa77b5c98251ade0297111e43eac198397f2c14318013ed66d`.
The corrected candidate SHA-256 is
`34f9df3282ddf4af9fb6acbb72bba6fff5a0198985b5988b674f074a76676f37`.

## Exact verification and status

The final clean replay had exit status **0**. Environment:

- Lean: `4.35.0` (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`).
- Mathlib: `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- No Lake build, Mathlib rebuild, installation, or `/opt` modification.
- One `lean -j1` process at a time in the sequential script.

From this directory, with the configured inherited `LEAN_PATH`, the exact outer
command was:

```bash
./verify.sh > .check/verify.log 2>&1
```

The script prefixes `$PWD/.check` to `LEAN_PATH` and runs, in order,

```text
lean -j1 -o .check/PeriodicModel.olean support/PeriodicModel.lean
lean -j1 -o .check/GlobalDifferential.olean support/GlobalDifferential.lean
lean -j1 -o .check/SignedFiber.olean support/SignedFiber.lean
lean -j1 -o .check/SphereGraph.olean support/SphereGraph.lean
lean -j1 -o .check/GlobalDegree.olean support/GlobalDegree.lean
lean -j1 -o .check/Regularity.olean Regularity.lean
lean -j1 RegularityAudit.lean
```

`support/` contains byte-identical copies of the five earlier support sources;
`cmp` against each original succeeded. `verify.sh` also scans the candidate,
audit, and copied support for `sorry`, `sorryAx`, `admit`, `native_decide`,
`axiom`, and `unsafe`, and scans output for failed dependency bodies. Full
hashes are in `.check/source-hashes.txt`; the console receipt is
`.check/verify.log`, and `.check/verify.exit-status` contains `0`.

`RegularityAudit.lean` prints the exact tangency theorem type and axiom reports
for all 21 public lemmas in `Regularity.lean`. Every report in
`.check/RegularityAudit.log` is exactly
`[propext, Classical.choice, Quot.sound]`. The main candidate build log retains
only deprecation warnings (`ContinuousLinearMap.*_apply`) and two pre-existing
unused-variable warnings for an algebraically irrelevant parameter `c`; there
are no errors.

## Integration boundary

Independent checking confirms that this is derivative tangency of the existing
normalization, not merely a successful elaboration of a weakened predicate.
The next integration decision belongs to the coordinator. Even after integrating
this helper, the separate local bijectivity/global covering and valency/count
arguments remain necessary; none is claimed here.

Current scoped-claim sources were copied unchanged; their post-acceptance status is documented in notes.md and PHASE-02-VALENCY.md.
