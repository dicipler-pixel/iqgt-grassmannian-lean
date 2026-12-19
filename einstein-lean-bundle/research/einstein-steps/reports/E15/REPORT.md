# E15 — independent synthesis and adversarial review

## Verdict

The retained work is a substantial **finite-component Lean development**, not a full
formalization of general relativity or a complete Einstein corpus. I independently rebuilt
all accepted main artifacts with **Lean 4.35.0**, using frozen copies under `retained/`.
Every accepted build exits 0; every printed axiom list is contained in
`{propext, Classical.choice, Quot.sound}`. No accepted source or log contains `sorry`,
`native_decide`, a custom axiom declaration, or `sorryAx`.

The first concrete mathematical defect found was the original seed's false gamma identity.
Later adversarial checks found and helped delimit three further errors: a rectangular-frame
overgeneralization, an unrestricted real-domain Brownian RMS identity, and an initial
missing metric-symmetry hypothesis for Christoffel lower-index symmetry. The corresponding
lane artifacts were repaired before acceptance. Repairing a failed draft does not erase the
failed log, and this report distinguishes original, failed, and retained hashes.

## 1. Independently checked counterexamples

### 1.1 Original seed gamma identity — false

Original seed SHA-256:
`d2ca918fb05782ddfada9d63616e93cb02de0aee23289d3dd3c5fe0ba6248a8b`.
It asserted

$$(\sqrt{1-v^2}\,\gamma(v))^2=1-v^2,\qquad \gamma(v)=1/\sqrt{1-v^2}.$$

For $|v|<1$ the left side is 1, not $1-v^2$. At $v=1/2$ it would say $1=3/4$.
`SeedCounterexample.lean` proves both the correct identity

$$(\sqrt{1-v^2}\,\gamma(v))^2=1$$

and the direct half-speed refutation. The correct normalization used by the repaired files is
$\gamma(v)^2(1-v^2)=1$. The shared root file was subsequently repaired; its retained
`f8fb…5946` version also passes my independent build.

### 1.2 One-sided rectangular frame identity — false as first stated

The first E7 draft inferred $(HH^T)(JJ^T)=I_\mu$ from only $J^TH=I_a$. Take rows $\mu=2$,
frame dimension $a=1$, and $J=H=(1,0)^T$. Then $J^TH=I_1$ but the product is
$\operatorname{diag}(1,0)\ne I_2$. `FrameCounterexample.lean` proves both the one-sided
identity and nonidentity of the product. The retained E7 theorem now assumes both
$JH^T=I_\mu$ and $J^TH=I_a$ and passes.

### 1.3 Brownian RMS formula — false without a domain restriction

The first E2 Brownian statement quantified over arbitrary real `R,T,t` and tried to prove
`0 ≤ t` by positivity. For any $p>0$, put $R=-1$, $T=N=k=P_r=1$, $t=-1$, and
$D=-1/(6p)$. Its stated diffusion relation and $D\ne0$ hold, but the formula says

$$\sqrt{1/(3p)}=0,$$

whereas the left side is positive and both right-hand square roots vanish on nonpositive
radicands. `BrownianCounterexample.lean` proves this for arbitrary $p>0$; taking $p=\pi$
refutes the original statement. The retained E2 theorem now assumes $0\le t$ and passes.

### 1.4 Counterexample build certificates

All three used `lean -j 1 <file>` under Lean 4.35.0 and exit 0, with only the three permitted
axioms.

| File | SHA-256 | Log |
|---|---|---|
| `SeedCounterexample.lean` | `4aeb586dea2c9f1f6802abf56bc37b37e9ac32bb530f2e3b16a0e747b2ef44e8` | `SeedCounterexample.log` |
| `FrameCounterexample.lean` | `2f47ce0473ddb9ee1ed97ac058746499a4db177b8ce416f74718fc00152f62a2` | `FrameCounterexample.log` |
| `BrownianCounterexample.lean` | `d5562930d0eef336bfa2a7056964c915e4fafc50209ae9b4e91300331cb40c52` | `BrownianCounterexample.log` |

## 2. Accepted formal core and independent rebuilds

The paths below are immutable audit copies; their log is `logs/<lane>.log` unless noted.
The table gives exact retained source hashes. These are not claims that every line of the
corresponding papers has been formalized.

