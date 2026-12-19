# IQGT visual atlas — adversarial audit

**Lane:** V4  
**Baseline UTC:** 2026-12-18T15:01:29Z  
**State:** final independent substantive PASS; central stage-1 PASS.

This audit concerns fidelity of the visual synthesis to the accepted manuscript. It does not constitute a new proof, a novelty review, a physical validation, or acceptance of the separate Chern-lattice work.

## 1. Accepted-source baseline

Read before reviewing artwork. The brief's shorter paths resolve beneath
`research/iqgt-ladder/`; the following are the files actually read and hashed at
2026-12-18T15:00:41Z.

| Source, relative to `research/iqgt-ladder/` | SHA-256 |
|---|---|
| `README.md` | `ac5512d61c1c04a8a3600ededa9641e44dfc5af7fffd2303768f7bedca3b7d89` |
| `paper/iqgt-renewed.md` | `4773d49923b17cbd1ee2dc41865d40b530ebda2e293c4aaa074f62fb01112862` |
| `paper/SOURCES.md` | `93110f9363d358858e3b04732f4a0db45adc34f64f9b938e1abcb0d95e76deef` |
| `audit/FINAL_SYNTHESIS.md` | `601461e4ce3e6b9b250d3addfbde93238e9ffda027e513704d5f13c905e2bcb8` |
| `audit/CLAIM_LEDGER.md` | `a9df52fc220cdf80fc2818c4a58b53195f5a2be93f482b221ad16db0174d9df5` |
| `notes/FRAMING.md` | `81e4fbe30c1251dce02c423328bf8d8d07afd15a7bd62339388d4d3913fe238d` |
| `layers/REPORT.md` (sphere only) | `35b424559a2a7497d40c527940fee022d0293dd98f6b9762648c7f541f842b88` |

`moments/LADDER.md` and `higher-order/HIGHER_ORDER.md` were also read to check the
plotted staircase and the higher-information fixture. No existing manuscript,
proof, report, PDF, or lattice candidate was edited; no Lean process was run.

## 2. Independent exact arithmetic performed

Command (from the project root):

```sh
PYTHONDONTWRITEBYTECODE=1 python3 research/iqgt-visuals/audit/check_math.py
```

Observed 2026-12-18T15:15:13Z: **PASS, 13/13 checks**, exit 0; SymPy 1.14.0. Full
values are in [`math-checks.json`](math-checks.json), produced by
[`check_math.py`](check_math.py). The checks independently establish the values
needed for visual review, not the full generality of the source proofs:

1. qubit convention $J_P\sigma_x=-\sigma_y$, $Q(\sigma_x,\sigma_y)=i$, and
   $\Omega=-2$;
2. the unscaled residual identity and the normalized factor $r$ (not $r^2$);
3. the qutrit pair's common scalar strengths, $Q_{xy}=2i$ versus $0$, and
   $\Omega_{xy}=-4$ versus $0$;
4. $f'(r)=5(r^2-1)^2$, $f(1)=8/3$, $g_{rr}(1)=0$, and
   $g_{\phi\phi}(1)=576/5329$;
5. $\Omega^2=4\det g$ for the radial two-band model and
   $C_s=s[1/(1+f^2)]_0^\infty=-s$;
6. cutoff values $S_\delta(-2)=2(1-\delta)$ and
   $S_\delta(-3)=-2\log\delta$;
7. for the specific $R/S$ Stiefel pair in `higher-order/HIGHER_ORDER.md` §3.2,
   common scalar QGT $\operatorname{diag}(2,1)$ and
   $\operatorname{tr}(F_R^2)=2$, $\operatorname{tr}(F_S^2)=0$;
8. the two-active-gap effective-gap identity
   $\rho_{k+1}-\rho_k=\operatorname{Var}_{\nu_k}(\Delta)/\rho_k$;
9. the canonical staircase fixture $\Delta=(1,2)$, $w=(1,1)$, hence
   $f=2\Delta w=(2,4)$ and $S(k)=2+2^{k+2}$, including
   $\rho_k=(1+2^{k+2})/(1+2^{k+1})$ and exact values at integer $k=-3,\ldots,3$;
10. the corrected scaling Hamiltonian $H_c=c(q\sigma_x+\sigma_z)/2$: its
    normalized matrix and eigenprojectors are independent of $c$, its gap is
    $c\sqrt{q^2+1}$, and fixed-amplitude moments scale by $c^p$;
