# Source and evidence ledger for the Einstein/breadcrumb lane

**Read/checked 2026-12-18.** This ledger distinguishes primary-text access from
internal review artifacts. “Full artifact accessed, selected sections inspected”
is not “every line read,” and a transcription is not silently promoted over a
facsimile. No CAPTCHA, authentication boundary or paywall was bypassed. No new
Yamagishi search was launched.

## 1. Direct primary-text evidence

### E1905 — Einstein, *Zur Elektrodynamik bewegter Körper*

- Original article: *Annalen der Physik*, whole-series vol.322, issue 10 (1905),
  pp.891–921 (series 4, vol.17); received 30 June 1905.
- Original Zenodo facsimile: <https://zenodo.org/records/7113360>.
- Read-only retained PDF: `.ultramath/smxs5s3ep/m1/sources/einstein-1905-electrodynamics-zenodo.pdf`.
- Current local SHA-256 (rechecked by this lane):
  `5b368b416cd283e0995e6385fba3dbc45494585143ffd4a361f05b3e3a06d4ad`.
- Proofread German transcription, permanent revision `oldid=5052298`:
  <https://de.wikisource.org/w/index.php?title=Zur_Elektrodynamik_bewegter_K%C3%B6rper&oldid=5052298>.
- Retained HTML: `.ultramath/smxs5s3ep/m1/sources/wikisource-de.html`,
  rechecked SHA-256
  `1c0a1683cfc3dd8ca991fbfdf6ecb997cd321f22a73a330f18556ec5a89d0098`.
- Edited English comparison (Perrett–Jeffery 1923, John Walker 1999):
  <https://www.fourmilab.ch/etexts/einstein/specrel/www/>.

**Actual access in this lane.** The full permanent German page and the full
Fourmilab page returned HTTP 200; the introduction and Kinematical Part §§1–5
were inspected. The retained German HTML was parsed locally around the
spherical-light-wave display. The facsimile was hash-checked, but this lane did
not independently re-render every original page and does not claim a fresh visual
certification of all glyphs.

**Supported claims.** Operational synchronization, coordinate transformations,
homogeneity assumption, light-sphere relation, and velocity composition. The
Fourmilab “About this Edition” explicitly says that its notation changes
Einstein's $V$ to $c$ and records editorial corrections; it is not used as an
unmodified 1905 edition. The retained accepted facsimile audit establishes the
p.906 cosine/sine discrepancy. The transcription error is not attributed to
Einstein's original publication.

### M1909 — Minkowski, *Raum und Zeit*

- Cologne lecture delivered 21 September 1908; checked edition is the 1909
  Teubner separate offprint, not an Einstein paper and not a different journal
  pagination.
- Scan-backed, twice-proofread German transcription:
  <https://de.wikisource.org/wiki/Raum_und_Zeit_(Minkowski)>.
- Live permanent revision observed in this lane: `oldid=5127952`, HTTP 200.
- Read-only retained HTML: `.ultramath/smxs5s3ep/m13/sources/minkowski-wikisource.html`.
- Current local SHA-256 (rechecked):
  `7d4fed702a6173cefd0786c626d6e6bdcf0ef55a31d5b829a9d6921b13d6c299`.

**Actual access in this lane.** The full live page was accessed. The retained
HTML was locally parsed at the opening world-point/world-line discussion and the
proper-time/orthogonality formulas. The opening explicitly declines the dogma
that space and time have independent meanings; the text then develops the
four-dimensional indefinite geometry. The selected E13 audit supplies the
separate-offprint page anchors: p.3 quadratic expression and $G_c$, p.5 positive
substantial-motion condition, p.7 credit to Einstein, p.9 proper time, p.11
kinetic energy.

**Limit.** The retained hash is for HTML, not a full facsimile PDF. Exact
typography remains subordinate to page images. No global earliest-publication
ranking is made; Poincaré and several other authors are outside this selected
corpus.