| Lane / frozen source | SHA-256 | Strongest accepted scope |
|---|---|---|
| repaired seed `Seed/Electrodynamics.lean` | `f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946` | Correct gamma normalization and bilinear $(+---)$ boost invariance. |
| E1 `E1/E1.lean` | `13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3` | Boost/null cone/simultaneity/inverse/clock, sublight composition, facsimile-correct cosine speed square, transcription-only p. 906 counterexample. |
| E2 `E2/Algebra.lean` | `874266691eb64147fd23ec73008f4b144c0a9809bc141c816f9f4128c5865533` | Photoelectric algebra, exact fourth-order gamma residual, and conditional opposite-pulse/mass-energy computations. |
| E2 `E2/Brownian.lean` | `e6a211485766300b5687e7786d2555da9c25ae3676481e97fc78bf052c469338` | Modern pre-Brownian variance, $2Dt$ mean square, diffusion elimination, corrected RMS domain. |
| E3 `E3/EquivalenceEntwurf.lean` | `93dd46cfba8ecb8d9c6e99be33df8d2153f21e011a16d269e9647a00a0ebb618` | First-order 1907 local time, exact exponential-truncation gap, 1913 $(-,-,-,+)$ metric/inverse and rest-force sign. |
| E4 `E4/November1915.lean` | `806fc4ef3ca78cbe5c510b5326dfcdd33e03e0370d5d14c2981d44dae5c77999` | Four-dimensional inverse-metric contraction; November source form iff **modern** trace reversal. |
| E4 `E4/PerihelionAlgebra.lean` | `baeda39b57ad7a7250ccb2c3d28c9095362d25306f4f14faa20cbba8ea170184` | Exact repaired/literal first-order remainders and Kepler equivalence of (13)/(14). |
| E4 `E4/FoundationTextCorrections.lean` | `31bbdf65d8eb56e748f433828a08e8d1a905a31d8316a210ee30d0986269b77b` | Nonzero symmetric rank-five example and general alternating rank-five vanishing in four dimensions. |
| E5 `E5/Lawson.lean` | `2b79e91880a3f7fb7818505bfcade36fdfc637cfabdf4ff5223b9b9ebf8d4ea5` | Appendix-I boost and coefficient steps, interval/time/rod/simultaneity/velocity/Fizeau algebra, imaginary-time identity. |
| E6 `E6/Cosmology.lean` | `b97c25119e8e33eec9b7ed1f7cc2ed112ba386ff2baa46b8e8dd09b4d77d9e72` | Pole Ricci/scalar signs, static-universe residual and mass formulas, scalar plane-wave and transverse-amplitude checks. |
| E7 `E7/LaterUnified.lean` | `d76dd560d20dc5203697e1bf896001f18754842db5277ed9bc0d8d4235db61db` | Real nil-torsion algebra, linearized connection, Euclidean frame identities and non-symmetric decomposition. |
| E8 `E8/TensorCore.lean` | `212999f3d8a1c3b606943cc279679b75d58c546f61dcdc06996e37f28914924a` | Genuine `fderiv` Christoffel/covariant definitions, metric compatibility, Koszul elimination and Levi-Civita uniqueness. |
| E9 `E9/Curvature.lean` | `e545acf95634b0828c26cab7004be65810f4bd26385ec0c4e4150d50133a1ac1` | Faithful (43)/(44), algebraic first Bianchi, normal-point symmetries, Ricci contraction/symmetry and scalar trace. |
| E9 `E9/CurvatureExamples.lean` | `feaba612ab5f5a6c47d5a24e18ad4b5f08779b38fb8a1661d71756c180b42f74` | Independently evaluated nonzero two-dimensional sign/contraction example. |
| E10 `E10/Conservation.lean` | `a0da85b2b72eb27f1465a0899117f67128ed1927f17868994d7a4aa235763c53` | Local jet second Bianchi; abstract twice-contracted identity; full product-rule $\nabla(G+\Lambda g)$ reduction and conditional matter conservation. |
| E11 `E11/Geodesics.lean` | `c983293fc688ba5f854bf6749b8139595066aa0efaf6d7d76397ad06eb201f1f` | Literal/source-oriented geodesic equivalence, speed conservation, truncated Newtonian limit with a four-dimensional benchmark, and integrated **constant-metric** action stationarity. |
| E12 `E12/NormalizationCore.lean` | `f6c6b85aae0890767412c8ce6479c057e213324976292fc64abaf6aee20e5d78` | Exact independence of torsion-freeness/metric compatibility, factor-two and 1916 signature checks. Independently rebuilt as `logs/E12.log`. |
| E13 `E13/PriorArt.lean` | `d2cc18f748a4126157c01d15d6e35698d7630c218abc3c0bf92f7cf649ee7dad` | Normalized Minkowski boost, positive gamma, indefinite matrix inverse/determinant, and the curvature component-count formula. |
| E14 `E14/CorpusInventory.lean` | `4716319af688df02c9b70f71698d77ff8d6803fd0eca58fb818ed4c0c8a15729` | Axiom-free arithmetic for a bounded 16-row access ledger; not historical certification of full coverage. |

