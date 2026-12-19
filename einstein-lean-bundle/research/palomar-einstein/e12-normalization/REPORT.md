# E12 — normalization counterexamples and independent sign/factor referee

## Outcome

Completed the registered direction with a compiled, importable E12 layer and a
passing focused gate. The new work retains the accepted two-index integer
countermodels, adds their explicit connection-order adapter, upgrades the old
SymPy-only off-diagonal certificate to genuine Lean `fderiv` calculations, and
adds three required regression controls plus a newly proved E9/E10 Ricci-sign
interface theorem.

This is finite integer/real algebra and one concrete finite-coordinate calculus
fixture. It is **not a full GR or smooth-manifold formalization**, not an E8
replacement, and not an externally certified Palomar result. The working
standard remains the provisional local one described by P1.

## 1. Strongest new formally proved results

### 1.1 Hypothesis independence and explicit index order

Namespace `PalomarEinstein.E12`, module `NormalizationCore.lean`.

* `torsionFree_does_not_imply_metricCompatible`: upper-first integer `S` has only
  `S^0_01=S^0_10=1`; all torsions vanish, while covariant metric residuals at
  `001` and `100` are `-1` and `-2`.
* `metricCompatible_does_not_imply_torsionFree`: upper-first integer `C` has only
  `C^0_01=1`, `C^1_00=-1`; all residuals against `g=I`, `dg=0` vanish, but
  `C^0_01-C^0_10=1`.
* These refute dropping either hypothesis for an **arbitrary** connection. They
  do not refute metricity or symmetry of the particular Christoffel connection.
* E12 stores `Γ lam mu nu = Γ^lam_{mu nu}`; E8/E11 use lower-lower-upper order.
  `upperFirstOfLowerLowerUpper` and its inverse, both proved inverse maps,
  connect these representations. `torsionFree_reindex_iff` proves the exact
  torsion-free equivalence and `metricResidual_reindex` exposes every residual
  factor in the E8/E11 order. No coordinate transformation theorem is claimed.

The 1916 time-fourth `---+` interval, opposite-sign interval, and three- versus
four-dimensional Kronecker traces are separately evaluated. The `(+---)` E1
layer and E5 imaginary-time layer are not identified with these signs.

### 1.2 Genuine off-diagonal `fderiv` fixture, closing a previous Lean gap

Namespace `PalomarEinstein.E12.OffDiagonal`, module `OffDiagonal.lean`.

For `x : Fin 2 → ℝ` and

```
g(x) = [[1, 2*x 0], [2*x 0, 1]],  det x = 1 - 4*(x 0)^2 ≠ 0,
```

the file proves:

* all four `HasFDerivAt` metric-entry statements and all eight coordinate
  derivative components using actual `fderiv`, not supplied derivative data;
* both explicit matrix inverse identities under `det x ≠ 0`;
* the complete second-kind coefficient formula
  `Γ^0_00 = -4*x 0/det x`, `Γ^1_00 = 2/det x`, every other component zero;
* all eight covariant metric residuals zero under the same invertibility
  hypothesis;
* at the origin `Γ^1_00=2`, while the deliberately unhalved formula gives `4`.

On the stronger domain `|2x|<1`, `positive_definite_minors` proves the two
Sylvester leading minors positive. Nonzero determinant alone is not described
as a positive-definiteness or Lorentz-signature hypothesis. This proves the
concrete two-dimensional function computation only; arbitrary-dimensional
metricity/uniqueness remains E8's separate result.

### 1.3 Required negative controls

Namespace `PalomarEinstein.E12.Controls`, module `RegressionControls.lean`.

* `false_gamma_identity_refuted` consumes the actual corrected seed's
  `EinsteinSteps.lorentzGamma` and proves the old right-hand side is false for
  **every nonzero** `|v|<1`, not only at `1/2`. The correct square-root/gamma
  product squared is `1`.
* `rectangular_frame_counterexample` exhibits `J,H : Matrix (Fin 2) (Fin 1) ℝ`
  with `JᵀH=I₁` but `(HHᵀ)(JJᵀ)=diag(1,0)≠I₂`. Thus one rectangular inverse
  identity alone is insufficient.
* `unrestricted_rms_counterexample` works for every `p>0`. With `D=-1/(6p)`,
  `t=-1`, the diffusion relation holds and `D≠0`, but the unrestricted real
  square-root formula fails: the left radicand is `1/(3p)>0`, while both
  right-hand roots vanish on nonpositive radicands. This justifies, rather than
  re-proves, E2's explicit `0≤t` repair.

The frame and RMS controls are deliberately self-contained so they cannot
inherit the repaired hypotheses being tested. No passing theorem is claimed for
the false forms.

### 1.4 New E9/E10 sign/interface result

Namespace `PalomarEinstein.E12.Conventions`, module `ConventionControls.lean`.

For symmetric inverse `u` and last-pair-antisymmetric `R`, the theorem
`sourceRicci_eq_neg_contractedRicci` proves