### E1916 — Einstein, *Die Grundlage der allgemeinen Relativitätstheorie*

- *Annalen der Physik*, series 4 vol.49 = whole-series vol.354, issue 7 (1916),
  pp.769–822; received 20 March 1916; DOI `10.1002/andp.19163540702`.
- Original 54-page scan:
  `research/einstein-steps/Lean/e9-curvature/sources/einstein-1916-original.pdf`.
- Rechecked SHA-256:
  `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.
- OCR reading aid:
  `research/einstein-steps/Lean/e9-curvature/sources/einstein-1916-original.txt`,
  rechecked SHA-256
  `ff4074d1437ab5a6c12cc5fda8eec1d5046febb6c55b33e1654c4364d59bcc7e`.
- Bose/Wikisource English transcription:
  `research/einstein-steps/Lean/e9-curvature/sources/einstein-1916-bose-wikisource.txt`,
  rechecked SHA-256
  `1f405b95442d1a21babd7413268ebd5feea232bc486c0a27a397d8b0e61205c1`.
- Public English transcription accessed HTTP 200:
  <https://en.wikisource.org/wiki/The_Foundation_of_the_Generalised_Theory_of_Relativity>.

**Actual access in this lane.** The original OCR was inspected at the
introduction, §§1–4, §8 and the conservation/field-equation regions. The full
Bose/Wikisource public page was accessed, with the introduction and geometric
sections checked against the local transcription. The introduction's attribution
to Minkowski is explicit. Local OCR was used only as a reading aid; this does not
claim a fresh line-by-line audit of the Bose conservation equations.

**Supported claims.** Local $-+++$, four-coordinate general-covariance argument,
$ds^2=g_{\sigma\tau}dx_\sigma dx_\tau$, ten symmetric $g_{\mu\nu}$, inverse and
finite-negative-determinant hypotheses, and the source's conservation/field
sequence. Exact equation normalization and glyph distinctions use the accepted
E4/E8 audits rather than reconstruction from damaged OCR.

**Limit.** This is not a fresh diplomatic transcription of all 54 pages. The
accepted scholarly CPAE comparison (SHA-256
`4eed2062fb0bd56bbaa0e333f5d6904454e1f6138b27be10267da912b079b395`) is
source-reported here, not freshly downloaded and re-read independently.

## 2. Accepted primary-audit and current architecture artifacts

These are internal source-verification records, not substitutes for the primary
texts above. They contain the exact scoped claims and residual access holes used
by this lane.

| Artifact | Current rechecked SHA-256 | Evidence used here |
|---|---|---|
| `research/einstein-steps/reports/E1/PRIMARY-AUDIT.md` | `738e58f1d28754085af48004a8bb30e47955246b46f3ef8a9020ed9a34751b2f` | 1905 bibliography, §§1–5 source map, facsimile/transcription distinction, modern strengthening boundary. |
| `research/einstein-steps/reports/E4/REPORT.md` | `67ac1a2b9a7af5179a7ddd10b6135e645affbbd21e24c60d6aed0908feb2b3c8` | November 1915 and 1916 equations, hypotheses, source corrections, exact unproved remainder. |
| `research/einstein-steps/reports/E13/REPORT.md` | `66829f5b0265bb49cfec3fa71320bc82e40032ace30a6021d0f00c16b53062f3` | Selected Lorentz/Minkowski/Riemann/Ricci/Entwurf/Hilbert/Levi-Civita attribution and access scope. |
| `research/einstein-steps/reports/E13/SOURCES.md` | `93025661e48bf812cc2cdc6f1894a4c9dc274a9ba0ba26ea2f56c4d39f541497` | Exact editions, full-text coverage, source hashes, access holes. |
| `research/palomar-einstein/e13/SOURCE_AUDIT.md` | `5841c4feb8506033bfd4172f37322ddbc1cf0e6633280f782593705ba998b27a` | Current selected-anchor recheck and formal/source-layer separation. |
| `research/palomar-einstein/REPORT.md` | `07c0058534414504a94d0e5e04b0afd2910a49f305e2417d11891442c62c47b4` | Current 78-root/546-print/16-control cold integration status, environment and explicit analytic/corpus remainder. |
| `research/palomar-einstein/e1/REPORT.md` | `d92770ca21158bf9c6e79a566e74f89a3212f634aaccbea2a9e4e5322a24461f` | Current E1 $(+---)$, normalization/domain controls and source-fidelity limits. |
| `research/palomar-einstein/PalomarEinstein/E8/SOURCE_MAP.md` | `b600d3c9fbc6c39213c811b404c5a5f808bc138060bc7fd742588d1ff6ef668e` | 1916 $-+++$, inverse/derivative domains and finite/local boundary. |
| `research/palomar-einstein/e10/REPORT.md` | `87f4911fc713985210c3a7a6fdcc7474d4d1fcd63eb0ec63cd6283039ffefee5` | Conditional conservation, missing-input controls, coordinator recovery, source (55) boundary. |
| `research/palomar-einstein/PalomarEinstein/E11/REPORT.md` | `3c85461967e644f80ea1b7db3d2d41fa2a39803416c57688243a1928ad5c0e95` | Conserved-speed hypotheses and non-generalization to full geodesic theory. |

The active environment file records Lean 4.35.0 and mathlib HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679`. This lane ran no Lean compilation,
did not alter `LEAN_PATH`, and did not reuse declaration counts as mathematical
coverage.

