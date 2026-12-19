# P5 / E4–E5 — integrated trace, perihelion, and Lawson layer

## Outcome and precise scope

This lane integrates the accepted E4/E5 results into 12 finite-component Lean modules under `research/palomar-einstein/e4-e5-historical/`, following the **provisional local Palomar-style working standard**. That standard is not an externally certified Palomar standard; no upstream Palomar repository or pin is asserted.

The strongest result is a small acyclic library of real matrix, coefficient, and coordinate results with concrete counterexamples—not a manifold formalization of GR, a general covariance theorem, or a complete Einstein corpus. The production aggregates are `PalomarEinstein.E4` and `PalomarEinstein.E5`; declarations use `PalomarEinstein.E4` and `PalomarEinstein.E5Lawson`.

New beyond the accepted baseline are:

* a dimension-generic inverse-metric contraction theorem and a proved Fin-2 failure of the four-dimensional trace-reversal implication;
* an explicit component-order bridge requiring inverse-metric symmetry, plus a nonsymmetric Fin-2 counterexample;
* the turning-point sum and its substitution into perihelion (13), with all denominator hypotheses;
* a direct theorem that a real rank-five array both symmetric and alternating vanishes, so the nonzero symmetric witness is not alternating;
* a modular Lawson DAG, an exact rational Fizeau nonidentity, real-versus-imaginary-time and off-diagonal-factor controls, and Appendix coefficient/null-cone non-uniqueness controls;
* machine-linked source/declaration coverage and raw electronic-glyph audits.

## Ownership and dependency DAG

P1 owns the root manifest and aggregate. This lane edited only its member directory and `research/palomar-einstein/e4-e5-historical/`; it did not alter earlier accepted artifacts, another lane's files, or the root configuration. Exact module roots and imports were posted to P1.

```text
Mathlib trace/tactics
  -> E4.Contraction
       -> E4.TraceReversal
            -> E4.DimensionControls
  -> E4.Perihelion                    (independent)
  -> E4.FoundationCorrections         (independent)
  -> all four branches -> E4

Mathlib real sqrt/complex/tactics
  -> E5.Lorentz
       -> E5.Measurements
       -> E5.Fizeau
       -> E5.Conventions
       -> E5.AppendixControls
  -> all five -> E5
```

No cross-lane or circular imports occur. The thin aggregates import the real mathematical modules; this is not an empty green skeleton.

## Accepted input provenance

The prior files remain unchanged and are evidence, not a new API imposed by fiat.

| Accepted input | SHA-256 |
|---|---|
| `retained/E4/November1915.lean` | `806fc4ef3ca78cbe5c510b5326dfcdd33e03e0370d5d14c2981d44dae5c77999` |
| `retained/E4/PerihelionAlgebra.lean` | `baeda39b57ad7a7250ccb2c3d28c9095362d25306f4f14faa20cbba8ea170184` |
| `retained/E4/FoundationTextCorrections.lean` | `31bbdf65d8eb56e748f433828a08e8d1a905a31d8316a210ee30d0986269b77b` |
| `retained/E5/Lawson.lean` | `2b79e91880a3f7fb7818505bfcade36fdfc637cfabdf4ff5223b9b9ebf8d4ea5` |
| previous E4 `checks/perihelion.py` | `6a746c74814407a0c5f5473758afe042f0e135ba53008296f1a1eb3f36e7fdf4` |
| previous E4 `checks/foundation.py` | `9b86de39506429b802e11f0ac15b5cb504803687674071473d6ca1a40053d301` |

Controlling original scans actually rehashed are 18 November 1915 (`63195c91…bd0e`), 25 November BBAW (`6869b93a…78b9`), the 1916 Annalen article (`a5e4c818…fe58d`), and the separate 1921 Henry Holt Lawson facsimile (`39e74de0…0538a`).

## Main formal results and hypotheses

### 1. Four-dimensional trace reversal

`contract h A = Matrix.trace (h * A)` means $h^{ij}A_{ji}$. `contract_of_inverse` proves that `h * g = 1` implies contraction of `g` is `Fintype.card ι`, with no signature, symmetry, or positive-definiteness assumption. `november25_iff_modernTraceReversed` proves

$$B=-\kappa(T-\tfrac12gT)\quad\Longleftrightarrow\quad B-\tfrac12gB=-\kappa T$$

