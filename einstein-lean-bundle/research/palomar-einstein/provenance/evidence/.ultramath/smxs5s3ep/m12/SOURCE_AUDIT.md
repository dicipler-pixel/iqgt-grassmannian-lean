# E12 source and derivation audit

Scope: normalization of the 1916 connection formulas, exact counterexamples to dropping
hypotheses, factor-two and index/signature checks. This is not a full-corpus or full-GR
claim.

## Full-text sources actually used

### Original journal article (primary facsimile)

Albert Einstein, **“Die Grundlage der allgemeinen Relativitätstheorie,”**
*Annalen der Physik*, 4th series, vol. 49 = vol. 354, no. 7 (1916), pp. 769–822.
The PDF title and subject metadata identify the same title and page range; it has 54
pages. The complete scan was downloaded, and §§3–12 were read in the relevant full
text (not an abstract); no claim is made that every line of the article was reviewed.

- Record: <https://zenodo.org/records/7113388>
- Download: <https://zenodo.org/api/records/7113388/files/J%201916%20-%20Einstein%20-%20Die%20Grundlage%20der%20allgemeinen%20Relativitaetstheorie.pdf/content>
- Local file: `sources/einstein-1916-grundlage-german.pdf`
- SHA-256: `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`
- OCR navigation copy: `sources/einstein-1916-grundlage-german-ocr.txt`,
  SHA-256 `ff4074d1437ab5a6c12cc5fda8eec1d5046febb6c55b33e1654c4364d59bcc7e`.
  OCR glyphs in several displayed formulas are defective, so equation algebra was
  checked against the mathematical transcriptions below, not inferred from broken OCR.

### Collected Papers translation (edition identified from its front matter)

*The Collected Papers of Albert Einstein*, vol. 6, **The Berlin Years: Writings,
1914–1917**, A. J. Kox, Martin J. Klein, Robert Schulmann, eds., Princeton University
Press, 1997, **Doc. 30**, translation pp. 146–200. The first page is Alfred Engel’s
translation; the front matter says the balance is reprinted from the Perrett–Jeffery
translation (Methuen, 1923; Dover reprint, 1952). The relevant Doc. 30 full text and
front matter were read, especially §§3–12.

- Public stream: <https://archive.org/stream/EinsteinGRelativity1916/Einstein_GRelativity_1916_djvu.txt>
- Saved stream: `sources/cpae-vol6-doc30-stream.html`, SHA-256
  `6cac790697c949d5ca78b8ca920426029d2e290f18d0992bda5d0aae7a29f223`
- Text extracted from its `<pre>` element: `sources/cpae-vol6-doc30.txt`, SHA-256
  `dc6b6445287faa94fb0c5d173f6ca2dbd680d547dfc44afc18d98bb3acf3e1ba`

### Independent mathematical transcription used only for formula cross-checking

Wikisource, **“The Foundation of the Generalised Theory of Relativity”**, downloaded
from <https://en.wikisource.org/wiki/The_Foundation_of_the_Generalised_Theory_of_Relativity>,
page revision ID 15955600. Its `data-mw` fields supplied exact mathematical source for
(21), (23), (26), and (27). This is a transcription cross-check, not a separate edition
or priority claim.

- Local file: `sources/wikisource-foundation.html`
- SHA-256: `70a5e34bd53b01fe6832d0c2998a6353c7081daff7969edef6e1719225775596`

### Access holes, kept separate from full-text evidence

- The old Princeton URLs `https://einsteinpapers.press.princeton.edu/vol6-trans/158`
  and `/vol6-doc/158` redirected on this run to
  `https://einsteinpapers.press.princeton.edu/einstein-database/`, a product/database
  page (HTTP 200), not Doc. 30. They were **not** counted as full text.
- `curl -fL` on
  `https://archive.org/download/einstein_relativity/einsteinrelativity_djvu.txt`
  returned **HTTP 403**. No bypass was attempted. The separately indexed public stream
  `EinsteinGRelativity1916` above returned HTTP 200 and is the only Archive text used.
