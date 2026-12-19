# D4 bounded source and evidence ledger

Read/re-read 2026-12-18. Equations below were inspected in genuinely accessible
full text, not inferred from abstracts, snippets, or equation images. This is a
narrow source check supporting [HIGHER_ORDER.md](HIGHER_ORDER.md), not a global
novelty campaign and not another Yamagishi search.

## 1. Avdoshkin–Popov, arXiv:2205.15353v1

A. Avdoshkin and F. K. Popov, *Beyond the Berry Phase: Extrinsic Geometry of
Quantum States*, <https://arxiv.org/html/2205.15353v1>, 30 May 2022.

Full archived HTML re-read at printed §§IV–V. SHA-256
`06a7c508b24295da4f12e0da647ad5be4f376be81540d975fedc0e7f6941c4bb`.
The same version and hash are recorded by D7 in
`research/iqgt-ladder/sources/source_manifest.json`.

* Eq. (23) gives the lowered Christoffel formula for the pulled-back metric.
* Eqs. (30)–(32) give the projector hierarchy and exactly the raw third array
  $\operatorname{tr}[P(\partial_\alpha P)(\partial_\beta\partial_\gamma P)]$.
  Citing only Eq. (36) for that array would be imprecise.
* Eq. (33) identifies its real part with the Christoffel symbol and its
  imaginary part with $\widetilde\Gamma$.
* Eqs. (34)–(36) distinguish the symplectic connection and the fully symmetric
  tensor $T$. The inverse-$\omega$ construction requires nondegeneracy, while
  the text explicitly says the definition through (36) alone does not.
* §V concerns pure-state maps to $\mathbb CP^n$. It is not by itself a complete
  rank-$k$, multi-projector, or non-Abelian hierarchy.

**Priority correction made during this lane:** the inverse-metric formula
$\Gamma^\delta_{\beta\gamma}=g^{\delta\varepsilon}
\operatorname{Re}Q_{\varepsilon;\beta\gamma}$ is a direct consequence of Eq.
(33), not a claimed new theorem.

## 2. Mitscherling–Avdoshkin–Moore, arXiv:2412.03637v2

J. Mitscherling, A. Avdoshkin, and J. E. Moore, *Gauge-invariant projector
calculus for quantum state geometry and applications to observables in crystals*,
<https://arxiv.org/html/2412.03637v2>, 22 May 2025.

Full archived HTML re-read at §§II.1–II.7. SHA-256
`65184fb9f0d3e50166e82e34e7f003d28ecda6bb0defeeda0b497f454fe85c8d`.

* Eq. (15) gives the raw hierarchy in the single-nondegenerate-band section;
  Eqs. (16)–(17) fix $Q=g-i\Omega/2$.
* Eq. (27) gives the raw third array. Eqs. (29)–(30) give exactly the signed
  metric and curvature derivative identities reproduced algebraically in D4.
* Eq. (31) contains both a second derivative and a product of three first
  derivatives in a multi-state construction. It is not cited as the base-Hessian
  coordinate repair.
* Eqs. (42)–(45) define matrix $\mathcal Q$, $F=i(\mathcal Q-\mathcal Q^T)$, and
  $G=(\mathcal Q+\mathcal Q^T)/2$ in compact schematic notation. D4 uses the
  precise parameter-swapped forms printed in the paper. Eq. (46) motivates
  scalar invariants beyond the basic trace.

The HTML `alttext` for Eq. (28) contains index text that is not needed in D4.
No malformed or ambiguous glyph was repaired by guessing; D4 uses only (27),
(29), (30), and the explicitly read matrix definitions.

## 3. Hou et al., arXiv:2305.07597v4

X.-Y. Hou et al., *Local geometry and quantum geometric tensor of mixed states*,
<https://arxiv.org/html/2305.07597v4>.

Full archived HTML re-read at §§III.3–III.5 and III.7. SHA-256
`8924261b2f83977ae20afe3e80ef729011e3c72bc663966ec5bd47615d3370d1`.