for real Fin-4 matrices, using precisely `h * g = 1`. The scalar $T$ and $B$ denote the defined matrix contractions. There is no trace-free-matter assumption and no claim that `B` has already been constructed as the full curvature tensor of 1916 (44).

The source anchor is 25 November 1915 p. 845 (2a)/(6), repeated by 1916 (53). The second display is a **modern algebraic rewriting**, not a typographical transcription of (53). A Fin-2 fixture (`h=g=T=1`, `B=0`, `kappa=1`) satisfies the source equation but makes the proposed modern equation $0=-I_2$; dimension four is therefore essential.

`contract_eq_componentContraction_of_symm` records an extra source-fidelity distinction. The literal component contraction is $\sum_{ij}h^{ij}A_{ij}$. It agrees with `trace (h*A)` when `h i j = h j i`; this inverse-metric symmetry is not needed by the bare algebraic equivalence. `contraction_order_needs_inverse_symmetry_control` uses only `h₀₁=A₁₀=1` in Fin 2, obtaining respectively 1 and 0. Historical scalar identification must not be silently extended to arbitrary nonsymmetric arrays.

### 2. Perihelion coefficient algebra

`restored_prefactor_first_order` retains the exact identity

$$(1+\alpha S/2)(\pi+\alpha\pi S/4)=\pi(1+3\alpha S/4)+\alpha^2S^2\pi/8.$$

`literal_prefactor_first_order` instead gives $5/4$ and remainder $\alpha^2S^2\pi/4$. This isolates the printed intermediate factor-$1/2$ gap on p. 838; it is not a counterexample to GR. `literal_minus_restored_leading` and the rational `perihelion_first_order_coefficients_distinct` guard against treating the difference as notation.

`perihelion_turning_point_sum` proves

$$1/[a(1+e)]+1/[a(1-e)]=2/[a(1-e^2)],$$

assuming `a`, `1+e`, `1-e`, and `1-e^2` nonzero. `perihelion_eq13_of_rootSum` substitutes that sum into the explicitly truncated first-order angle to obtain (13). `perihelion_eq13_eq14_of_kepler` proves (13) = (14) under $\alpha T^2c^2=8\pi^2a^3$ with `a,T,c,1-e^2` nonzero. No elliptic integral or asymptotic error bound is hidden in these ring/field identities.

### 3. Symmetric versus alternating rank

`nonzeroSymmetricRankFive_symmetric` gives a constant nonzero real rank-five array in four dimensions, refuting the literal German p. 784 wording about symmetric tensors of rank greater than four. `alternating_rankFive_dimensionFour` proves the correct alternating replacement via repeated indices and a swap. `symmetric_and_alternating_rankFive_eq_zero` and `nonzeroSymmetricRankFive_not_alternating` distinguish the two hypotheses directly.

### 4. Lawson coefficient and coordinate layer

The accepted scope is preserved in smaller modules:

* `appendixI_coefficients` assumes `c>0`, `|v|<c`, `a>0`, the moving-origin relation, and reciprocal unit-rod equation (7b); (7b) and the positive root are not derived from the null cone.
* `sourceBoost_eq_boost`, `boost_interval`, and `positive_light_ray` cover (5)–(11a) and the direct Section XI ray calculation in real signature $(+,+,+,-)$.
* `relativity_of_simultaneity`, `moving_rod_length_contraction`, and `coordinate_time_of_proper_time` retain endpoint/time orientation and signed sublight/nonzero hypotheses.
* `addVelocity_unique` and `boost_worldline_velocity_addition` require $1+vw/c^2\ne0$. `fizeau_first_order_remainder` retains the exact $-v^2w/c^2$ term; `fizeau_refractive_index` explicitly uses $c,w\ne0$ and $n=c/w$.
* `imaginary_time_identity` is complex-valued. `real_minkowski_not_euclidean` evaluates $-1\ne1$ for the real temporal unit event, preventing a real positive-definite interpretation.
* `gaussianLineElement2` is a covariant quadratic coefficient form, not an inverse metric. `gaussian_offDiagonal_factor_two_control` distinguishes 2 from the missing-factor value 1.

