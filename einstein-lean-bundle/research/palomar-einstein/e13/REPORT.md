# E13 — selected prior-art anchors and genuine 2-D transport conservation

## 1. Outcome and scope

This lane preserves the accepted E13 sources and adds a substantive integrated development under `research/palomar-einstein/e13/`. It is part of the **provisional local Palomar-style working standard**, not an externally certified Palomar standard.

The new mathematical result is stronger than the retained coefficient-only transport theorem:

- a pointwise ordinary-calculus theorem `PalomarEinstein.E13.hasDerivAt_inner2_zero`;
- global inner-product constancy on $\mathbb R$, `inner2_constant_of_parallelTransport`, with the transported norm as a corollary;
- an exact integer counterexample showing that transposing the curve and tensor lower indices breaks conservation: the fixture satisfies the wrong compatibility and both parallel equations, **fails the correct compatibility**, and has inner derivative $-1$;
- a nonconstant analytic fixture with $g_{00}(s)=e^{2s}$ and transported first components $e^{-s}$, for which the transported inner product is exactly $1+cd$;
- named component-count theorems supporting the Ricci surface-case correction without pretending that Lean proves a printed glyph or a general linear-independence theorem.

All six installed Lean sources elaborate under Lean 4.35.0. The 28-row declaration/axiom ledger passes, with only `{propext, Classical.choice, Quot.sound}` and no final-build warnings. No `sorry`, `sorryAx`, `native_decide`, `admit`, or custom axiom declaration is present.

This is exactly a two-coordinate finite-component/local-calculus development. It is **not** an arbitrary-dimensional theorem, a transport-ODE existence or uniqueness theorem, a smooth-manifold construction, or a global historical-priority judgment.

## 2. Preserved inputs and dependency DAG

The closed swarm `smxs5s3ep` remains unchanged. In particular:

- accepted `Historical/E13/PriorArt.lean` is byte-identical to the old `lean/PriorArt.lean`, SHA-256 `d2cc18f748a4126157c01d15d6e35698d7630c218abc3c0bf92f7cf649ee7dad`;
- accepted `Historical/E13/ParallelTransport.lean` is byte-identical to the old `lean/ParallelTransport.lean`, SHA-256 `b934bff3108088b3520a00544e09670f326d3becf65b11e3d6e0ae8daae488c1`;
- original `scripts/historical_derivations.py` is byte-identical to old `derivations.py`, SHA-256 `15049590af667225aa1d6ea04e6cad2aff06ccfd2063797722142158f9a8dcef`.

The old final synthesis's E13 table listed only `PriorArt.lean`; the accepted old lane also contains the separately compiled transport source above. The new DAG makes that source an explicit dependency instead of dropping it from the integrated scope.

```text
Historical.E13.PriorArt
  -> PalomarEinstein.E13.PriorArt
       -> PalomarEinstein.E13

Historical.E13.ParallelTransport
  -> PalomarEinstein.E13.Transport
       -> PalomarEinstein.E13.Controls
            -> PalomarEinstein.E13
```

There are no cross-lane imports or cycles. P1 owns and has registered `E13PriorArt` with `srcDir = "e13"` in the root Lake configuration and imports `PalomarEinstein.E13` from the root aggregate. M13 did not edit the root manifest. A late negative-control refinement changed the Controls hash after P1's first generated DAG snapshot; that stale root-manifest hash was reported explicitly for regeneration. P1 subsequently regenerated it, and M13 confirmed that the current root `manifests/DAG.tsv` entry is `3b8c9967d46ed2d312757382cd427190e26a90a68cd94035fa6fd08c3f99907a`.

Active environment, verified by both focused scripts and build logs:

```text
Lean 4.35.0, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc
lake toolchain leanprover/lean4:v4.35.0
/opt/mathlib -> /opt/mathlib.4.35.0-56a005855ea1
mathlib HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679
```

## 3. Exact integrated sources