E9 additionally used `Axioms.lean` (SHA-256
`af8bbdabbc26cd716ff84d5919f067be199b1898e3dd987750bb496bad068a65`)
and was independently built as two `.olean` modules followed by the axiom wrapper in
`logs/E9.log`. All other logs record exact source hashes and zero exit status. Warnings are
only deprecation/unused-variable linter warnings in otherwise successful files.

The resubmission-synchronized E1 file contains `transcriptionGeneralSpeedSq` and
`transcription_p906_counterexample`, not the superseded `printedGeneralSpeedSq` or
`original_p906_counterexample`. Its independent log `logs/E1.log` records the `13a27…bf3`
source hash and the permitted axiom output for the new transcription theorem.

## 3. Retained primary-text corrections and attribution boundaries

1. **1905 p. 906 facsimile versus transcription.** The original 1905 facsimile
   (PDF p. 16, printed p. 906) has the outer denominator $1+vw\cos\alpha/V^2$.
   The quality-4 **Wikisource transcription** and its raw page source have
   $1+vw\sin\alpha/V^2$. Therefore the counterexample targets only the transcription;
   **this is not an Einstein publication error**. E1's Lean theorem proves squared speed
   $7/16$ for direct transformation, agreeing with the facsimile formula, and $7/25$ for
   the transcription-only sine variant at $v=w=1/2$, $\alpha=\pi/2$. I checked the
   independent algebra, the accepted facsimile-render certificate, and rehashed the
   certificate PNG as `880f766d23ae239dbb85d5cc8472631bd055759b50c83d92e9fdd0aef71f6ea8`.
2. **1915 Mercury intermediate factor.** The literal intermediate prefactor yields $5/4$,
   not the following $3/4$. Restoring the cubic-root-required $1/2$ gives
   $(1+\alpha S/2)(\pi+\alpha\pi S/4)=\pi(1+3\alpha S/4)+O(\alpha^2)$.
   This is an intermediate-print typo, not a counterexample to GR. Lean verifies exact
   remainders, not the elliptic-integral asymptotic analysis.
3. **1916 §6 wording.** German p. 784 says symmetric tensors of rank greater than four do
   not exist in four dimensions. The direct OCR wording was checked. A constant nonzero
   rank-five array is symmetric; every alternating rank-five array in four dimensions does
   vanish. CPAE English's “anti-symmetric” is a correction, not a translation of the German
   adjective. Lean proves both sides of this distinction.
4. **1916 (53) and trace reversal.** The journal display has
   $B=-\kappa(T-\tfrac12gT)$, the November source normalization. The modern trace-reversed
   display is algebraically equivalent in dimension four but is not the literal (53).
   The accepted theorem name reflects this correction.
5. **1916 (44).** Einstein's contracted tensor is $B=R^{(E)}+S$ with the determinant term
   $S_{\mu\nu}=Q_{\mu\nu}-\sum_\alpha\Gamma^\alpha_{\mu\nu}L_\alpha$. Calling $R^{(E)}$ the
   whole Ricci tensor in arbitrary coordinates is a normalization error. E9 keeps the full
   split and proves $S=0$ only under explicit unimodular hypotheses.
6. **1916 sign/index fidelity.** E8/E9 use $g$ for covariant and $h$ for contravariant
   inverse metric; (21), (23), (26), (27), (43), and (44) were checked against retained
   full-text mathematical transcriptions. E11 keeps Einstein's capital
   $\Gamma=-\{\ \}$ distinct from the Christoffel braces. No signature is silently mixed:
   E1 uses $(+---)$, E5 $(+++-)$ real form plus complex imaginary time, and the GR lanes
   record Einstein's 1916 $(-,-,-,+)$ where needed.