`lightCoefficient_sq_sub` proves $a^2-b^2=\lambda\mu$. Under the literal electronic omission `mu=1`, reciprocal-rod product `lambda*mu=1`, and the moving-origin relation, `omitted_mu_forces_zero_velocity` forces `v=0`; the omission cannot derive a nonzero boost. `doubleScaling_nullCone_not_interval` proves double scaling preserves all null vectors while changing a spatial unit interval from 1 to 4. `reverseTime_interval` preserves even the full interval. Hence neither null-cone nor full interval preservation alone selects the displayed standard boost.

`manifests/coverage.tsv` gives the declaration-to-module/source-anchor/layer/hypothesis/status ledger and is checked by the gate.

## Source and edition audit

The exact retained sources were read; no previous report was edited.

1. **Original scans versus electronic transcription.** The 1915/1916 scans above remain the controlling journal witnesses. The p. 784 text layer was used only for page navigation, not as a new scan-glyph certificate. The accepted original-facsimile reading and the proved component algebra support the symmetric/alternating correction. Likewise the exact Mercury identities are not inferred from damaged OCR.
2. **Lawson editions remain distinct.** PG #5001's catalogue says Methuen 1920; its electronic HTML has modern editorial revisions. PG #30155's catalogue and internal metadata identify the revised Methuen 1924 edition. The local 196-page Henry Holt facsimile is 1921 (copyright 1920), not an untouched Methuen 1920 scan. No exact first-1920 facsimile equivalence is claimed.
3. **Raw electronic glyphs checked directly.** `audit_sources.py` verifies the actual SVG titles and MathJax IDs: #5001 Appendix I (4) retains mu; `display-f428` literally repeats `a` rather than `b`; `display-f137` puts `t'` on the left; `display-f315` has a second equals rather than plus; `display-f518` literally has `e²` and no `c` glyph in the denominator; `display-f546` uses `v`, not Greek nu. These are direct vector-glyph checks, not OCR inferences.
4. **PG #30155 defects.** Its Appendix I (4) omits mu while the following paragraph introduces lambda and mu; the accepted audit separately documents its final `z→x` substitutions. Its #30155 image and the 1921 print comparison distinguish intended equations from electronic damage.
5. **Printed cross-reference.** Section XXVII says “according to Section XXI” for nonconstancy of light; the actual statement is in Section XXII (`chap22.p07`). This error is also in the accepted 1921 print audit, not blamed solely on Gutenberg.
6. **Bibliographic/access holes.** Appendix IV's later material is not naively assigned to 1920; Appendix V is absent from #30155. German 4 November 1915 p. 786 remains the previously documented facsimile access hole, not silently marked complete here. No whole-corpus claim is made.

`audit/` preserves source notes and `logs/source-audit.log` gives machine results.

## Cross-lane inspection

Read-only comparison with E9's `scalar` and `ricci` found the same-order component contraction described above; E9's Ricci-symmetry theorem itself includes an inverse-symmetry premise. E4 therefore exports no unqualified identification between arbitrary matrix arrays and E9 curvature scalars. E11 independently requires both matrix inverse identities and metric symmetry for its literal covariant/contravariant residual conversion, and has explicit degenerate/asymmetric countermodels. These are consistent conventions, not newly created inter-lane dependencies. E5's real $(+,+,+,-)$ and complex $ict$ conventions are not conflated with the GR $(-,-,-,+)$ layer or E1's $(+---)$ layer.

## Reproducible commands, resources, and axioms

Environment actually used:

* Lean `4.35.0`, compiler commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
* `/opt/mathlib` resolves to `/opt/mathlib.4.35.0-56a005855ea1`, full HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`.
* Normal configured `LEAN_PATH`, with only the lane build directory prepended for project modules. No dependency update, network mutation, new toolchain, or write to `/opt/mathlib`.

From the integrated lane directory:

```bash
cd research/palomar-einstein/e4-e5-historical
./checks/build-focused.sh
python3 checks/audit_sources.py
python3 checks/check_gate.py
python3 ../../../.ultramath/smxs5s3ep/m4/checks/perihelion.py
python3 ../../../.ultramath/smxs5s3ep/m4/checks/foundation.py
```

The build script uses one compiler at a time and exact commands `lean -j 1 -o <build-focused/module.olean> <final-source.lean>`. `logs/focused-build.log` prints every expanded command, current source SHA-256, exit status, per-module resource use, Lean version, and `#print axioms`. The build was deferred once while two other Lean compilers were active, respecting the at-most-two swarm target.