11. both actual-path layer controls: the pure-internal layers have determinant
    $1/16$ each and curvatures $-1/2,+1/2$, giving $0=B_\Pi<B_{\rm own}=1$;
    the separately crossing paths give $0=B_{\rm own}<B_\Pi=4$;
12. direct differentiation of the normalized $\mathbb{CP}^2$ patch at $(1,0)$,
    including all eight raw third-array components, $g=2I/9$,
    $\Omega_{xy}=-2/9$, vanishing real parts of $Q^{\rm LC}$, and exactly
    $E_{x;xy}=E_{x;yx}=1/9$, $E_{y;yy}=2/9$ with the other five components zero.

The thirteenth check record rechecks all seven pinned source hashes.

The value $8$ appearing in `audit/CLAIM_LEDGER.md` for another global-frame
fixture must not be attached to this $R/S$ pair.

## 3. Review gates for the generated atlas

The final artifact review will check, and distinguish, the following:

- all eight requested topics and a lightweight one-page overview are present;
- real text/accessible alternatives, working local links, no network dependency,
  and status conveyed by words and marks rather than colour alone;
- lightweight PNG previews below 256 KiB each, decoded dimensions, valid SVG XML,
  PDF page count/page size/text extraction where applicable;
- exact equations, values, labels, model assumptions, and source-status pairing;
- only the abstract residual subset is described as Lean-checked; the full
  matrix/Frobenius/$J_\Pi$ bridge stays open;
- sphere and continuation-wall hypotheses are not conflated, and the $S^2$
  example is never labelled a lattice/torus realization;
- the separate `research/chern-lattice` effort is at most **PENDING mathematical
  review**, with no imported result or proof badge;
- no chemical/temporal, entropy, gravity-replacement, experimental-validation,
  Einstein-anticipation, novelty-priority, or fidelity-certificate implication;
- generator, source/artifact hashes, dimensions/bytes, reproduction command, and
  coverage/access limitations agree with the delivered files.

Artifact findings and the final gate will be appended after generation.

## 4. Mathematical, caption and status review of the eight panels

The current entry HTML, text alternatives, SVG descriptions and figure-generator
source were read together, not inferred from filenames or green hash checks.

| Panel | Review result |
|---|---|
| 01 — carriers | $x$, $H(x)$, selected $\Pi(x)$, coordinates/frame and evolution remain separate. Real self-adjoint tangents, off-diagonal scope, $Q=g-i\Omega/2$, $g=\operatorname{Tr}(VW)/2$ and $J_\Pi V=i[\Pi,V]$ agree with the manuscript. Literal $iV$ is not promoted to a real saturation partner. |
| 02 — residual | $Z_0=rW-yV-xX$, the factor $r$, oriented $b=\Omega/(2r)$, the definition of $D$, and $V=0,W\ne0$ are retained. Captions distinguish the reused determinant bound, the ordinary residual organization, the five-declaration **abstract Lean subset**, and the open matrix/Frobenius/$J_\Pi$/trace bridge. |
| 03 — momentum | The fixture is explicitly $w=(1,1)$, $\Delta=(1,2)$, hence $f=(2,4)$, not an unlabelled spectrum or measured data. The displayed $\rho_k$, variance step, limits and conditional $S(-3)/2$ rung are correct. The visible scaling witness uses $H_c=c(q\sigma_x+\sigma_z)/2$, $c>0$, fixed $\Pi,Q$, gap $c\sqrt{q^2+1}$ and fixed amplitudes. The qutrit caption now correctly says equal scalar **metric**/rungs but $Q_{xy}=2i$ versus $0$ and $\Omega=-4$ versus $0$; it no longer says equal full complex QGT. |
| 04 — layers | External induced and internal flag jets are not interchanged. The real internal form, metric subtraction, signed own-curvature addition, internal cancellation **in total**, and both bound countercontrols are labelled. COUNTEREXAMPLE is explicit; induced Parseval rows remain reused known. |
| 05 — topology | The smooth radial $S^2$ construction and translated-monopole wall are visually and verbally separate. Exact values $f(1)=8/3$, $g_{rr}(1)=0$, $g_{\phi\phi}(1)=576/5329$, gap $2$, degree $1$ and $C_s=-s$ are consistent. The first model is not called singular or a lattice; no QGT is assigned at the second model's gap-closing wall. |
| 06 — higher information | The Hessian term, affine alternative and declared-connection correction are distinguished, with CONDITIONAL status. The local $E$ values pass direct recomputation, while the complete global same-$g,\Omega$/different-$E$ pair remains OPEN. The $R/S$ Stiefel patches share scalar data but differ in $F$, matrix $\mathcal Q_{yy}$ and symmetric frame information; $\mathcal Q,F,G,A$ scope is named. |
| 07 — method | The timeline and five-step checking chain make no causal or physical identification. There is no Einstein-anticipation, QGT-to-gravity, Chern-from-Bianchi, curvature-to-entropy or intrinsic-bath implication. Palomar material remains source-reported finite/local work, not freshly rerun whole-theory validation. |
| 08 — open work | Open items carry concrete next tests. The lattice is dashed and marked `⋯ PENDING MATHEMATICAL REVIEW` by `smxt45yqa`; it has no result value, proof badge or torus/lattice geometry imported from `research/chern-lattice`. The smooth $S^2$ example is explicitly not a substitute. |