7. **Lawson edition.** Gutenberg #30155's own header/catalogue says original publication
   Methuen 1924 and “this revised edition: 1924”; it is not an unqualified 1920 witness.
   Locally rechecked hashes: text
   `86ed8156239455cbb6ed33e06097707d3ab7c40d46e9aa5ff32d3c3f94ef68fd`,
   HTML `18597624dcce41dd6e120492fba1c74da4b7e505764ad86d730b624bbfb25738`.
   Gutenberg #5001's catalogue separately identifies Methuen 1920 (catalogue hash
   `0531e14ff4d1e009fc76cab2d204a869a3faaf942814119c37d03e24c4c8fad1`).
   E14's lane-local #5001 retrieval hole is filled globally by E5's retained full HTML,
   whose extraction audit lists 187,353 characters and 44 chapter divisions. This does not
   establish facsimile equivalence, and Appendix V remains explicitly omitted from #30155.
8. **1907/1913 hypotheses.** E3 treats equivalence as an assumption, keeps the 1907 local
   time formula first-order and domain-limited, and separates the exponential. It does not
   turn the *Entwurf* metric identity into its non-generally-covariant field dynamics. Its
   opposite local sign display remains an unresolved edition/convention issue, not silently
   normalized.
9. **Later unified work.** E7's matrix results are Euclidean/finite algebra. They are not
   the Lorentzian teleparallel theory, its variational field equations, or Einstein's 1950
   generalized Bianchi identities. Bibliographic access metadata is not mathematical proof.
10. **1905 light-quanta numerical discrepancies.** Direct recomputation from the printed
    cgs constants in §2 gives $N=6.17048625006\times10^{22}$ and $1/N=1.62061782406
    \times10^{-23}$ g, not $6.17\times10^{23}$ and $1.62\times10^{-24}$ g. Using
    $\alpha=6.10\times10^{-57}$ instead of the printed $10^{-56}$ is a candidate repair,
    not a silent emendation. Independently, §8's sample gives
    $\Pi=4.3384951875\times10^8$ and $\Pi10^{-8}=4.3384951875$ V, not the printed
    $\Pi10^7=4.3$ V. Brownian diffusion additionally needs nonzero density gradient and
    Stokes mobility, and $\lambda_x$ is one-coordinate RMS displacement, not 3-D distance.
11. **Lawson electronic versus print defects.** The Appendix-I omission of $\mu$ in #30155,
    #5001's repeated `a` for the intended `b`, and its misplaced `t'` in the unit-clock
    relation are electronic-text defects, not new physical conventions. A Section-XXVII
    cross-reference to XXI is instead present in the 1921 print and should point to XXII.
    These distinctions justify the corrected Lean inputs without rewriting edition history.
12. **Prior-art source corrections.** Ricci–Levi-Civita (1900), p. 142, prints the surface
    case “$n=1$” where its indices and independent-component count require $n=2$: the
    values $0,1,6,20$ for $n=1,2,3,4$ make the correction explicit. References to Riemann's
    collected works p. 270 in that paper and Grossmann do not locate the curvature formula;
    the *Commentatio* formula is on pp. 381–382. Riemann/Ricci positivity, Minkowski's
    indefinite geometry, and Levi-Civita's later parallel transport must not be conflated.
    Hilbert proof sheets were not accessed, so no submission-date priority verdict is made.
13. **Schilpp cross-lane correction.** The public Schilpp bibliography itself,
    pp. 707–708, assigns **112** to *Prinzipielles* and **119** to *Gravitationswellen*;
    entries 113 and 120 are different articles. Thus E14's identifiers are correct and
    E6's report labels 113/120 are erroneous. The retained OCR hash is
    `902245b4c9e36855d0cb2ea41cb775ce41f75418830c28e03e88f1e964dbd390`; its PDF hash is
    `aa6e4df6692fb6f2b254cbf9d0114d9b6a8f707f832885e34d80414410b787d0`. The respective
    CPAE links 7.4 and 7.1 remain unchanged.
14. **Exact conservation anchor.** In the 1916 journal, (52) and (53) belong to §16,
    while (52a)–(56) belong to §17. A source-map row assigning (52a) to §16 should be read
    as an anchor slip, not a different equation. Lean's (52)→(52a) trace reduction is
    independently correct.