Every public declaration in the coverage ledger has its own permitted-axiom receipt. There are no `sorry`, `sorryAx`, `admit`, `native_decide`, custom axioms, or hidden semantic substitutions. Development failures are not counted as passing artifacts: an initial direct import lacked a project `.olean`; two proof drafts failed before repair; an early gate assertion miscounted the script status and was replaced by an anchored count. Final receipts are the files named here, not failed exploratory logs in the member directory.

The inherited Fizeau unused-variable warning was removed by constructing and using `c/w ≠ 0`; the final focused log is warning-free. The few successful pre-integration receipts used different early hashes and are retained separately in the member directory.

The unchanged numerical scripts pass: repaired/literal coefficients tend to 0.75/1.25, both Mercury formulas give 42.983391927 arcsec/century with modern rounded inputs and enforced Kepler relation, and the light-deflection integrals give $-2\alpha/\Delta$ (1.751243281 arcsec at the rounded solar limb). These are consistency checks, not analytic proofs or historical-data verification.

`logs/gate.log` independently checks module statuses, 69 permitted-axiom blocks, 37 ledger/receipt rows, seven required negative controls, forbidden constructs, 15 acyclic internal import edges, and 16 current source hashes. The final in-place module times sum to 16.99 s with maximum RSS 2,572,908 KiB. Root Lake aggregation is P1's responsibility; root-Lake status is listed separately in an addendum and is not inferred from direct focused builds. In particular, earlier `integration-e4e5-e7-lake.log` input hashes predate the symmetry/order bridge and `addVelocity_unique` receipt, so that earlier successful root build is not cited for the final sources.

A genuinely empty lane cold copy was then created with only `PalomarEinstein/`, `checks/`, `manifests/`, `REPORT.md`, and `audit/`—no `.olean` or `logs/` files. All 12 modules rebuilt there; the cold gate and source audit passed. Cold module times sum to 18.00 s with maximum RSS 2,585,352 KiB. `logs/cold-focused-build.log`, `cold-gate.log`, and `cold-source-audit.log` preserve the actual receipts. The temporary build tree was removed after verification; this is a lane-level cold-copy check, not a claim of a whole-project clean clone.

### Root-Lake target addendum

From `research/palomar-einstein/`, the exact command

```bash
HTTP_PROXY=http://127.0.0.1:9 HTTPS_PROXY=http://127.0.0.1:9 \
ALL_PROXY=http://127.0.0.1:9 lake --rehash --no-build build E4E5Historical
```

exited 0 (`All targets up-to-date (14 jobs)`) in 0.16 s, maximum RSS 106,516 KiB. `--rehash` checks current inputs and `--no-build` forbids creating stale substitute artifacts; the log includes all 69 permitted-axiom reports, both new contraction-order results, and the final source hashes. It is a strict current-root-artifact verification, **not** relabelled as a fresh cold root build. `logs/root-lake-e4e5.log` preserves the receipt. Fresh elaboration is independently established by the direct focused and empty-cold-copy builds above. P1/P15 own whole-aggregate and whole-project cold verification.

## Strongest justified statement and exact unproved remainder

The integrated artifact formally establishes the listed finite-dimensional algebraic and coordinate statements, including their domain, inverse, denominator, dimensional, and symmetry assumptions, and proves concrete counterexamples to tempting strengthenings. It preserves the accepted source distinctions and modularizes them into a checked DAG.

Still unproved or unavailable:

1. a uniform $O(\alpha^2)$ elliptic-integral estimate as $\alpha\to0_+$, root perturbation/positivity, and derivation of orbit equation (11) from the metric/geodesic/field equations;
2. the full curvature construction behind 1916 (44), covariance, conservation/Bianchi, and any inference from finite trace algebra to the full Einstein equations;
3. general affine/orthochronous Lorentz classification from null-cone preservation and all physical/experimental derivations merely reported by Lawson;
4. smooth-manifold/intrinsic formulations, arbitrary-coordinate regularity, and physical interpretation of the finite Gaussian coefficient form;
5. untouched first-1920 Lawson facsimile equivalence, exact provenance of every later appendix printing, Appendix V access, German p. 786 facsimile access, or whole-corpus coverage;
6. any IQGT/UPG/Yamagishi claim by analogy with these GR metrics. None is made.

