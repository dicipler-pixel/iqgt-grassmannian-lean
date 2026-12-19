# Source register for the renewed IQGT manuscript

**Purpose.** This separates established literature, newly organized local
mathematics, source-reported formal work, explicit countermodels, and remaining
holes. It is not a global first-in-literature search. `REUSED-known` never means
new priority; `PROVED-new` means proved now in this workspace without a priority
claim. No text in the older reports was edited while preparing the new paper.

## 1. Baseline and corrected project anchors

1. **Corrected layered proposition** — `research/layered-intrinsic-qgt/PROPOSITION.md`,
   SHA-256 `b02e1b94f9479ec0f457c703d842e9a4bb184727882755998a5e2e61fe99abe0`.
   Orthogonal projector/tangent and normalization, induced layers, wall taxonomy,
   Chern continuation, self-adjoint saturation and oblique counterexamples.
   It is a corrected proposition, not a Lean development of its entire theory.
2. **Historical trajectory memo** — `research/trajectory/iqgt-einstein-map.md`,
   SHA-256 read at project start
   `0db1112b3b731a1cd5cc540ef44803a2a076e6d1459b4df694f0ff8e790668b5`.
   It explains object revision versus physical-model revision and v3's withdrawal
   of unrestricted entropy production. Its then-pending Einstein status is
   superseded by (3), not by editing the memo.
