# E11 — integrated geodesics, conservation, stationarity, and adversarial controls

## Outcome and honest scope

Integrated the accepted E11 development under the provisional local Palomar-style working standard. This is **not** an externally certified Palomar artifact. The production module is `PalomarEinstein.E11`, with an immutable historical source module and a new analytic strengthening. Four final-path Lean modules and the reused exact SymPy script were actually run with Lean 4.35.0. A second build from an empty cold-copy directory also passed.

The strongest result is finite real coordinate algebra plus genuine one-variable calculus. In addition to the accepted pointwise zero-derivative theorem, the new `squaredSpeed_constant_of_affineResidual` proves constancy of squared metric speed on the whole real parameter interval when all inverse, chain-rule, symmetry, differentiability, and affine-geodesic hypotheses hold at every parameter. Nine proved countermodels/falsification checks guard indispensable hypotheses and equation-(67) conventions.

This is not a smooth-manifold geodesic theory, a derivation of the general variation of $\int ds$, an existence/uniqueness theorem, or a weak-field limit with error bounds. Historical source fidelity is separate from compilation: the exact covered equations and the remaining physical assumptions are listed below.

## Ownership, files, and DAG

P1 owns the root manifest and aggregate. This lane edited only its member directory and `PalomarEinstein/E11*` below `research/palomar-einstein/`; it did not edit the root configuration or earlier accepted artifacts.

```text
Mathlib finite matrices/tactics/calculus/interval integrals
  -> PalomarEinstein.E11.Historical.Geodesics
       -> PalomarEinstein.E11.ConservedSpeed (+ Mathlib mean-value theorem)
            -> PalomarEinstein.E11 (production wrapper)
       -> PalomarEinstein.E11.Controls (separate negative gate)
```

There are no inter-lane imports or cycles, and the production wrapper does not import `Controls`. `SOURCE` anchors and actual declarations are machine-linked in `manifests/COVERAGE.tsv` (19 rows). `checks/audit_lane.py` validates those links, seven current source hashes, 25 axiom reports, five principal receipts, four nonempty `.olean` files, and forbidden constructs.

### Input provenance