No overlooked chemical/temporal law, entropy mechanism, gravity replacement,
experimental validation, worldwide-priority claim or completed-lattice claim was
found in the final visible captions examined. Occurrences of those topics are
withdrawals, scope exclusions or open next tests, not affirmative claims.

## 5. Structural, visual and accessibility checks actually run

### Independent artifact gate

```sh
PYTHONDONTWRITEBYTECODE=1 python3 research/iqgt-visuals/audit/check_artifacts.py
```

On the quiet pre-freeze artifact set at 2026-12-18T15:24:03Z this returned
**PASS, zero errors and zero warnings**. The machine-readable receipt is
[`artifact-checks.json`](artifact-checks.json). It independently parsed 10 SVGs,
10 PNGs and 3 PDFs across the canonical and architectural exports and checked:

- required eight-panel names and overview; intact SVG XML, `viewBox`, selectable
  text, exactly one root title/description, `role="img"` and valid
  `aria-labelledby`; no external SVG assets, scripts or event handlers;
- no remaining visible corruption from `\ne`, `\nu_k`, `\nabla`, or stray `$`
  text delimiters;
- valid decodable PNGs, embedded text descriptions, declared dimensions and
  strict `<262144`-byte previews;
- one-page overview PDF, nine-page reading copy, text extraction, font records,
  and all nine PDF page boxes ($1152\times720$ pt for the overview and
  $864\times547.2$ pt for each panel);
- HTML language, single `h1`, viewport, substantive alt text, unique/resolved
  IDs, local-link existence, no network-dependent assets and all status/topic
  references;
- both figure-local and atlas-wide manifests, including current source,
  generator, artifact hashes, byte sizes and recorded PNG dimensions.

All canonical panels are $1200\times760$ pixels and the canonical overview is
$1920\times1200$. The largest canonical preview is the 76,784-byte overview;
the largest detail preview is 48,894 bytes. The architectural overview is
$1800\times1500$ and 209,951 bytes. All are below the requested limit.

### Render and layout inspection

`check_render.py` used `pdftoppm` on the architectural overview, canonical
overview and all nine reading-copy pages (11 comparisons including both
instances of the overview). At 2026-12-18T15:24:22Z it returned **PASS, 11/11
comparisons**. Every PDF page was nonblank and every PNG/PDF pair agreed in
geometry. Poppler produces one optional rounding row at 100 dpi on the
$547.2$-pt panel pages; the receipt labels that one-pixel crop explicitly rather
than hiding it. Maximum mean absolute channel error was **5.8485/255**. Direct
correlation and quadrant coverage are recorded as diagnostics, not perceptual
proof. Temporary raster files were deleted. See
[`render-checks.json`](render-checks.json).

The architectural overview's independent DejaVu font-metric check examined 186
text elements and returned **zero outside-panel bounds and zero overlaps**.
This is a bounding-box test, not a substitute for human visual inspection.

The HTML status palette was also checked numerically. The lowest declared
status text/background contrast is 4.706:1 (ochre), above 4.5:1; the meaningful
formerly faint small text was changed to muted ink (5.882:1 on paper). Statuses
also have distinct words and marks. The page has a skip link, visible keyboard
focus, reduced-motion handling and a complete text-only edition.

### Reproduction

A full canonical figure rebuild was run with