3. **Current bounded Einstein integration** — `research/palomar-einstein/REPORT.md`.
   Artifact-free 78-root/546-declaration cold gate under Lean 4.35.0 and mathlib
   HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`. Source-reported existing
   formal work, not evidence that full GR or whole-corpus coverage was achieved.
   The coordinator recovered E10 independently; member m10 and final synthesis
   m15 had no accepted submissions.
4. **Current history artifacts** — `notes/history/{COMPARISON,TRAJECTORY,SOURCES}.md`.
   They separate 1905 operational transformations, checked Minkowski 1909
   geometry, 1913–1916 revisions, current finite/local formal work, edition
   cases and the residual open questions.

## 2. Primary geometry literature actually read for the renewal

The exact primary-body hashes and retrieval boundaries are in
`../sources/{LEDGER.md,source_manifest.json}`. Public arXiv links are here for
identification; the local read versions were checked in context rather than
inferred from metadata.

1. **Avdoshkin–Popov**, *Beyond the Berry Phase: Extrinsic Geometry of Quantum
   States*, [arXiv:2205.15353v1](https://arxiv.org/html/2205.15353v1), submitted
   30 May 2022, HTML SHA-256
   `06a7c508b24295da4f12e0da647ad5be4f376be81540d975fedc0e7f6941c4bb`.
   Eq. 32 is the raw third projector array; Eq. 33 is its Christoffel/symplectic
   split; Eq. 36 is symmetric-$T$, with nondegenerate $\omega$ only needed for
   the inverse-connection statement. The source is not made into a completed
   rank-$k$/non-Abelian hierarchy.
2. **Mitscherling–Avdoshkin–Moore**, *Gauge-invariant projector calculus for
   quantum state geometry and applications to observables in crystals*,
   [arXiv:2412.03637v2](https://arxiv.org/html/2412.03637v2), 22 May 2025,
   HTML SHA-256
   `65184fb9f0d3e50166e82e34e7f003d28ecda6bb0defeeda0b497f454fe85c8d`.
   Eqs. 15,27–30 give the hierarchy and derivative identities; Eq. 31 is
   two-state geometry, not the base-Hessian repair. Eqs. 42–45 separately
   retain matrix $\mathcal Q,F,G$ and warn that $F$ alone need not recover the
   connection $A$. The source does not endorse arbitrary multi-state completion.
3. **Mera–Mitscherling**, *Nontrivial quantum geometry of degenerate flat bands*,
   [arXiv:2205.07900v2](https://arxiv.org/pdf/2205.07900v2), 8 November 2022,
   PDF SHA-256
   `9e9ee49a7168abe60c63c6dd403a53b30d0f0c23f7390ed73382d4d067e538b1`.
   Eqs. 10–12 and supplement D.1 give a signed cross term and the internal
   collapse example; Abelian curvature is additive only with the declared
   conversion $\Omega=iF^{MM}$. D2/Theorem M is a separate general derivation,
   not an attribution of the source equation to the new work.
4. **Mera–Ozawa**, *Kähler geometry and Chern insulators: Relations between
   topology and the quantum metric*, [arXiv:2103.11583v3](https://arxiv.org/pdf/2103.11583v3),
   5 July 2021, PDF SHA-256
   `cb5082f4f911b859a83138d85e031d77833590b9374390474c160dc7a8041b63`.
   Appendix A Prop. 3 supplies the determinant inequality; immersion conditions
   are distinct from automatic two-band saturation and from Chern/non-immersion
   or spectral-continuation statements.
5. **Roy**, *Band geometry of fractional topological insulators*,
   [arXiv:1208.2055v1](https://arxiv.org/pdf/1208.2055v1), 9 August 2012,
   PDF SHA-256
   `4732684b7a623931bb6d98b5fd248a6df14b8f4f135b263ef17c2583cd6e4215`.
   Its determinant inequality is prior art for this bound, but has opposite
   curvature sign in the matched rank-one convention: $B^{Roy}=-\Omega$.
   Later uniform constant-curvature statements are outside the pointwise bound.

### Additional mixed-state primary sources

6. **Hou et al.**, *Local geometry and quantum geometric tensor of mixed states*,
   [arXiv:2305.07597v4](https://arxiv.org/html/2305.07597v4), SHA-256
   `8924261b2f83977ae20afe3e80ef729011e3c72bc663966ec5bd47615d3370d1`.
   **Eq. 41**, not 42, is the Bures pair sum; Eq. 42 concerns purification
   distance. The scalar Uhlmann form in Eq. 77 is not the SLD/mean-Uhlmann
   curvature. Support restrictions apply.
7. **Wang et al.**, *Mixed-state Berry curvature in quantum multiparameter
   estimations*, *Communications in Theoretical Physics* **78**(5), 055105
   (2026), [DOI 10.1088/1572-9494/ae418e](https://doi.org/10.1088/1572-9494/ae418e).
   The actual full official page read was
   `https://ctp.itp.ac.cn/EN/abstract/article/0253-6102/18922`. Eqs. (4),(5),
   (16),(24),(25) pin the SLD/QFI/QGT conventions and the mean-curvature
   terminology in this paper. It supplies no bath or unrestricted rank-boundary
   inference.

## 3. Oscillator ladder sources and normalization