- No access hole affects the cited original: the 54-page Zenodo scan was obtained.

## Exact convention anchors

| Item | Original journal anchor | CPAE Doc. 30 anchor | Retained precision |
|---|---|---|---|
| Local line element (1) | §4, p. 777 | §4, pp. 155–156 | `ds² = -dX₁²-dX₂²-dX₃²+dX₄²`; time is coordinate 4 and signature is `---+` in the time-positive ordering used here. |
| Metric summation (3) | §4, p. 778 | §4, pp. 155–156 | The sum has `4×4` terms, twelve paired. Greek `σ,τ` here are therefore four-dimensional. |
| Local metric (4) | §4, p. 778 | §4, p. 156 | `diag(-1,-1,-1,+1)`; `g` here is covariant metric, not inverse. |
| Repeated-index note | §5, pp. 781–782 | §5, pp. 158–159 | Repeated indices summed unless expressly stated otherwise; upper/lower marks contravariant/covariant character. |
| First-kind symbol (21) | §9, p. 791 | §9, p. 168 | Formula below, including the explicit `1/2`. |
| Second-kind symbol (23) | §9, p. 792 | §9, p. 168 | Raises the last first-kind index with inverse metric `g^{τα}`. |
| Covariant vector derivative (26) | §10, p. 793 | §10, p. 170 | Minus `{μν;τ}A_τ` after `∂_νA_μ`. |
| Rank-two covariant derivative (27) | §10, p. 795 | §10, p. 172 | One negative connection term for each covariant index. |
| Metric compatibility | §12, p. 799 | §12, p. 176 | Einstein says the extension of the fundamental tensor vanishes identically **after constructing the connection above**. |

The mathematical transcription of (21), (23), and (27), written in modern derivative
abbreviations, is

$$[\mu\nu;\sigma]=\frac12(\partial_\nu g_{\mu\sigma}
 +\partial_\mu g_{\nu\sigma}-\partial_\sigma g_{\mu\nu}),$$

$$\{\mu\nu;\tau\}=g^{\tau\alpha}[\mu\nu;\alpha],$$

$$A_{\mu\nu\sigma}=\partial_\sigma A_{\mu\nu}
 -\{\sigma\mu;\tau\}A_{\tau\nu}-\{\sigma\nu;\tau\}A_{\mu\tau}.$$

No `h` symbol is introduced, avoiding metric/inverse ambiguity. Greek indices in the
source-level mapping are not silently relabelled to a spatial-only range. There is no
evidence in the read §§3–12 for a universal “Greek = spatial, Latin = time” rule;
§4(3) explicitly gives four-dimensional Greek sums. This is a convention clarification,
not a claim that no Latin index occurs anywhere in the paper.

## Derivations retained

### Symmetry and metric compatibility follow for Einstein’s constructed symbols

Swapping `μ,ν` in (21) permutes the first two terms, so `[μν;σ]=[νμ;σ]`. Since (23)
uses the same contraction on both sides, `{μν;τ}={νμ;τ}`. This is the normalization
used for `T^λ_{μν}=Γ^λ_{μν}-Γ^λ_{νμ}` in the Lean file.

Specializing (27) to `g` gives

$$(\nabla_\sigma g)_{\mu\nu}=\partial_\sigma g_{\mu\nu}
 -\{\sigma\mu;\tau\}g_{\tau\nu}-\{\sigma\nu;\tau\}g_{\mu\tau}
 =\partial_\sigma g_{\mu\nu}-[\sigma\mu;\nu]-[\sigma\nu;\mu].$$

The inverse-metric contraction in (23) gives each second equality term. Expanding the
last two first-kind symbols with (21) and using `g_{μν}=g_{νμ}` yields zero. Thus the
§12 assertion is reproduced for Einstein’s Christoffel connection. This general
smooth-metric theorem is manually derived here, **not** claimed as a general Lean
formalization; the symbolic example and the separate countermodels are checked by the
artifacts.