## 3. IQGT/layer/tensor/moment internal anchors

| Artifact | Current rechecked SHA-256 | Bounded use |
|---|---|---|
| `research/layered-intrinsic-qgt/PROPOSITION.md` | `b02e1b94f9479ec0f457c703d842e9a4bb184727882755998a5e2e61fe99abe0` | Controlling QGT signs, induced layers, Chern continuation class, Gram/wall distinctions, obliquity repairs and prior-art pointers. |
| `research/trajectory/iqgt-einstein-map.md` | `0db1112b3b731a1cd5cc540ef44803a2a076e6d1459b4df694f0ff8e790668b5` | v1–v7 revision history and older comparison; its pending Einstein status is superseded by current Palomar report only, not edited. |
| `results/steelman-second-pass-2026-12-17/reports/ST11-tensor-literature-prior-art/REPORT.md` | `fa5ff1a301fe8420b322d822e4556e95c2a0fe6fb0c52e31e400af095752277e` | Higher-order prior art, covariance counterexample, non-Abelian trace loss, Bures/Uhlmann scopes and access holes. |
| `results/cross-project-mining-2026-12-17/reports/cross-project-keyword-sweep/REPORT.md` | `d87285de83f7ccb1206cb4268d035e066142fd3136f5227d3c56ca6eb720217a` | pairSum reuse ledger, normalization counterexamples, reported-only formal snapshot boundary. |
| `results/yamagishi-integration-2026-12-17/third-pass/WHAT-WE-LEARNED.md` | `6e41603bf506a73e631f574d25db425e03ad2b23a7204e4391fa272a572aa8c8` | Bounded B-method result, unread-corpus limits and reason not to repeat the search. |

### Literature named through these checked reports

After this section was first drafted, the D3 primary-moment and D7
primary-geometry artifacts were read before asserting compatibility:

- `research/iqgt-ladder/sources/LEDGER.md`, with its
  `source_manifest.json/verify_sources.py/checks.json` (reported PASS): AP raw
  rank-three is Eq.32; AP Eq.36 is symmetric-$T$/symplectic; MAM Eq.31 is
  two-state geometry, not base-Hessian repair; MAM Eqs.42–46 require retaining
  more than a traceless-curvature slogan; MM's mixed metric term is negative;
  Roy's calibrated curvature sign is opposite IQGT's.
