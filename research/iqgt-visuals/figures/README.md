# Canonical IQGT atlas figures

This directory is the computational/figure lane of the visual synthesis. It
contains eight detailed panels, a one-page overview, and a vector reading copy.
It does **not** contain a new proof, a new independent Lean gate, experimental
data, or a result from the separate lattice review.

## Reproduce and verify

From the project root, with the existing Python 3, NumPy, Matplotlib, Pillow,
and `pdfinfo` (no installation or network access):

```sh
PYTHONDONTWRITEBYTECODE=1 MPLBACKEND=Agg \
  python3 research/iqgt-visuals/figures/generate_atlas.py

PYTHONDONTWRITEBYTECODE=1 \
  python3 research/iqgt-visuals/figures/generate_atlas.py --verify
```

The generator refuses to proceed if a pinned manuscript/design source hash
changes. The second command rechecks every recorded source and artifact hash.
`manifest.json` records bytes, SHA-256, PNG dimensions, every PDF page size,
software versions, generation time, source snapshot time, and limitations.
The HTML entry and longer visible captions are at `../index.html`.

## Reading artifacts

- `overview.svg`, `overview.png` (1920×1200), `overview.pdf` (one page,
  1152×720 pt): compact eight-topic summary.
- `atlas.pdf`: overview followed by the eight detailed panels (nine pages).
- `panel-01-carriers` through `panel-08-open-work`, each as accessible SVG and
  1200×760 PNG. Every PNG is below 256 KiB.
- `atlas-content.json`: titles, written statuses, source locators and SVG text
  alternatives for composition.
- `data/exact-values.json`: exact plotted values and model labels.

The counterexample mark is ×; pending review is ⋯. Status words and marks are
always present, never colour alone. The lattice is explicitly **PENDING REVIEW**
by a separate mathematical team; the smooth sphere is not promoted to a lattice
construction. No candidate lattice file is read, modified, or certified here.

## Exact numerical inputs

The staircase is the existing algebraic fixture in `moments/checks.py`, not an
experimental spectrum: dipole weights $w=(1,1)$ and gaps $\Delta=(1,2)$, hence
$f=(2,4)$ and

$$S(k)=2+2^{k+2},\qquad
  \rho_k=\frac{1+2^{k+2}}{1+2^{k+1}}.$$

The sphere panel uses only $f(r)=r^5-(10/3)r^3+5r$ and its exact derived metric
components. At $r=1$, $g_{rr}=0$, $g_{\phi\phi}=576/5329$, the spectral gap is
2, and $C_s=-s$. The energy-scaling witness assumes $c>0$ and fixed amplitudes.

## Accessibility and verification limits

Every outer SVG has `role="img"`, one title and description, selectable local
text, and no external resource reference. PNG descriptions are embedded in
metadata and exposed as visible HTML alternatives by the composition lane.
The PDFs are vector and text-searchable but **not tagged**; reading order and
tagged-PDF accessibility are not certified. SVG uses local DejaVu fonts and
may vary slightly if unavailable; there is no network font fallback.

Exact arithmetic in this generator is a falsification/reproduction check, not
an independent proof of the manuscript. Historical and finite/local formal
status remains source-reported. The source reports and the separate
`research/chern-lattice` candidate work were not modified or rebuilt.
