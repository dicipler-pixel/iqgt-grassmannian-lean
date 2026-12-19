# E9 — integrated curvature, complete (44), adversarial controls, and a narrow `fderiv` bridge

## Outcome

This lane provides a warning-free Lean 4.35.0 development for Einstein's literal
mixed-curvature order in 1916 (43), normal-point lowering and algebraic
symmetries, the complete determinant-dependent `R + S` contraction in (44),
the associated Ricci/scalar contractions, and independent counterexamples for
missing hypotheses. It preserves the accepted finite coefficient layer and adds
new geometric consequences rather than relabeling it as a manifold formalization.

The new `MetricJet` and `DeterminantJet` modules also extract the old two-
dimensional coefficient tables from actual polynomial/logarithmic functions via
`fderiv`. This is a genuine local-calculus improvement for one explicit fixture,
not a general normal-coordinate or smooth-manifold theorem.

The roots intended for P1's explicit manifest are

- `PalomarEinstein.E9` (production: Geometry → MetricJet → DeterminantJet);
- `PalomarEinstein.E9.Controls` (adversarial consumer);
- `PalomarEinstein.E9.Axioms` (audit consumer).

The lane owns only `research/palomar-einstein/e9/` and this member directory;
root manifests and other lanes were not edited. Exact input/output hashes and
run receipts are in `coverage.json`, `DELIVERABLES.sha256`, and `logs/FINAL.log`.
`SOURCE_AUDIT.md` gives the source equations and cross-lane review.

## Input preservation and toolchain

Accepted closed-swarm inputs, rechecked rather than inferred from report prose:

- `Curvature.lean`: `e545acf95634b0828c26cab7004be65810f4bd26385ec0c4e4150d50133a1ac1`;
- `CurvatureExamples.lean`: `feaba612ab5f5a6c47d5a24e18ad4b5f08779b38fb8a1661d71756c180b42f74`;
- `Axioms.lean`: `af8bbdabbc26cd716ff84d5919f067be199b1898e3dd987750bb496bad068a65`.

Original files and old reports remain unchanged under
`.ultramath/smxs5s3ep/m9/`. The new sources are deliberately changed: valid
module paths and `PalomarEinstein.E9` namespaces replace the standalone path;
`delta` moves to the foundational module; explicit `omit` commands remove the
accepted version's unused-instance linter warnings. No proof hypothesis is
removed by those changes.