### Off-diagonal factor-two example

Take the independent two-dimensional example

$$g(x)=\begin{pmatrix}1&2x\\2x&1\end{pmatrix},\qquad D=1-4x^2,\qquad |2x|<1.$$

Its determinant is `D`; its inverse is
`g⁻¹ = [[1/D,-2x/D],[-2x/D,1/D]]`. The leading minor `1` and determinant `D` are
positive on the stated real domain, so this is a Riemannian example, not a Lorentzian
one. Only the derivative `∂_xg_01=∂_xg_10=2` is nonzero.

Equation (21) gives `2[00;1]=2+2-0=4`, hence `[00;1]=2`. Dropping `1/2` gives `4`.
All other first-kind components vanish, and (23) gives

$$\Gamma^0_{00}=-4x/D,\qquad \Gamma^1_{00}=2/D,$$

with every other second-kind coefficient zero. Therefore `Γ^1_00(0)=2`; the unhalved
error gives `4`. `normalization_checks.py` verifies the inverse, every coefficient,
these values, and all eight metric residuals exactly with SymPy. At `x=0` the metric and
inverse are the identity, so no hidden inverse-matrix factor explains the error.

### Strict independence counterexamples

Both examples use the invertible identity metric `g=I`, `dg=0`, and can be interpreted
as constant-coefficient smooth affine connections on a two-dimensional chart. Define
`T^λ_{μν}=Γ^λ_{μν}-Γ^λ_{νμ}` and

$$R_{\sigma\mu\nu}=\partial_\sigma g_{\mu\nu}
 -\sum_\tau\Gamma^\tau_{\sigma\mu}g_{\tau\nu}
 -\sum_\tau\Gamma^\tau_{\sigma\nu}g_{\mu\tau}.$$

1. **Torsion-free does not imply metric compatibility.** Let only
   `S^0_01=S^0_10=1`. Then all eight `T` components are zero, but direct substitution
   gives `R_001=R_010=-1` and `R_100=-2`. One nonzero residual already disproves metric
   compatibility; the script checks all components.
2. **Metric compatibility does not imply torsion-freeness.** Let only
   `C^0_01=1`, `C^1_00=-1`. Then `T^0_01=1` and `T^0_10=-1`, while all eight `R`
   components vanish by direct substitution. Lean proves all eight by reduction and
   the script independently recomputes them.

These are counterexamples to generalizing Einstein’s two properties to arbitrary
connections. They do not falsify his formulas, which satisfy both properties by the
preceding derivation.

## Index and sign certificates

The direct arithmetic checks `δ^i_i=3` in three dimensions and `δ^μ_μ=4` in four are
proved in Lean by enumerating the Kronecker terms. The Lean `Differential4` fields are
named `x1,x2,x3,x4` to preserve the source’s one-based coordinate meaning; custom `I2`
indices and matrix `0,1` labels are computational labels, not historical renumbering.
For `unitX1=(1,0,0,0)` and `unitX4=(0,0,0,1)`, reduction gives respectively
`interval1916(unitX1)=-1` and `interval1916(unitX4)=1`. The opposite `+---` expression
is separately named and gives `-1` on `unitX4`.

## Attribution and status split

- **Lean/proof strengthening:** full-text equations (1), (3), (4), (21), (23), and (27)
  informed the exact finite countermodels and convention certificates. This strengthens
  hypothesis discipline; it does not prove the whole 1916 theory.
- **Prior-art narrowing:** the same primary text narrows the §12 metric-compatibility
  statement to the constructed Christoffel connection. No novelty, priority, or complete
  bibliography claim is made. No earlier-author attribution question is settled here.
- No IQGT/layered-QGT mapping is claimed, so no analogy-D promotion occurs.