- `research/iqgt-ladder/core/REPORT.md`, `CORE.md` and `Residual.lean`:
  abstract residual formalization and matrix-bridge limitation; D8's separate
  cold-copy Lean/axiom check is source-reported, not rerun by D6.
- `research/iqgt-ladder/layers/REPORT.md` and `check_layers.py`: actual
  external/internal moving-jet theorem, both own/total bound orderings, and
  smooth constant-gap nonimmersion with conserved nonzero Chern integral.
- `research/iqgt-ladder/moments/LADDER.md` and `moments/SOURCES.md`: exact
  fixed-polarization definitions, effective-gap staircase, scalar-ladder
  blindness, and full-original-PDF atomic references.
- `research/iqgt-ladder/audit/mitroy-source-check.md`: correction of the audit's
  own earlier numbering diagnosis. Original PDF Eqs.26/27/32/33 are correct;
  current automatically generated HTML uses different numbers for the same
  formulas. This is a renderer-sensitive citation warning, not new physics.

The external literature remains explicitly scoped:

- Avdoshkin–Popov, arXiv:2205.15353v1 §V Eq.32 (ordinary rank-three array),
  Eq.33–36 (Christoffel/symplectic/symmetric-$T$ readings, with nondegenerate
  $\omega$ needed for the inverse construction).
- Mitscherling–Avdoshkin–Moore, arXiv:2412.03637v2 Eqs.15–31 (single-band raw
  hierarchy and identities), Eqs.42–46 (matrix $Q,F,G$ and frame warning).
- Mera–Mitscherling, arXiv:2205.07900v2 Eqs.10–12 (signed moving-layer cross
  term; additive Abelian traced curvature).
- Mera–Ozawa, arXiv:2103.11583v3 (saturation/immersion/topology distinction);
  Roy, arXiv:1208.2055v1 Eq.12 (earlier determinant bound and opposite sign).
- Hou et al., arXiv:2305.07597v4 Eq.41 (Bures pair sum) and the separately
  scoped Uhlmann-form discussion, not Eq.42 as previously miscited.
- Ma–Chen–Fan–Liu, arXiv:1003.4040v3, matrix QGT and band topology comparators.
- Mitroy–Safronova–Clark, arXiv:1004.3567v1, original PDF Eqs.10–11,26–27,32–33
  (oscillator convention, even expansion, $S(-q)$ and non-adiabatic
  polarizability); D3-source-reported here, not independently re-read by D6.

No abstract-only item is silently promoted to a full-text equation check by this
ledger. The ST11 and D7 reports document which modern full texts they actually
accessed and which legacy originals were bibliographic-only. D7 did not newly
verify mixed Bures/Uhlmann literature; that part continues to rely on ST11.

## 4. New lane evidence and commands

`research/iqgt-ladder/notes/history/check_separation.py` uses exact SymPy matrices
and rational/integer powers. Run from the project root:

```sh
python3 research/iqgt-ladder/notes/history/check_separation.py \
  > research/iqgt-ladder/notes/history/separation-check.json
```

Final run: **exit status 0**. It checks the actual spectral equations, projector
idempotence/rank and $c$-independence, tangent off-diagonal identity, QGT value,
energy/moment scaling and time reparametrization. It is not a numerical proof,
Lean artifact or empirical validation.

D8 independently reran the final script and obtained byte-identical JSON, with
script SHA-256 `ca6b82c829d3b772faef34f5fba815548d5ff1f14473fd24b48458b5119faad4`
and output `c430516ec56f92638810accf34939b8c07f44b2814b7ed0245a4de5685aad883`.
Its working audit reports no mathematical blocker and spot-matched the internal
history hashes in §2–3. That is an independent receipt, not a D6 duplicate-run
claim or a replacement for final coordinator judgment.

No original source, attachment, audit, result, previous proposition/memo,
Palomar tree or other member's lane was edited. All new prose/scripts are confined
to `research/iqgt-ladder/notes/history/` and the m6 member directory.
