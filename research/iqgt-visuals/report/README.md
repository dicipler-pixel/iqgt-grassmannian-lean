# V3 composition and accessibility notes

This lane owns the offline entry page, caption/status composition, text
alternatives and structural validator. It does **not** add a mathematical proof
or change the accepted reports. Source files were pinned at
`2026-12-18T15:00:25+00:00`; the accepted manuscript SHA-256 is
`4773d49923b17cbd1ee2dc41865d40b530ebda2e293c4aaa074f62fb01112862`.
All seven requested sources and their hashes are checked by `validate.py`.

## Entry points and outputs

- `../index.html` — one self-contained HTML document (inline CSS; no JavaScript,
  external font, KaTeX runtime, network content or iframe), linked to both the
  one-page overview PDF and the nine-page overview-plus-panels reading copy.
  The file row also links V1’s same-scope two-column large-text overview for
  close reading. PDFs are untagged; SVG/text editions carry the accessible
  alternative.
- `caption-ledger.json` — the single structured source for all eight HTML
  captions, equations, status lists, scope boundaries and source locators.
- `text-alternative.txt` — complete linear text edition.
- `panels/p01-carriers.txt` … `panels/p08-boundary.txt` — direct per-panel text
  alternatives linked beside each artwork.
- `atlas.css` — source of the inline style, using `design/tokens.json` colours,
  visible focus, reduced-motion handling, responsive sizing and print rules.
- `build_index.py` — deterministic standard-library builder. It reads actual
  PNG IHDR dimensions when previews exist, so HTML dimensions do not drift.
- `build_manifest.py` — deterministic atlas-wide source/artifact manifest,
  including HTML/captions/text alternatives, figures and audit. It records bytes,
  hashes, PNG/SVG dimensions and `pdfinfo` page geometry; PDF tag semantics are
  explicitly not certified.
- `validate.py` — strict, read-only composition checker (apart from console
  output). It checks eight panels, local links, duplicate/unresolved IDs,
  source hashes, SVG root accessibility metadata and selectable text, PNG
  dimensions/bytes, the one-page PDF and the figure manifest. PNGs must each be
  strictly under `262144` bytes.

## Rebuild

From the project root, in this order:

```sh
python3 research/iqgt-visuals/design/render_overview.py
python3 research/iqgt-visuals/figures/generate_atlas.py
python3 research/iqgt-visuals/report/build_index.py
python3 research/iqgt-visuals/report/build_manifest.py
python3 research/iqgt-visuals/report/validate.py
```

The first command belongs to V1 and the second to V2. V3 uses only Python's standard library and
never runs Lean, installs a package, fetches a resource or edits an accepted
report. A rebuild of `build_index.py` is required after any artwork rename;
pixel-only changes are picked up automatically.

## Accessibility and mathematical typography

The detailed and overview SVGs are the authoritative vector renderings. They
must have a root `title`, `desc`, `role="img"`, `aria-labelledby`, a valid
`viewBox`, and selectable SVG text. HTML `<img>` elements have concise alt text
plus `aria-describedby` captions. Every panel links its complete text edition;
keyboard focus is visible, navigation has a skip link, and horizontal equation
regions are focusable on small screens.

Equations are **not** delegated to a web renderer. The artwork uses embedded
SVG text/geometry, while expandable captions repeat the decisive equations as
self-contained Unicode/plain mathematical text. This is deliberately a
text-alternative strategy, not an external KaTeX dependency. Native SVG
accessibility varies by browser/screen reader, so the full text edition remains
necessary. Automatic checks do not replace hands-on screen-reader, low-vision
or print inspection.

Statuses are written and use V1's marks: `● PROVED HERE`, `■ REUSED KNOWN`,
`× COUNTEREXAMPLE`, `○ OPEN`, `◇ CONDITIONAL`, and `⋯ PENDING REVIEW`. Colour is
never the only cue. `▣ ABSTRACT LEAN SUBSET ONLY` is a separate scope badge, not
a seventh proof tier. It identifies the five abstract real-inner-product
residual declarations without implying a checked matrix/Frobenius/J/trace
bridge. `PROVED HERE` carries no worldwide-priority claim.

## Caption decisions that protect scope

1. The residual panel retains the unscaled factor `r`, orientation `b`, and
   `V=0,W≠0` explicitly; the determinant inequality remains reused known.
2. The momentum staircase uses the canonical dipole weights `w=(1,1)` and gaps
   `Δ=(1,2)`, hence `f=(2,4)`, `S(k)=2+2^(k+2)` and
   `ρ_k=(1+2^(k+2))/(1+2^(k+1))`. This is an exact chosen example, not data.
   For `c>0`, the same-QGT/different-gap witness has `H_c(q)=c(qσ_x+σ_z)/2`; fixed
   amplitudes are stated beside `M_c(p)=c^p M(p)`.
3. The sphere panel is explicitly an `S²` construction with an interior
   Gram-null circle, gap `2` and `C_s=−s`. Its contrast is the genuinely
   singular translated-monopole continuation, not a claimed lattice.
4. Higher-order captions distinguish a local nonzero `E` witness from the open
   global same-`g,Ω`, different-`E` map pair, and name `𝓠,F,G,A` information.
5. The open-work panel treats lattice work only as `PENDING MATHEMATICAL REVIEW`
   by `smxt45yqa`. No candidate result is read into or promoted by the atlas.

The final independent verdict and any residual visual/access limitations are
in `../audit/REPORT.md`; mathematical acceptance remains in the original
`research/iqgt-ladder/` sources.


## Observed checks on the frozen artifact set

The final composition was rebuilt twice with identical `index.html`,
`manifest.json`, `caption-ledger.json` and text-edition hashes. On the current
artifact set:

- `figures/generate_atlas.py --verify` reports **PASS: 24 artifact hashes, 9
  source hashes**, with recorded dimensions and preview-size checks;
- `report/validate.py` reports **PASS** for all eight panels, both one-page
  overview offerings, the nine-page reading copy, local links, text
  alternatives, SVG accessibility metadata and central-manifest consistency;
- an independent run of `audit/check_artifacts.py` by this lane reports **0
  errors / 0 warnings** across 10 SVGs, 10 PNGs and 3 PDFs (V4 owns the official
  audit receipt);
- `audit/check_render.py` reports **PASS on 11 PDF/PNG comparisons**. The eight
  detail pages have a documented one-pixel Poppler height-rounding row, cropped
  only for comparison; no page is blank. Channel MAE is 3.27–5.85 on a 0–255
  scale. The overview has 93.93% exactly equal RGB pixels and zero offset is the
  best of 25 tested integer shifts. These are raster checks, not a perceptual
  publication certificate;
- canonical PNG previews are below 77 KiB and the alternative large-text PNG is
  about 205 KiB, all below the 256 KiB requirement.

No script certifies tagged reading order, browser/screen-reader behaviour or a
human print inspection. Those limits, rather than just the passing exit codes,
are part of the delivered scope. V4's final independent mathematical/visual
verdict is in `../audit/REPORT.md`.