15. **1918 vacuum assertion.** E6's exact-symbolic de Sitter calculation gives a regular
    vacuum counterexample to a universal reading of Einstein's tentative suggestion that a
    singularity-free vacuum continuum with the cosmological term might not exist. The source
    wording is tentative, and this SymPy result is not represented as a Lean theorem or as
    a new historical-priority claim.

Primary 1916 controlling facsimile independently rehashed:
`a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.
Primary 1905 facsimile independently rehashed:
`5b368b416cd283e0995e6385fba3dbc45494585143ffd4a361f05b3e3a06d4ad`.
The 1915 Mercury facsimile hash is
`63195c91fb4ef949b9684c88f8110b006447cb163dc6028b290046a67b77bd0e`.
Detailed edition URLs, access failures (403/429/CAPTCHA/paywall), and page ledgers remain in
the individual lane reports; this review did not treat redirects or abstracts as full text.

## 4. Exact remaining mathematical gaps

### GR geometry and conservation

E10's strongest theorem is conditional on coefficient data satisfying the two algebraic
antisymmetries and the cyclic Bianchi identity. It also has a local identity at a point where
the connection vanishes. What remains is the analytic link: for a $C^3$ symmetric
nondegenerate Lorentzian metric on a smooth manifold, with inverse $h$ and Christoffel
$\Gamma$, construct the actual covariant Riemann derivative `D`, prove the second Bianchi
identity from smoothness, and only then instantiate the full product-rule conservation
theorem. General covariance and Einstein's coordinate pseudotensor conservation steps are
not proved by this finite contraction algebra. E8's genuine `fderiv` core and E9's
coefficient-level curvature do not by themselves close this gap.

### Geodesics

E11 proves the algebraic Euler residual and genuine preservation of squared speed, plus
stationarity of the constant-metric quadratic action with smooth fixed-endpoint variations
and explicit interval integrability. Still missing is stationarity of $\int ds$ for a general
metric, its parameterization, differentiability/non-null branches, and the full weak-field
asymptotic estimate. The Newtonian theorem is explicitly the already-truncated equation.

### Source coverage

E14 verifies access arithmetic for a provisional 16-document early core; E7 has a 35-row
working later inventory with only five full mathematical texts read. Schilpp/CPAE metadata
is uneven and some original pages or editions remain inaccessible. There is no defensible
whole-corpus completion count and no claim of line-by-line mathematical coverage. No
full electromagnetic 1905, *Entwurf* field-equation, generalized-Bianchi, or unified-field
completion is asserted.

## 5. Prior-art, proof-strengthening, and mapping split

- **Lean strengthening:** the theorems in §2 make normalization, finiteness, inverses,
  metric symmetry, admissible velocities, time domains, and integrability hypotheses exact.
  Minkowski bilinear geometry, Koszul uniqueness, modern trace reversal, modern Brownian
  probability, and contracted Bianchi conservation are labelled as modern strengthenings.
- **Prior-art narrowing:** the primary texts are used to limit what Einstein actually
  printed or assumed. No novelty or priority claim follows merely from compiling a theorem.
  In particular, the 1920 Lawson popular book, Bose's 1916-article translation, the German
  journal article, and the 1924 revised Lawson text remain distinct witnesses.
- **Analogy D / QGT:** no IQGT, UPG, Hilbert–Schmidt, or intrinsic-QGT identification was
  used or promoted. No claimed mapping is strengthened by these proofs.

## 6. Reproduction and audit limits

From `.ultramath/smxs5s3ep/m15/` the accepted general builds were run as

```bash
lean -j 1 retained/<lane>/<file>.lean
```

with `build-retained.sh` as the batch wrapper. E9 used object outputs under
`retained/E9/build/` and its axiom wrapper. The three E15 counterexamples were run directly
with `lean -j 1`. `logs/` contains the independent logs; `DELIVERABLES.sha256` records final
artifact/log hashes, and `logs/INDEPENDENT_BUILDS.tsv` is the machine-readable status table.
No cross-version toolchain was used. Initial E15 failed attempts and concurrent-edit hash
mismatches are retained separately and are not represented as successful checks.

This was an independent artifact and targeted primary-text audit, not a fresh complete
facsimile reading of every source. The strongest statement I make on that basis is the
checked finite algebra/calculus above; all broader historical or geometric completion claims
remain outside the evidence.