```
(∑ α, λ, u α λ * R λ μ ν α) = -(∑ a, c, u a c * R a μ c ν).
```

These are respectively the literal accepted E9 Ricci contraction and the
undifferentiated form of accepted E10 `ricciDerivative`. Only inverse symmetry
and last-pair antisymmetry are needed. The `Fin 2` fixture
`R_abcd=δ_ac δ_bd-δ_ad δ_bc`, `u=δ`, gives modern contracted Ricci `δ_μν` and E9
source Ricci `-δ_μν`; at `(0,0)` the values are `+1` and `-1`, so unqualified
identification is false.

This is an **interface obligation, not an allegation that either lane is
internally wrong**. Any E9→E10 Ricci adapter must carry the explicit sign or a
separately proved curvature conversion. Independently, P9's check that its
(43) jet equals E10's curvature jet requires lower-index/torsion symmetry; the
two issues must not be conflated. This lane supplies no such full adapter.

## 2. Cross-reference findings accepted or bounded

Actual current declarations were inspected read-only:

* E1: original-facsimile outer denominator remains cosine; the sine variant is
  only the Wikisource transcription. The signed sublight domain and `(+---)`
  convention are explicit. No stale original-p.906 error was reintroduced.
* E5: real `x²+y²+z²-c²t²` and complex imaginary-time Euclidean form remain
  separate; the real-coordinate four-square is not called definite spacetime.
* E6: `standardRicciZero` gives `2Kδ`, source `G=-R` is separate, and spatial
  inverse metric in `(-,-,-,+)` is `-δ`; its sign convention needs no merger
  with E10's contraction.
* E7: current controls independently cover both one-sided rectangular failures;
  my tall-frame control is an independent implementation of the right-sided
  case, not a replacement for E7's actual definitions.
* E8: its lower-lower-upper API and polar `r≠0` requirements are respected; the
  E12 off-diagonal example is a distinct fixture, not a competing tensor core.
* E9: current `scalar δ R = -2*R 0 1 0 1` confirms the source-sign boundary.
  Coefficient hypotheses are still not represented as extracted from a general
  normal-coordinate existence theorem.
* E10: its abstract `D e a b c d=(∇_e R)_abcd` and explicit symmetry/Bianchi
  hypotheses are not claimed to come from E9 or from a smooth metric. The Ricci
  sign obstruction above is now an executable counterexample to a naive wrapper.
* E11: `g` covariant, `h` inverse, `D ρ μ ν=∂ρ g_μν`, lower-lower-upper
  connection and capital `einsteinConnection=-upper` are consistent. Degenerate
  data cannot be used interchangeably under dropped inverse hypotheses.

`SOURCE_AUDIT.md` gives the precise mappings and source hashes. `manifests/DAG.tsv`
records the one-way E12 control dependency on P1's historical seed wrapper.

## 3. Actual final files and source SHA-256

All paths in this table are relative to `.ultramath/smxszekzx/m12/`.

| Artifact | SHA-256 |
|---|---|
| `PalomarEinstein/E12/NormalizationCore.lean` | `11f236c27febd5b40a17f60e285f713bec9b82123dc47cc03838e1dc1e9d2a64` |
| `PalomarEinstein/E12/OffDiagonal.lean` | `7330ab3ed1453088ea4a6e569d6f52cffa270bc05b8e367a5c7e35f613b98852` |
| `PalomarEinstein/E12/RegressionControls.lean` | `055df8ee241535b01852cd7c4485b4e28979e328c0a255a429306bb5fec6a330` |
| `PalomarEinstein/E12/ConventionControls.lean` | `9d8a532c883145a8fcee6243d39936c405579e6f93a8b4fce1a228d4f50d6f92` |
| `PalomarEinstein/E12.lean` | `5dce17fb7f7036f7f5d22f4f950b4a053079d75b69cb74f4324c1788d575ef49` |
| `scripts/normalization_checks.py` | `951b31f8fd3322a867bb038385b53fab1943293db4734791203a71c250378c86` |
| P1 `HistoricalSeed.lean` actually consumed | `b5db2f94b6547042ca45ed74c6d5e14baf7a02b95ad7c389b5676b2c4a9532fd` |
| P1 corrected seed actually consumed | `f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946` |

Accepted input baseline hashes are in `manifests/INPUTS.sha256`, including E12
`f6c6b85a…5d78`, corrected E1 `13a27b6a…bf3`, original 1916 scan
`a5e4c818…e58d`, and accepted E2/E7/E9/E10/E11 files actually compared.

## 4. Reproduction actually run

From `.ultramath/smxszekzx/m12/`, with the configured `LEAN_PATH` retained and
`$PWD/build` appended:

```bash
scripts/build_focused.sh
```