| Module | SHA-256 | Honest layer |
|---|---|---|
| `Historical/E13/PriorArt.lean` | `d2cc18f748a4126157c01d15d6e35698d7630c218abc3c0bf92f7cf649ee7dad` | retained finite Minkowski and rational arithmetic |
| `Historical/E13/ParallelTransport.lean` | `b934bff3108088b3520a00544e09670f326d3becf65b11e3d6e0ae8daae488c1` | retained two-dimensional coefficient cancellation |
| `PalomarEinstein/E13/PriorArt.lean` | `532e387e87cb86cf53208f8e732a7ce6e8972b9e2618d79d97f9a84291c2fefb` | public aliases and named component counts |
| `PalomarEinstein/E13/Transport.lean` | `5533ae91be08b47dc9bf05f5d1b2514c7d77e82f78f15bf5722d17329f9c80c3` | pointwise `HasDerivAt` and global constancy |
| `PalomarEinstein/E13/Controls.lean` | `3b8c9967d46ed2d312757382cd427190e26a90a68cd94035fa6fd08c3f99907a` | exact index counterexample and exponential fixture |
| `PalomarEinstein/E13.lean` | `957e05032fa49e7710e3fbbe6c60bbe1c2b1e88a99c56143bf10894ce0ac148b` | thin aggregate with scope documentation |

`DECLARATIONS.tsv` lists 28 public results, their layers, and their scope limits. `scripts/verify_receipts.py` requires all 28 names to occur in actual `#print axioms` reports and rejects every additional axiom or forbidden source construct.

## 4. Transport theorem: hypotheses and meaning

With `Γ i j l = Γ^i_{jl}`, the retained coefficient layer uses

$$
\frac{dg_{ij}}{ds}
 =\sum_k\left(\sum_m g_{mj}\Gamma^m_{ki}
              +\sum_m g_{im}\Gamma^m_{kj}\right)u^k
$$

and

$$
\frac{d\xi^i}{ds}=-\sum_{j,l}\Gamma^i_{jl}u^j\xi^l.
$$

The inner product is $\sum_{i,j}g_{ij}\xi^i\eta^j$. The coefficient theorem expands exactly four $(i,j)$ terms in `Fin 2` and proves cancellation by commutative-ring algebra.

The new `hasDerivAt_inner2_zero` takes pointwise `HasDerivAt` hypotheses for every metric and transported-vector component at the evaluation point $s$, with derivative values given by the two displayed equations. It then uses the genuine product rule and finite-sum differentiation before invoking the retained coefficient cancellation. It concludes

$$\operatorname{HasDerivAt}\left(s\mapsto\sum_{i,j}g_{ij}(s)\xi^i(s)\eta^j(s)\right)0\;s.$$

The global wrapper requires these componentwise derivative hypotheses at **every** real $t$. Mathlib's mean-value theorem then yields equality of the inner product at arbitrary $a,b\in\mathbb R$. Specializing $\eta=\xi$ proves constancy of the quadratic transported norm.

No metric symmetry, positive-definiteness, nondegeneracy, lower-connection symmetry, fixed signature, or pre-existing smooth-manifold structure is hidden in these statements. The theorem assumes solutions with the required derivatives; it does not construct them.

### 4.1 Negative index control

The exact fixture is

$$g_{ij}=\delta_{ij},\quad dg=0,\quad u=\xi=(1,0),\quad
\eta=(0,1),\quad d\eta=(-1,0),$$

with only $\Gamma^0_{01}=1$ nonzero. It satisfies `WrongMetricCompatibleAlong` and both parallel equations. The transposed compatibility rule returns $dg=0$; the correct rule instead requires $dg_{01}=dg_{10}=1$. The derivative of $g_{ij}\xi^i\eta^j$ is $-1$. Separate compiled theorems establish each fact, including `wrongMetric_not_compatible_with_correct_indices`.

This is a constructive missing-hypothesis repair for the old failed proof attempt, not a style warning and not an assertion that E8's different data layout is wrong.

### 4.2 Nonconstant exact fixture

The second fixture takes

$$g(s)=\operatorname{diag}(e^{2s},1),\qquad
\Gamma^0_{00}=1,\qquad u=(1,0),$$