- Accepted source copied byte-identically: `.ultramath/smxs5s3ep/m11/Geodesics.lean`, SHA-256 `c983293fc688ba5f854bf6749b8139595066aa0efaf6d7d76397ad06eb201f1f`.
- Reused exact check copied byte-identically: `checks/geodesic_examples.py`, SHA-256 `bf2951289ec7963592a86a767977838a7962c5e01f3f29b4264436eaa2b475db`.
- Controlling German 1916 facsimile, 54 pages: SHA-256 `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.
- CPAE volume 6, Doc. 30 scholarly English reprint: SHA-256 `4eed2062fb0bd56bbaa0e333f5d6904454e1f6138b27be10267da912b079b395`.
- Local fresh page-specific text extractions are in `source-audit/`. The facsimile's tensor equations are partly image-only in this text layer. Exact equation glyph fidelity relies on the retained accepted facsimile audit, cross-read with CPAE; the fresh OCR is **not** represented as a new complete glyph certification.

The previous files, reports, and primary sources were left untouched.

## Exact formal results

### 1. Literal covariant/contravariant residual conversion

`EinsteinSteps.Geodesics.sourceCovariantResidual` uses the actual (20d) orientation

$$A_\sigma=\sum_\alpha g_{\alpha\sigma}a_\alpha+[\mu\nu,\sigma]v_\mu v_\nu,$$

while `affineResidual` is $a+h\cdot q$. The lower and raised symbols are Einstein's (21)/(23):

$$[\mu\nu,\sigma]=\tfrac12(D_\nu g_{\mu\sigma}+D_\mu g_{\nu\sigma}-D_\sigma g_{\mu\nu}),\qquad
\{\mu\nu,\tau\}=\sum_\sigma h^{\tau\sigma}[\mu\nu,\sigma].$$

`sourceResidual_zero_iff_affineResidual_zero` explicitly requires both `g * h = 1`, `h * g = 1`, and `∀ μ ν, g μ ν = g ν μ`. Here `D ρ μ ν` is supplied coefficient data representing $\partial_\rho g_{\mu\nu}$; this algebraic definition alone does not assert differentiability.

### 2. Pointwise and global squared-speed conservation

The accepted `hasDerivAt_squaredSpeed_zero_of_affineResidual` gives a genuine `HasDerivAt ... 0 t`. It assumes component `HasDerivAt` for velocity and the metric path chain rule

$$\frac{d}{dt}G(t)_{\mu\nu}=\sum_\rho DG_{\rho\mu\nu}v(t)_\rho,$$

plus metric/inverse symmetry and the affine residual at that parameter.

The new declaration is

`PalomarEinstein.E11.squaredSpeed_constant_of_affineResidual`.

For arbitrary finite `ι` with `[Fintype ι] [DecidableEq ι]`, real matrix paths `G H : ℝ → Metric ι`, a real-parameter supplied jet `DG`, and `v a : ℝ → Vector ι`, it requires, **for every `t : ℝ`**:

1. component-wise `HasDerivAt` of `G` with derivative `∑ ρ, DG t ρ μ ν * v t ρ`;
2. component-wise `HasDerivAt` of `v` with derivative `a t`;
3. `G t * H t = 1` and `H t * G t = 1`;
4. `G t μ ν = G t ν μ` and `DG t ρ μ ν = DG t ρ ν μ` for all indices;
5. `affineResidual (H t) (DG t) (a t) (v t) = 0`.

It concludes, for any real `s t`,

$$\operatorname{squaredSpeed}(G(s),v(s))=\operatorname{squaredSpeed}(G(t),v(t)).$$

The proof applies Mathlib's mean-value constancy theorem to the everywhere-zero ordinary derivative. `H` and `DG` may vary with the parameter; no smoothness of `H` itself is hidden. No Lorentzian signature, positivity, non-nullity, compactness, geodesic existence, or global manifold chart is assumed. In an indefinite metric this algebraic constancy is not by itself a causal-classification theorem.

### 3. Constant-metric fixed-endpoint integrated stationarity

The retained `hasDerivAt_flatAction_zero_of_fixedEndpoints` concerns the **constant-metric quadratic action**

$$\mathcal A(\varepsilon)=\int_l^r\sum_{\mu\nu}g_{\mu\nu}(c_\mu+\varepsilon w_\mu)(c_\nu+\varepsilon w_\nu)\,dt.$$

It proves a derivative at $\varepsilon=0$, not an uninterpreted Euler symbol. Hypotheses are componentwise `HasDerivAt η w` for all indices and parameters, interval integrability of the constant, cross, and quadratic terms, and `η l = η r = 0`. The proof first integrates the exact quadratic polynomial, then evaluates the cross term as a total derivative. It is not stationarity of the general metric's $\int ds$ and does not discard the second-order term.

### 4. Capital Gamma and the already-truncated (67)

`einsteinConnection` records $\Gamma^\tau_{\mu\nu}=-\{\mu\nu,\tau\}$. `affineResidual_zero_iff_einstein_motion` is only the algebraic conversion to (46); §13's general free-particle law remains an assumption. `newtonian_truncated_motion` assumes exact time-only unit velocity, vanishing time derivatives of the time-time component, diagonal inverse rows, and `h τ τ = -1`. It obtains exactly

$$a_\tau=-\tfrac12D_\tau g_{\mathrm{time},\mathrm{time}}.$$

The four-dimensional fixture uses zero-based `Fin 4`, time index `3`, and $(-,-,-,+)$. The supplied `weakDerivative4` is a pointwise jet fixture, not falsely claimed to be the derivative of a constant matrix field. No omitted-term estimate is provided.

## Negative regression controls

All controls are kernel-checked propositions, not expected compiler failures.

| Guard | Concrete result |
|---|---|
| Degenerate inverse data | In `Fin 1`, zero `g=h`, zero derivative, unit acceleration and zero velocity give literal covariant residual zero but nonzero affine residual. |
| Literal (20d) metric symmetry | For $g=\begin{pmatrix}0&1\\0&0\end{pmatrix}$, zero `D`, $a=(1,0)$, $v=(1,1)$, matrix-form `covariantEL` is zero but the literal source residual is nonzero. |
| Speed metric symmetry | The same asymmetric fixture has nonzero `speedDerivative`, refuting a symmetry-free conservation generalization. |
| Wrong (67) sign | At the accepted nonzero fixture with `q=1`, the true connection value is $-1/2$, not $+1/2$. |
| Wrong (67) factor | That same value is not $-1$. |
| Fixed endpoints | A constant one-dimensional variation has nonzero integrated `actionCross` on $[0,1]$; fixed endpoints cannot be dropped. |

The asymmetric metric is also proved not symmetric. Together these explain why the apparently redundant symmetry and inverse hypotheses in the accepted statements are mathematically necessary.

## Source and cross-lane audit

The German journal pages and CPAE were compared at the exact anchors:

- §9 pp. 790–792: the source requires **nicht $ds=0$** before arc-length parametrization. The general variation and non-null branch are not silently replaced by the flat quadratic-action theorem.
- §13 p. 802: capital $\Gamma$ is the negative Christoffel brace; Einstein explicitly writes an **Annahme** that the covariant system also describes free motion without a finite special-relativistic region. Coordinate algebra does not prove this physical postulate.
- §21 pp. 816–817: small metric deviations, slow motion, and quasistaticity are separate approximations. Lean handles only the exact coefficient algebra after truncation.

Cross-reference against accepted E8 `TensorCore.lean` found the same h/g roles and Christoffel order: `coordDeriv (fun y => g y μ σ) x ν` matches `D ν μ σ`; both use the same factor `$1/2` and inverse contraction. E12 independently records time fourth and $(-,-,-,+)$. E1's $(+---)$ boost convention is not imported or identified with this layer.

## Reproducible execution and resources

Environment actually used:

- Lean **4.35.0**, compiler commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Active `/opt/mathlib` resolves to `/opt/mathlib.4.35.0-56a005855ea1`, full HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- Normal configured `LEAN_PATH`, with only the lane build directory appended. No dependency update, toolchain installation, network mutation, or write to `/opt/mathlib` was used.

From `research/palomar-einstein/`, run:

```bash
PalomarEinstein/E11/checks/build_lane.sh
python3 PalomarEinstein/E11/checks/audit_lane.py
```

The build driver executes sequential commands of the exact form

```text
lean -j 1 -o <lane-build-module.olean> <final-source-path.lean>
python3 PalomarEinstein/E11/checks/geodesic_examples.py
```

Full expanded commands and input hashes precede every result in `logs/`.

| Final receipt | Exit | Elapsed s | Maximum RSS KiB |
|---|---:|---:|---:|
| `01-historical.log` | 0 | 3.19 | 3,130,424 |
| `02-conserved-speed.log` | 0 | 1.35 | 3,102,680 |
| `03-production-wrapper.log` | 0 | 1.25 | 3,090,952 |
| `04-controls.log` | 0 | 1.65 | 3,112,496 |
| `05-symbolic.log` | 0 | 0.43 | 56,844 |
| `06-local-audit.log` | 0 | — | — |

Only one Lean compiler ran at a time. The SymPy output independently recomputed polar Christoffel coefficients, both residuals, speed conservation, and the static 4D exact-inverse sign, ending `ALL EXACT COMPONENT CHECKS PASSED`.

`07-cold-rebuild.log` and `08-cold-audit.log` record a separate build after copying only the final E11 source/scripts/manifests to an empty member-local directory. Both statuses are zero. This is a cold-copy **lane** rebuild, not a claim of a whole-project clean clone.

**Root Lake aggregation:** P1 was given the exact module/root request in board finding `f15`. The receipts above are direct final-path builds; see the final integration addendum below for any root-Lake status. No root-Lake success is inferred from these direct builds.

## Axioms, forbidden constructs, and linter triage

`03` production and `04` controls use only the accepted historical and new declarations. The final local audit found 25 printed axiom reports: 14 historical key declarations, two new conservation declarations, and nine controls. Every list is contained in `{propext, Classical.choice, Quot.sound}`. No final source contains `sorry`, `sorryAx`, `native_decide`, `admit`, `unsafe`, or a custom `axiom` declaration. The wrapper has no additional axioms.

An earlier staging-only control had a type error from supplying a path where a velocity was expected. Its failed log remains in the member directory and is not an accepted receipt. The repaired final fixture compiles without `sorryAx`.

The byte-preserved historical source has non-fatal warnings only: two unused section-instance warnings (`sum_three_rotate`, `metric_compatibility`), four unused simp arguments, and redundant/unnecessary tactic combinators around two conversion proofs. They do not alter statements, proofs, axioms, or resource bounds. They were left visible and triaged rather than changing the accepted historical hash. The new conservation and final control modules produce no linter warnings.

## Main hashes

See `manifests/SOURCES.sha256` for machine verification. Principal values:

| File | SHA-256 |
|---|---|
| `PalomarEinstein/E11.lean` | `edb72a3faf5ad82fe27293f2bfa57a9ac004a6d441f8799575c35da0042ce727` |
| `PalomarEinstein/E11/Historical/Geodesics.lean` | `c983293fc688ba5f854bf6749b8139595066aa0efaf6d7d76397ad06eb201f1f` |
| `PalomarEinstein/E11/ConservedSpeed.lean` | `e97e4a394d8835a94e4b54fc7b9412a9bcc1fe59efb9e51dfa4559844fd141d8` |
| `PalomarEinstein/E11/Controls.lean` | `46d49af14e6a5ba59fc137dfa30fbb7640252dc21cd75fe49c5cc753167a1d3a` |
| `PalomarEinstein/E11/checks/build_lane.sh` | `0dad62ddaac2740aa45e79cd60917b631b48fad61e41aa319e1dedf7cfbb57ce` |

`DELIVERABLES.sha256` records the final report, sources, scripts, manifests, receipts, source-audit extracts, and generated `.olean` artifacts.

## Exact unproved remainder

1. The general variation of $\int w\,d\lambda$, including $w^2=g_{\mu\nu}\dot x_\mu\dot x_\nu$, the square-root/non-null branch, admissible variations, partial integration, and the derivation of (20b)–(20d).
2. General variable-metric quadratic-action Euler–Lagrange equivalence and any converse from stationarity to geodesic motion.
3. Identification of `v,a` with derivatives of a coordinate path in an ode theorem, geodesic existence/uniqueness, maximality, smooth-manifold covariance, or intrinsic causal interpretation.
4. Arc-length and null-geodesic parametrization; the new global constancy theorem presupposes its curve and hypotheses and supplies neither.
5. Weak-field/slow-motion asymptotics, discarded-term bounds, time-reparametrization estimates, and an actual Newtonian limit.
6. The physical free-particle postulate of §13 remains a source assumption, not a theorem derived here.
7. No curvature, field-equation, Bianchi, corpus-completeness, IQGT/UPG, or full general-relativity claim is made.

The accepted historical scope is therefore preserved, strengthened by global constancy under precisely quantified hypotheses, and guarded by concrete counterexamples rather than promotional labels.