```sh
PYTHONDONTWRITEBYTECODE=1 MPLBACKEND=Agg \
  python3 research/iqgt-visuals/figures/generate_atlas.py
```

It exited 0 and its `--verify` pass confirmed 24 artifact and 9 source records.
Independent before/after hashes found **no change in any of the 24 non-manifest
artifacts**; only the intentional manifest generation timestamp changed. The
receipt is [`reproducibility.json`](reproducibility.json). Matplotlib emitted
two nonfatal low-timestamp metadata warnings; generation, decoding, PDF checks
and byte comparison all completed successfully.

## 6. Defects found and repaired during this review

| Earlier defect | Final disposition |
|---|---|
| The energy-scaling Hamiltonian incorrectly repeated $q$ on $\sigma_z$; moment scaling omitted its fixed-amplitude assumption. | Corrected to $c(q\sigma_x+\sigma_z)/2$ in art/captions, with $c>0$ and fixed amplitudes explicit; independent eigenvalue/gap regression added. |
| Blanket `.replace("\\n", "\n")` corrupted `\ne`, `\nu_k` and `\nabla` into visible `e0`, `u_k` and `abla`. | Removed from raw math strings and regenerated SVG/PNG/PDF. Final visible-text and extracted-text scans pass. |
| Dipole weights $w$ and oscillator strengths $f$ were briefly conflated, producing an apparent staircase off-by-one. | Canonical fixture now states $w=(1,1)$, $f=2\Delta w=(2,4)$ and $S(k)=2+2^{k+2}$ everywhere; design and detailed plots use the same fixture. |
| A caption called the qutrits' full scalar QGT identical despite opposite curvature; layer counterexample and higher-order conditional tiers were incomplete. | Caption now says identical scalar metric/rungs with explicit $Q$ and $\Omega$ differences. COUNTEREXAMPLE and CONDITIONAL badges match the claims. |
| Same-QGT/different-gap content appeared only in descriptions, not the initial panel; $D$ was undefined in the text edition. | Visible energy-scaling callout added; $D=g(V,V)g(W,W)-g(V,W)^2=r g(W,W)-y^2$ is explicit in art and text. |
| Duplicate root SVG titles, preliminary colours/marks, low-contrast faint text, and an imprecise overview phrase “curvatures cancel.” | Exactly one accessible root title remains; V1/V2/V3 share tokens and marks; meaningful small text uses accessible muted ink. Overview now says internal curvature cancels **in total**, while own signed curvatures add. |
| Active rebuilds transiently invalidated central hashes and one raster read. | Checks were rerun only on a quiet set. No transient file is presented as a final failure; final central verification is a separate freeze gate below. |

## 7. Coverage and access limitations

- PDFs are vector and text-searchable but **untagged**. Tagged reading order is
  not certified; use the accessible SVG or the complete HTML/text edition.
- Native SVG accessibility varies by browser and assistive technology. No
  hands-on screen-reader, browser-matrix, low-vision or physical-print test was
  performed. Font-metric and raster comparisons do not establish that access.
- SVG text relies on locally available DejaVu/generic fonts and can vary when
  they are unavailable; there is no network-font fallback. Small PNG labels are
  previews, so close reading should use SVG/text rather than enlarging pixels.
- The atlas does not independently rerun Lean, Palomar, primary-source review,
  experimental data or the separate lattice campaign. Exact scripts support the
  displayed arithmetic but do not turn ordinary proofs into new formal proofs.
- No claim of worldwide novelty, source-fidelity certification, physical model
  validation or lattice acceptance is made by this visual audit.

## 8. Rebuild and freeze order

The composition commands are:

```sh
python3 research/iqgt-visuals/figures/generate_atlas.py
python3 research/iqgt-visuals/report/build_index.py
python3 research/iqgt-visuals/report/build_manifest.py
python3 research/iqgt-visuals/report/validate.py
```

The independent checks are `check_math.py`, `check_artifacts.py` and
`check_render.py` in this audit directory. Because the atlas-wide manifest also
hashes this audit, **rerun `build_manifest.py` and `validate.py` after any audit
file changes**. A later read-only audit should direct its `--output` to a member
scratch path so that it does not invalidate the frozen manifest.

**Final central-freeze verdict:** independent substantive **PASS**; central
stage-1 **PASS**. No later audit edits are needed; the central manifest's final
mechanical hash refresh does not change this verdict.
