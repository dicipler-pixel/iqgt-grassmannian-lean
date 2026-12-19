# Independent audit: corrected Regularity tangency helper

## Verdict and exact scope

At candidate SHA-256
`34f9df3282ddf4af9fb6acbb72bba6fff5a0198985b5988b674f074a76676f37`,
the corrected `differential/Regularity.lean` independently rebuilds, and the
following exact public statement is certified with only
`[propext, Classical.choice, Quot.sound]`:

```lean
ChernLattice.GlobalDegree.dot_N_fderiv (p v : ℝ × ℝ) :
  ChernLattice.GlobalDegree.dot (ChernLattice.GlobalDegree.N p)
    ((fderiv ℝ ChernLattice.GlobalDegree.N p) v) = 0
```

The independent probe also checks and prints axioms for `hasFDerivAt_raw`,
`fderiv_N_x_decomp`, `fderiv_N_y_decomp`,
`normTriple_eq_inv_cube_rawDelta`, and `normTriple_ne_zero`. All six reports
contain exactly the three permitted axioms. This is a validated helper module,
not integration into the accepted first-stage artifacts, and not a global
Weierstrass order-count, manifold-degree, or Chern-class theorem.

## Mathematical/source-meaning check

The repair is not a successful-arithmetic-only patch. It starts from the real
Fréchet derivative of `N`, takes the three coordinate derivatives with
`hasFDerivAt_pi'`, and differentiates the three coordinate products. A separate
constant derivative is identified with `fun q => normSq (N q)` using the proved
global identity `normalized_normSq (planeToTorus q)`. The expanded product
function is then explicitly identified with that same norm-square function by
`congr_of_eventuallyEq` before applying `HasFDerivAt.unique`. This removes the
original dependent-function mismatch rather than hiding it with `simpa`.

Uniqueness is formed at the level of continuous linear maps. The resulting
equality is evaluated at arbitrary `v`; the projection, composition, scalar
multiplication, and zero-map reductions are explicit. The final
`linear_combination (1/2 : ℝ) * hv` divides the two identical contributions by
two, with `ContinuousLinearMap.zero_apply` preventing the former residual
`0 v` goal. The theorem still quantifies over both `p` and `v` and uses the
unchanged public `N`, `dot`, and `fderiv` objects.

`normTriple_ne_zero` remains the conditional statement from `rawDelta p ≠ 0`;
this audit does not infer an exhaustive critical-point classification.
Likewise the old signed-fiber and graph-chart support remains only support,
not a completed degree argument.

## Identity and preservation

The original file
`global-lean/degree/experiments/Regularity.member-draft.txt` and the copied
`differential/provenance/Regularity.original.txt` are byte-identical, both with
SHA-256
`5919f20ad194f6aa77b5c98251ade0297111e43eac198397f2c14318013ed66d`.
A unified diff against the original shows only two changes in the candidate:
the `Mathlib.Tactic.LinearCombination` import and the body of
`dot_N_fderiv`. All five copied support files are byte-identical to their
accepted `global-lean/degree/` counterparts. No original was edited by this
audit.

The older `provenance/copied-source-hashes.txt` still has a final line pairing
`Regularity.lean` with the original `5919…` hash. That line describes the
initial copy, not the corrected candidate. Current candidate identity is the
`34f9…` hash above and in `check/source-hashes.txt`; consumers must not use the
old provenance line as the current hash. The candidate's final verifier
correctly records `34f9…` in its own `.check/source-hashes.txt`.

## Independent execution receipt

I copied the candidate and its support sources to a member-owned scratch
folder, added `AuditDifferential.lean`, and ran the following serially from
`/workspace/nucleus/work/projects/p-e83e9260e97547f7bd74006cb6b6328f/repo/.ultramath/smxtgmnim/m8/.scratch/differential-rebuild`
with local `.` prepended to the configured inherited `LEAN_PATH`:

```text
lean -j1 -o PeriodicModel.olean PeriodicModel.lean
lean -j1 -o GlobalDifferential.olean GlobalDifferential.lean
lean -j1 -o SphereGraph.olean SphereGraph.lean
lean -j1 -o SignedFiber.olean SignedFiber.lean
lean -j1 -o GlobalDegree.olean GlobalDegree.lean
lean -j1 -o Regularity.olean Regularity.lean
lean -j1 -o AuditDifferential.olean AuditDifferential.lean
```

Environment: Lean `4.35.0`, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`. Every command exited `0`; exact
UTC intervals are in `check/command-status.tsv`, raw logs are in `check/`, and
the full theorem signatures and axiom output are in
`check/AuditDifferential.lean.audit.log`. One other lane's Lean process was
active when this run began, so the audit added only the second allowed process
and never ran two compilers itself. The source hashes were checked again after
compilation and did not change.

An initial audit-harness attempt invoked plain `lean -j1` for dependency
sources, which elaborates but does not emit importable `.olean` files. Its next
import failed with `unknown module prefix 'PeriodicModel'`; this was a harness
error, not a candidate failure. The corrected run above explicitly used `-o`
and passed. The first failure log and status table are retained with
`attempt1` labels rather than being relabelled as a passing replay.

No prohibited `sorry`, `sorryAx`, `admit`, `native_decide`, custom `axiom`, or
`unsafe` construct was found in the copied candidate, support, or audit probe.
No earlier accepted proof/report artifact was changed.