* Eq. (41) is the Bures pair sum with denominator $\lambda_i+\lambda_j$.
* Eq. (42) is instead the purification-distance definition.
* Eq. (67) compares the Uhlmann metric restriction with the Bures metric in the
  paper's own setting.
* §III.7 explicitly distinguishes the matrix Uhlmann curvature from its scalar
  **Uhlmann form**. Eq. (77) gives the latter as zero after using its
  finite-dimensional trace-preserving identities. D4 does not identify this
  with the SLD/mean-Uhlmann curvature.

The full-rank denominators are not applied by D4 at rank-changing points. The
older Bures/Uhlmann originals were not re-read; no first-publication priority
claim is based on this modern source.

## 4. Wang et al., official journal full text

Xiaoguang Wang, Xiao-Ming Lu, Yunbo Zhang, Libin Fu, and Shu Chen,
*Mixed-state Berry curvature in quantum multiparameter estimations*,
*Communications in Theoretical Physics* 78(5), 055105 (2026), DOI
[10.1088/1572-9494/ae418e](https://doi.org/10.1088/1572-9494/ae418e).
The actual official page fetched was
<https://ctp.itp.ac.cn/EN/abstract/article/0253-6102/18922>, returned HTTP 200
on 2026-12-18 and contained the full article body; the page's canonical citation
is the DOI URL above. The web-fetch spill text, including its `body:` envelope, has
SHA-256 `92121e3edaeef61eedbc43e2b512cf2cda38ebef48064279d19c5f9738c6bf1d`.

Relevant displayed equations inspected directly:

* Eq. (4): $\partial_\alpha\rho=(L_\alpha\rho+\rho L_\alpha)/2$.
* Eq. (5): $\mathcal F_\alpha=\operatorname{Tr}(\rho L_\alpha^2)$.
* Eq. (16): $\Omega_{\alpha\beta}=(i/4)\operatorname{Tr}(\rho[L_\alpha,L_\beta])$.
* Eqs. (24)–(25): $Q=(1/4)\operatorname{Tr}(\rho L_\alpha L_\beta)$ and
  $\Omega=-2\operatorname{Im}Q$.
* The surrounding text says this quantity has also been called mean Uhlmann
  curvature and distinguishes that usage from the authors' preferred name.
  D4 uses the formula, not the source's novelty or terminology claim.
* Its non-full-rank discussion is a warning to state support conventions. The
  earlier cited works on discontinuity were not independently re-read here.

This source was discovered through one targeted read-only search after the
primary SLD algebra had already been checked. It is not evidence for a bath,
an entropy inequality, or an unrestricted rank-boundary limit.

## 5. Read-only project anchors and other lanes

* `research/layered-intrinsic-qgt/PROPOSITION.md`, SHA-256
  `b02e1b94f9479ec0f457c703d842e9a4bb184727882755998a5e2e61fe99abe0`:
  signed QGT conventions, orthogonal projector restrictions, and wall warnings.
* `results/steelman-second-pass-2026-12-17/reports/ST11-tensor-literature-prior-art/REPORT.md`,
  SHA-256 `fa5ff1a301fe8420b322d822e4556e95c2a0fe6fb0c52e31e400af095752277e`:
  earlier covariance counterexample and literature leads. D4 reran its small
  coordinate test but did not relabel it new.
* D7's `research/iqgt-ladder/sources/LEDGER.md` was read before final priority
  labels. D2's layer report, D3's moment ladder, D5's exact models, and D8's
  independent checks were also read to avoid asserting an incompatible bridge.

## 6. Access and interpretation holes

* AP v1 and MAM v2 were used exactly; no claim is made about wording changes in
  other journal versions. AP Appendix H was not used to prove a new global
  independence theorem; the qutrit result here is only a local exact model.
* No exhaustive prior-art search is claimed for the complex covariant packaging,
  the paired Stiefel example, or the particular qutrit matrix. Their elementary
  nature makes independent prior formulations plausible.
* Full non-Abelian higher-rank covariant calculus, functional-independence
  classification, and rank-changing mixed-state limits remain mathematical next
  steps, not resolved by these sources.
* No Lean compilation or archived formal-library replay was performed by D4.