The active compiler is Lean 4.35.0 (commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`). `/opt/mathlib` resolves to
`/opt/mathlib.4.35.0-56a005855ea1`, with exact HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679`. No dependency was upgraded,
downgraded, fetched, or replaced. P1's root `ENVIRONMENT.json` is the dependency
manifest; this lane authors no conflicting pin.

## Modules and formal results

### `Historical/Curvature.lean` — finite source-coefficient layer

Actual namespace: `PalomarEinstein.E9.Historical`.

- `eq43`, `contract43`, `lower`, `christoffelFirst`, `secondChristoffel`,
  `normalRiemann`, `ricci`, `scalar`, `einsteinR`, `einsteinS` preserve the
  source's lower-lower-upper connection order and first/fourth contraction.
- `eq43_antisymm_last` needs no metric/torsion premise.
- `eq43_first_bianchi` explicitly needs connection and differentiated
  lower-index symmetry.
- `lower_dGamma_normal`, `lower_eq43_normal`, and
  `normalRiemann_eq_secondChristoffel` expose the raising relation, inverse
  identity, metric symmetry, and mixed-second-derivative commutation.
- `normalRiemann_antisymm_first`, `..._last`, `..._first_bianchi`, and
  `..._pair_symm` are algebraic identities, not the differential/second Bianchi.
- `eq44_contraction` proves the full `B = R^(E) + S`, including `Q` and the
  connection/log-determinant product. Its trace, lower-symmetry and `Q`-symmetry
  hypotheses are listed verbatim in `SOURCE_AUDIT.md`.
- `ricci_lower`, `ricci_lower_eq43` use the `h g = δ` inverse identity.
- `ricci_symm`, `ricci_normalRiemann_symm` explicitly require symmetry of `h`
  and the relevant curvature symmetries. `scalar` is the subsequent modern
  double contraction, not a claim that §12 names a scalar-curvature theorem.

### `Geometry.lean` — new public consequences

Actual namespace: `PalomarEinstein.E9`.

- `lower_antisymm_last`: lowering preserves final-pair antisymmetry.
- `lower_first_bianchi`: the algebraic first Bianchi identity lowers with no
  additional matrix-inversion hypothesis beyond the coefficient hypotheses.
- `scalar_delta_two_dim`: for any finite real two-index array `R` satisfying
  the first/last antisymmetries,
  `scalar delta R = -2 * R 0 1 0 1`.
  Pair symmetry is not secretly used. This fixes the sign in the toy check
  `R 0 1 0 1 = -1` and scalar trace `2`.

### `Historical/CurvatureExamples.lean` — retained nonzero core

`delta_inverse` is now the specialization of general `delta_mul_delta`; the
old numerical proof is no longer duplicated. All accepted toy mixed,
contracted, covariant, Ricci, scalar and (44) computations remain proved,
including the nonzero `Q` case.

### `Controls.lean` — actual countermodels and sign/factor guards

These are integral/rational finite real computations, not hypothetical warnings.

- `toy_einsteinR_00 = 0`, `toy_einsteinS_00 = 1`, while the old contraction is
  `1`; hence `toy_contract_ne_einsteinR` rejects omission of `S` in arbitrary
  coordinates. Wrong mixed sign `+1` and doubled normal component `-2` are
  separately refuted.
- `toy_scalar_delta_two_dim_checked` independently checks the new general
  two-dimensional formula.
- `ricci_symm_requires_inverse_symmetry_control`: with
  `nonsymmetricH 0 1 = 1` as the only nonzero entry,
  `Ric_01 = -1` and `Ric_10 = 0`, even for the symmetric toy normal Riemann.
  Curvature symmetries alone are therefore insufficient for Ricci symmetry.
- `nonsymGamma_eq44_fails`: all diagonal traces and second-trace/zero-`Q`
  conditions are proved, but lower symmetry fails; the full split fails at
  `(0,0)`. The fixture has exactly three nonzero connection entries.
- `oneGamma_eq44_fails`: in `Fin 1`, lower symmetry and second-trace/`Q`
  symmetry hold automatically, but the required connection trace is `1`, not
  `L = 0`; the split fails. This isolates the determinant-trace hypothesis.
- `badQ_eq44_fails`: zero connection, correct zero first log derivative, and
  the exact mixed second-trace identity are supplied, but `badQ 0 1 ≠ badQ 1 0`.
  The (44) split fails. This demonstrates why `Q` commutation is visible rather
  than being smuggled in as an analytic fact about arbitrary arrays.

### `MetricJet.lean` — actual derivatives, but only for the explicit fixture

For `toyMetric x = diag(1, 1 + x₀²)`, `coordDeriv` applies `fderiv` in the
corresponding coordinate basis direction, and `secondCoordDeriv` iterates it.
Distinctive results include:

- `hasFDerivAt_toyScalar`: derivative `(2*x₀) • projection₀`;
- `toyMetric_symm`, `toyMetric_zero_eq_delta`, `toyMetric_det`, and
  `toyMetric_det_pos`: covariant-index symmetry, exact identity metric at the
  origin, determinant `1+x₀²`, and everywhere-positive nondegeneracy;
- `secondCoordDeriv_toyMetric`: every second metric component equals `toyH`;
- `secondCoordDeriv_toyMetric_eq`: function-level equality of the derivative
  table, used in curvature expressions;
- `coordDeriv_toyMetric_zero` and `toyMetric_christoffelFirst_zero`: every
  first derivative and every first-kind Christoffel bracket vanishes at `0`;
- `toyGamma_eq_metric_christoffel`: the zero array is genuinely recovered by
  raising those brackets with `delta`;
- `toyDGamma_eq_analytic_secondJet`: the retained differentiated coefficient
  table is exactly the raising of the extracted second metric jet;
- `toy_lower_eq43_analytic`, `analytic_normalRiemann_0101`, and
  `analytic_toy_scalar`: lowering, component `-1`, and scalar `2` now have a
  real function-level metric-derivative input.

This module does **not** prove normal-coordinate existence. It also does not
construct the full Levi–Civita field away from the origin and identify its
coordinate derivative with `toyDGamma`; that exact further bridge remains open.

### `DeterminantJet.lean` — nonzero analytic determinant contribution

Since `toyScalar x = 1+x₀² > 0`, the explicit function
`toyLogSqrtDet = (1/2) log(toyScalar)` has positive log domain everywhere.
`hasFDerivAt_toyLogSqrtDet` gives coefficient `x₀/(1+x₀²)`.
`secondCoordDeriv_toyLogSqrtDet` gives second derivative `1` exactly at the
origin in the `(0,0)` direction and zero in the others. `toyL_eq_analytic` and
`toyQ_eq_analytic` identify these results with the old tables.

`analytic_toy_eq44_00` restates the full (44) split with these analytic log
functions, and `analytic_toy_einsteinS_00` proves its contribution is `1`.
The test is therefore not vacuously hidden behind unimodular coordinates. It is
a positive-determinant Euclidean fixture; the source's Lorentzian negative
determinant and real `√(-g)` domain remain separate hypotheses.

## Reproducibility and lint/axiom policy

Run from this lane directory:

```bash
./scripts/verify.sh
```

The corrected member-directory wrapper completed in **18.326 seconds** with
exit status 0 and packaged **25** artifacts. Its largest recorded process RSS
was **2,751,244 KiB** (`DeterminantJet`). These are measurements from the
successful final run, not resource estimates.

The independent run from the installed final path
`research/palomar-einstein/e9/` completed in **12.754 seconds**, also with 96
permitted axiom reports, no warnings and 25 packaged artifacts; its largest RSS
was **2,761,904 KiB**. Its log and manifest are mirrored here as
`logs/LANE_FINAL.log` and `LANE_DELIVERABLES.sha256`.

A source-only clean copy containing just `PalomarEinstein`, `scripts`, and the
two reports—no `.olean`, build directory, coverage file, or previous final
log—also passed in **12.846 seconds**. It regenerated all eight objects and
completed with the same 96 permitted axiom reports and no warnings; its largest
RSS was **2,757,556 KiB**. Sample clean source/object files were byte-compared
with the member copies. Receipts are `logs/CLEAN_FINAL.log` and
`CLEAN_DELIVERABLES.sha256`; the scratch copy was removed after retention.

The outer wrapper captures `logs/FINAL.log`, checks every command status and
then emits `DELIVERABLES.sha256`. The inner build prints Lean and mathlib pins,
all current source SHA-256 values, exact `lean -j 1 -o ...` commands, elapsed
seconds, maximum RSS and command statuses. It runs direct sequential focused
checks in DAG order and preserves the configured `LEAN_PATH` after appending
the lane's generated object directory. It refuses to start if two Lean
compilers are already active. There is no full-`import Mathlib` invocation.

`check_sources.py` rejects sorry/admit/native_decide/custom axiom/unsafe
constructs, checks the three accepted input hashes, verifies that all internal
imports exist and are acyclic, excludes controls from the production umbrella,
and compares all 96 theorem declarations with exactly 96 audit commands.
`check_axioms.py` then requires 96 named outputs and only
`{propext, Classical.choice, Quot.sound}`; it rejects every warning in the final
log. Warnings encountered during development were repaired at their source,
not globally disabled: twelve unused section-instance warnings received local
`omit` commands; one deprecated simp lemma name and one unused simp argument
were also corrected.

Earlier failed draft logs are retained separately in `logs/` and are not the
claim of success. `logs/FIRST_SUCCESS.from-transcript.txt` preserves the actual
recorded stdout of the first complete 14.042-second, exit-0 run after a later
resource refusal overwrote its convenience log; it is explicitly labelled as
transcript recovery, not a new run. The retained attempt
`attempt-20261218T131623-103211.log` shows five modules passing under severe
load before the outer 180-second deadline; it is not counted as a complete gate.
See `logs/FINAL.log` and `DELIVERABLES.sha256` for the final actual run, not for
estimates or intended commands.

## Cross-reference findings and exact non-claims

The complete source/cross-reference discussion is `SOURCE_AUDIT.md`. In
particular, an E9-to-E10 adapter needs lower-index symmetry: accepted E10's
upper-first formula writes `∂_c Γ^a_{d b}`, whereas literal E9 writes
`∂_c Γ^a_{b d}`. For Christoffel/torsion-free data these coincide; arbitrary
affine coefficient arrays must not be silently identified. E12 is likewise
upper-first rather than E9's lower-lower-upper order.

Still absent: a general smooth metric normal-coordinate theorem; extraction of
an arbitrary metric's full differentiated Levi–Civita connection field;
coordinate covariance; smooth-manifold curvature; second/differential Bianchi;
Bianchi-based conservation; source equation (55); converse flat-coordinate
existence; a physical four-dimensional Lorentzian example; and whole-corpus or
IQGT conclusions. No historical priority claim follows from Lean compilation.

This lane did not edit the corrected E1 source, seed, E6 bibliography, prior
IQGT/UPG/Yamagishi work, attachments, audit/results trees, or another lane's
files. There is no externally certified Palomar status claim.