with all other connection components zero, and vector paths $(e^{-s},c)$ and $(e^{-s},d)$. Componentwise `HasDerivAt` proofs instantiate the general theorem. Independently, `fixture_inner_value` proves the inner product is $1+cd$. This rules out reading the conservation theorem as a constant-metric-only or hypothesis-vacuous example.

## 5. Prior-art and source-fidelity results

`SOURCE_AUDIT.md` gives the complete selected-anchor ledger, edition URLs, current source hashes, and access limitations. The retained conclusions were independently rechecked against the local full sources:

1. Lorentz 1904 supplies coordinate formulas under explicit aether/electron/mass assumptions; it is not Minkowski's four-dimensional interpretation. The scale condition and $dl/dw=0$ occur in §10 pp.823--824, not as a silent initial $l=1$ assumption.
2. Minkowski's 1909 separate offprint supplies the indefinite quadratic geometry, $G_c$, proper time, velocity/acceleration orthogonality, and kinetic energy, while expressly crediting Einstein on equal treatment of $t,t'$.
3. Riemann's Habilitation and *Commentatio* use a positive fundamental form. Neither is silently promoted to Lorentzian GR.
4. Christoffel supplies the algebraic symmetries/cyclic identity; Ricci--Levi-Civita supplies absolute covariant differentiation and metricity; Levi-Civita's later geometric parallelism remains distinct.
5. Grossmann's *Entwurf* presents the Riemann apparatus but leaves the rank-two gravitational candidate and unrestricted covariance unresolved.
6. Hilbert's printed article supplies an invariant variational route with $H=K+L$. It records presentation on 20 November 1915 and explicitly calls the metric potentials first introduced by Einstein. Proof sheets were not read; no submission-date priority verdict is made.

Two source corrections remain precise:

- **Riemann citation:** Ricci--Levi-Civita p.142 and Grossmann offprint p.35 print p.270. In the 1876 collected works p.270 starts the electrodynamics note; the *Commentatio* curvature equations are on pp.381--382. Levi-Civita 1917 p.173 n.2 independently cites those correct pages.
- **Ricci surface dimension:** p.142 prints the surface case with numeral `1` while using $a_{12,12}$ and Gaussian surface curvature. The consistent case is $n=2$. The compiled counts are $0,1,6,20$ for $n=1,2,3,4$. A fresh 400-dpi page render and crops are supplied. Independent OCR layouts retain `= 1` but are unreliable on the italic $n$; the report does not substitute OCR for the crop or claim that arithmetic proves typography.

The normalized Minkowski boost in Lean is a modern formal specialization/strengthening. Curvature-count arithmetic does not formalize the full tensor-symmetry theorem. No IQGT, UPG, Yamagishi, or QGT analogy is used or promoted.

## 6. Cross-reference critique

Retained E8 writes $\Gamma^\tau_{\mu\nu}$ as `Γ x μ ν τ`. Its metricity terms are $\Gamma^\tau_{\sigma\mu}g_{\tau\nu}+\Gamma^\tau_{\sigma\nu}g_{\mu\tau}$, agreeing with E13 after identifying `Γ m k i = Γ^m_{ki}`. E11's `DG ρ μ ν` is a metric-derivative jet, not a connection and must not be conflated with E13's `Γ`. E13 needs no metric-symmetry repair for its own cancellation; E8's separate metric-symmetry assumptions remain necessary for its Christoffel-specific conclusions.

The retained transport failed-build log is preserved in the closed old lane. The new wrong-order fixture gives a mathematical counterexample underlying that failure. The final integrated code consumes the corrected accepted coefficient layer rather than hiding or rewriting the failed history.

## 7. Reproduction and actual run receipts

From the repository root, the focused baseline commands are:

```bash
bash research/palomar-einstein/e13/scripts/build_focused.sh
python3 research/palomar-einstein/e13/scripts/verify_receipts.py \
  research/palomar-einstein/e13/logs/build-focused.log
bash research/palomar-einstein/e13/scripts/check_evidence.sh
```