1. **Mitroy–Safronova–Clark**, *Theory and applications of atomic and ionic
   polarizabilities*, [arXiv:1004.3567v1](https://arxiv.org/abs/1004.3567v1),
   20 April 2010; journal DOI `10.1088/0953-4075/43/20/202001`.
   Inspected original 44-page PDF SHA-256
   `2d6cdea53b268c4d402e5cce077842220477654c56a4d9138cbfb4d9aa89c9ad`.
   Original PDF Eqs. (10),(11),(26),(27),(32),(33) supply the Cauchy-moment
   notation, the below-gap expansion, fixed-particle TRK $S(0)=N$ and
   $\beta_0=S(-3)/2$ in that source convention. Newer arXiv HTML renumbering is
   explicitly not substituted for these locators. Hydrogen radial solutions were
   not recomputed here; reported fractions are only checked algebraically.
2. **VOTKP v3.4A §37** and **v2.9 §§20.3.4–20.3.5**, indexed in
   `../moments/SOURCES.md`. These provide the actual fixed-polarization VOTKP
   convention $f_m=2\Delta_m|a_m|^2$, oscillator strengths and changing-charge
   restrictions. Its UPG/higher-order assertions were separately audited rather
   than assumed because a script passes.
3. **Existing `pairSum` infrastructure**, indexed in the bounded cross-project
   sweep (`results/cross-project-mining-2026-12-17/reports/cross-project-keyword-sweep/REPORT.md`).
   Positive-gap log-convexity, exact pair sums and $S(k)=2 pairSum(k+1)$ are
   reused, not presented as new. That previous report did not independently
   rebuild the linked Lean snapshot; `Spectral.lean` remains reported-only here.

## 4. Higher-order and non-Abelian repair boundaries

* The base-Hessian correction used here is
  $\partial_\beta P_\gamma-\Gamma^\delta_{\beta\gamma}\partial_\delta P$,
  a standard connection correction in the cited repair ledger. It is **not**
  MAM Eq. 31. The chosen base connection carries physical/index meaning, not an
  unnamed formal trick to force covariance.
* Non-Abelian loss includes $\mathcal Q,F,G,A$, not merely traceless curvature.
  D4's paired patches share scalar Q but distinct frame representations.
* $Q^\nabla$ is a genuine complex $(0,3)$ form with a declared base connection.
  The purely imaginary residual after the Levi–Civita correction is the extrinsic
  comparator, not a new complete third symmetric QGT.
* Global independence ($g,\Omega$ same everywhere but $E$ different) is **open**.
  Only a local nonzero remainder was established by the qutrit example.
* Bures/SLD/mean-Uhlmann support conventions are essential at density rank
  boundaries. Citing finite-matrix tests is no license to apply full-rank
  formulas through those boundaries.

## 5. Earlier audits and use restrictions

* `results/steelman-second-pass-2026-12-17/reports/ST11-tensor-literature-prior-art/REPORT.md`:
  covariance counterexample and higher-order/mixed-state leads. D7 corrects the
  raw Avdoshkin–Popov locator to Eq. 32; newer body checks retain exact context.
* `results/cross-project-mining-2026-12-17/reports/cross-project-keyword-sweep/REPORT.md`:
  reusable formulas and counterexamples, **only** with their definition and
  proof/access status. Reported-only Lean snapshots were not promoted through
  keyword matches.
* `results/yamagishi-integration-2026-12-17/third-pass/WHAT-WE-LEARNED.md`:
  bounded B-method anchors. Sixteen full texts were read, 44 other records were
  bibliographically limited; Yamagishi is not cited as an IQGT/moment-ladder
  source and no further global campaign is suggested.
* `research/layered-intrinsic-qgt/reports/`: independent previous corrected
  layer/wall analysis. The new moving-layer defect is not used to rewrite
  accepted prior results; it addresses actual moving layer paths as a further
  decomposition.

## 6. Formal versus computational versus ordinary proof

* `../core/Residual.lean` and its copied hash
  `4332ab20b5a9993306a9945234497f2e624be570e8519531120e945bf6dacad6`:
  five abstract residual declarations rebuilt by coordinator and auditor under
  Lean 4.35.0. Only propext, Classical.choice and Quot.sound appear.
* `core_residual_checks.py`, `checks.py`, `check_layers.py`,
  `higher_order_checks.py`, `exact_models.py`, `independent_checks.py`,
  `check_separation.py` and `sources/verify_sources.py`: exact falsification
  support, **not** formal proof of arbitrary physical generality.
* `layers/REPORT.md`, `higher-order/HIGHER_ORDER.md`, `moments/LADDER.md`,
  `calc/REPORT.md`, `notes/history/`: ordinary exact algebraic or differential-
  geometric derivations and source reviews, not computer-proven arithmetic
  certificates for arbitrary spacetime geometry.
* A green build is never a source-fidelity or physical applicability claim.
  Full Lean/Manifold GR, arbitrary non-Abelian covariant third calculus,
  infinite-layer topology, mixed rank-boundary completion, complete chemical or
  entropy laws and global priority remain explicitly open.
