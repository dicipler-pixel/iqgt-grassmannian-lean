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