The build script verifies the exact mathlib HEAD, preserves the configured `LEAN_PATH`, prepends only its own object directory, and runs the six modules **sequentially** with `lean -j 1`. It performs no network operation and writes only to its build directory (default `e13/.build`). The evidence gate hashes all 13 retained primary files, nine reading aids, and the raster evidence, then runs both the original and new SymPy scripts.

Actual final focused receipts:

- `logs/build-focused.log`: six source hashes and commands, every module `exit_status=0`, final `batch_exit_status=0`, all 28 axiom reports clean;
- `logs/receipt-audit.log`: 6 sources, 28 ledger rows, 28 axiom reports, forbidden-construct scan and receipt audit pass;
- `logs/evidence-gate.log`: every hash check OK, symbolic controls pass, `exit_status=0`.

The final default focused batch took 185.19s with maximum reported process RSS 2,597,116 KiB. Its launch check showed two other compiler processes, so it temporarily exceeded the swarm's two-compiler target; this scheduling lapse is disclosed rather than represented as a clean scheduling run. An earlier sequential integrated batch before the one added control theorem took 9.19s and peaked at 2,758,136 KiB. One later Controls-only refinement run took 172.55s under contention and exited 0. No compile failure or timeout is counted as passing.

The source/evidence gate took 0.89s and peaked at 57,856 KiB. The final focused build has no warnings. Earlier draft warnings and failed fixture elaboration are retained only in the member's development logs and are not cited as final evidence.

## 8. Lake integration status and resource discipline

P1's current root `lakefile.toml` includes `E13PriorArt`, and root `PalomarEinstein.lean` imports `PalomarEinstein.E13`. The actual root command

```bash
cd research/palomar-einstein
lake build E13PriorArt
```

was run by this lane and passed. `logs/lake-build-e13.log` records the current six source hashes (including Controls `3b8c…07a`), 8 completed build jobs, `exit_status=0`, elapsed 6.14s, maximum RSS 2,659,944 KiB, no warnings, and all 28 permitted axiom reports. This is a real Lake build of the integrated library, not a relabelling of the focused direct-Lean build. The generated DAG hash was stale when this Lake receipt was produced; P1 subsequently regenerated it and M13 confirmed the current Controls entry, so the integration metadata is now synchronized too.

A separate source-only cold-copy check is recorded in `logs/clean-copy-lake.log`. The new member-owned copy began with zero project `.olean` files; all six copied sources matched the delivered bytes. Running P1's unchanged environment/prebuilt-artifact adapter followed by `lake build E13PriorArt` completed 8 jobs with `exit_status=0`, elapsed 32.86s including preparation, maximum RSS 2,591,552 KiB, and all 28 permitted axiom reports. `repro/lakefile.toml` is the exact minimal configuration used; `repro/README.md` gives the equivalent layout and commands. This was a clean copy, not a fresh git clone, and required no network mutation or write to `/opt/mathlib`.

No parallel Lean jobs were launched by the lane's focused build script. The disclosed launch-time exception is the only known temporary breach of the target concurrency. No dependency installation, toolchain mutation, commit, push, PR, external message, or publication was performed.

## 9. Exact remaining gaps

- No arbitrary-dimensional parallel-transport conservation theorem is claimed in Lean.
- No transport-ODE existence, uniqueness, interval-maximality, smoothness-from-initial-data, or global-frame result is proved.
- No construction of Christoffel symbols from an arbitrary nondegenerate metric and no smooth-manifold/general-covariance bridge is supplied by this lane.
- The weak-static calculation for Grossmann (46), Hilbert's proof sheets, Levi-Civita's complete critical-note expansion, and unlisted alternative-priority literatures remain outside the checked proof scope.
- Minkowski's local hash is proofread transcription HTML, not a complete local facsimile PDF. The second-edition Riemann *Commentatio* is a scholarly transcription here. The local Levi-Civita scan lacks the terminal bibliographic p.205 image.
- Selected anchors in complete retained documents were rechecked; this is not complete mathematical coverage of every section or of the Einstein/prior-art corpus.

The strongest justified statement is therefore: **finite Minkowski/count arithmetic plus exact, genuinely differentiated two-dimensional parallel-transport conservation with explicit counterexamples, accompanied by a bounded source-backed prior-art audit.**