Outer receipt: `logs/build-focused-v3.log`, exit 0. Each internal log gives its
exact `lean -j1 -o ...` command, UTC, Lean version, source hash, axiom output,
`/usr/bin/time -v` resources and `exit_status=0`. The two P1 dependencies are
compiled from `research/palomar-einstein/` with their relative input paths but
with output directed to the member build directory. No P1 or prior-lane source
is edited. No Lake dependency resolution, network access, cache download,
toolchain installation or cross-version build is used.

Final receipt checks:

* **Lean:** 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
* **Mathlib:** `/opt/mathlib.4.35.0-56a005855ea1`, full HEAD
  `56a005855ea17e0b0958f73ec801ae140b0a1679`.
* Seven module compilations (four E12 modules and two seed dependencies, then
  the aggregate after the regression controls) all exit 0, plus a separate
  aggregate log and exact Python check. In total there are seven final
  `*-final.log` Lean receipts: core, off-diagonal, convention controls, seed,
  seed wrapper, regression controls, and aggregate.
* `logs/receipt-audit.log`: all environment, input-hash, source-hash, `.olean`,
  exit-status, warning, forbidden-construct and axiom checks pass.
* `manifests/AXIOMS.tsv`: **62 reports**, comprising 57 E12 proofs and five
  retained seed/wrapper proofs, all contained in
  `{propext, Classical.choice, Quot.sound}`. Integer reduction-only results are
  axiom-free except where propositional extensionality is actually reported.
* `logs/normalization-checks-final.log`: exact SymPy/Fraction checks print
  `ALL ASSERTIONS PASSED`; maximum RSS 56,836 KB.
* `manifests/RESOURCES.tsv`: slowest/full run 72.40 seconds under I/O
  contention; largest single-process RSS 2,042,160 KB. Compiles were sequential;
  no resource-limit or timeout failure was converted to a pass.
* `DELIVERABLES.sha256` covers the retained source, scripts, final reports,
  manifests, successful logs and failed diagnostic receipts.

### Failed attempts and linter triage, retained

* `logs/off-diagonal-v1.log` / `v2.log`: genuine elaboration/arithmetic failures
  fixed by explicit scalar derivative types, exhaustive derivative rewriting,
  and exact nonzero determinant forms. `v3.log` is the first direct success;
  `off-diagonal-final.log` is the final packaged `-o` build.
* `logs/convention-controls-v1.log`: successful proof with unused `DecidableEq`
  warning. `omit [DecidableEq ι]` repaired it; `v2.log` and final are clean.
* `logs/build-focused.log`: external seed input was outside Lean's current root;
  the command failed. The driver was corrected to run from P1's root and write
  only into member-owned `build/`.
* `logs/build-focused-v2.log`: all proof compilations succeeded, but the auditor
  rejected two unnecessary-sequencing warnings. Replacing `<;>` with `;` fixed
  both; `build-focused-v3.log` is the clean, final, same-source-set gate.

No warning was suppressed with a global linter disable. Failed logs are not
cited as successful receipts.

## 5. Integration ownership

The five importable member files use the namespaces and paths above.
`manifests/LAKE_ENTRY.proposed.toml` proposes `E12Normalization` with
`srcDir=e12-normalization`; f35/f66 on the swarm board coordinate P1's mirror
and root entry. The DAG is

```
Mathlib/Init ─┬─ NormalizationCore ─┐
              ├─ OffDiagonal ────────┤
              └─ ConventionControls ─┤
Historical.Seed.Electrodynamics      │
  → PalomarEinstein.HistoricalSeed   │
  → RegressionControls ──────────────┴→ PalomarEinstein.E12
```

There is no E8 import or cycle. My tool scope is member-only: I did not edit the
root manifest, root aggregator, another member's directory, or any previous
IQGT/UPG/Yamagishi artifact. The focused member gate is a real build receipt, but
I do **not** claim that P1's root Lake build has incorporated E12 unless P1's
own subsequent receipt establishes it.

## 6. Exact remaining gaps

* No general smooth-manifold argument, coordinate covariance, general metric
  regularity class, normal-coordinate existence theorem, or arbitrary-dimension
  Christoffel extraction is proved by the concrete fixture.
* No E9 normal-coordinate coefficient hypothesis is converted into a derivative
  of a supplied metric by this lane. E9→E10 curvature/Ricci data need an
  explicit symmetry-and-sign-aware adapter; neither full second Bianchi nor
  source equation (55) follows from these counterexamples.
* The integer countermodels can be viewed as constant affine connections on a
  chart, but that smooth interpretation is narrative, not a Lean manifold
  instance. Their metric is algebraic identity data, not a physical signature.
* The source audit is the accepted targeted 1916 reading plus read-only review
  of current declarations, not a fresh full-facsimile or whole-corpus audit.
  Historical priority, unified-field, geodesic, conservation and corpus gaps
  remain with their responsible lanes.
* No clean-clone rebuild of P1's entire aggregate is claimed here. That remains
  an integration/synthesis obligation; this report supplies exact source and
  focused build instructions rather than a substitute green label.
