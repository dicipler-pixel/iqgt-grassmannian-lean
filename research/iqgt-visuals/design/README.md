# IQGT visual atlas — narrative and SVG architecture

Snapshot read: **2026-12-18T15:00:28Z**. This directory is visual synthesis
only. It does not prove a theorem, certify novelty or fidelity, or alter the
accepted manuscript. `PROVED HERE` means an ordinary exact proof in that
manuscript, never a first-in-literature claim.

## Deliverable architecture

- `overview.svg` is a self-contained 2400×2000 two-column, four-row visual
  abstract. `overview.png` is its 1800-pixel lightweight preview;
  `overview.pdf` is one page. The grid is intentionally large: the overview
  carries only each result's decisive equation and distinction.
- Canonical detailed computational panels use `panel-01-carriers.svg` through
  `panel-08-open-work.svg` in `../figures/`, with matching 1200×760 PNG
  previews. The semantic IDs in `panels.json` remain shorter topic IDs. The
  self-contained `../index.html` exposes each detailed SVG directly, with a
  visible caption and a text-only alternative.
- All geometry uses the tokens in `tokens.json`. Every status is written and
  marked (● proved here, ■ reused known, × counterexample, ○ open,
  ◇ conditional, ⋯ pending review); no status is encoded by colour alone.
- SVG text remains selectable/searchable in the overview. Each artifact and
  panel receives a title and description. Mathematical Unicode is backed by
  prose in the description and HTML caption, so interpretation does not rely
  on an external TeX renderer or network font.

## Narrative sequence

The sequence is **object → identity → weighting → motion → topology → extra
information → method → boundary**. This improves on a topic inventory by
making every later panel ask what the previous carrier cannot determine. It
also avoids reading the historical comparison as the source or physical target
of IQGT.

1. **Separate carriers.** Draw `x → H(x) → Π(x)` as a selected spectral
   carrier, with coordinates/frame and physical evolution in separate slots.
   Fix `Q=g−iΩ/2`, real self-adjoint tangents and `JΠV=i[Π,V]` before any
   signed quantity appears.
2. **Exact residual.** Show the decomposition against `V` and `X=JΠV`, not a
   generic determinant icon. Keep `Z0=rW−yV−xX`, the normalized factor `r`,
   orientation `b=Ω/(2r)`, and `V=0,W≠0`. Label the determinant bound reused;
   only the abstract real-inner-product residual is Lean-checked here.
3. **Spectral ladder.** Use one declared two-gap spectrum solely to compute
   the weighting staircase, never as measured data. State the variance step
   and limits. Place the energy-scaling witness beside the scalar-blind
   qutrit pair: equal QGT does not fix gap, and all scalar moments do not fix
   signed curvature.
4. **Motion and layers.** Separate total, external and internal jets visually.
   The key equation is `Q_total=ΣQ_own−I`, with `Im I=0`; metric costs
   subtract while signed internal curvature cancels in total. Keep induced
   tangents distinct from actual own-layer derivatives.
5. **Topology/walls.** The left construction is the smooth radial **S²**
   model only. Its `r=1` circle has `grr=0`, `gφφ=576/5329`, gap 2 and
   `Cs=−s`. The translated monopole is a separately labelled contrasting
   model with a genuine gap-closing continuation wall. Neither is a lattice.
6. **Higher information.** First show the Hessian term that makes raw rank
   three coordinate-sensitive, then the declared-connection correction.
   Follow it with the trace/information filter `Q,F,G,A → scalar g,Ω` and the
   exact Stiefel R/S witness. The global same-`g,Ω`, different-`E` map pair
   remains open.
7. **Method, not identification.** Use a source-bounded historical strip and
   a five-step methodological chain. There is no arrow deriving IQGT from
   Einstein, Chern from Bianchi, gravity from QGT, or entropy from curvature.
8. **Current boundary.** Pair each open item with the next decisive
   certificate. The lattice box is dashed and explicitly `PENDING REVIEW`
   under independent swarm `smxt45yqa`; no candidate value or success mark is
   imported.

## Mathematical/style guardrails

- Display the fixed convention near every sign-sensitive result. Do not use
  `Q=g+iΩ/2` interchangeably.
- Exact scripted examples are labelled **exact chosen example, not data**.
  Axes identify the plotted quantity and domain; no unlabelled random points,
  smooth decorative curves, or illustrative numerical evidence.
- Use a solid red wall only for a failed smooth spectral/bundle continuation.
  A Gram-null circle is a teal dashed locus, not a red singularity.
- Keep source and artifact statuses separate from visual polish. Exact
  arithmetic scripts are falsification support, not general formal proof.
- Avoid words and visual metaphors that imply unification, replacement of
  spacetime physics, chemical/time dynamics, dissipation, entropy production,
  experiment, priority, or completed lattice work.

## Rebuild this lane

From the project root, with the existing tools only:

```sh
python3 research/iqgt-visuals/design/render_overview.py
```

The renderer uses the already-installed `rsvg-convert`, Pillow and `pdfinfo`.
It checks all source hashes, renders the SVG/PDF, quantizes the PNG to at most
128 colours without dithering, requires the preview to be below 256 KiB,
checks eight titled/described SVG panel groups, runs the conservative DejaVu
font-metric bounds/overlap check in `check_layout.py`, and writes
`manifest.json` with source/artifact hashes, byte sizes, dimensions and PDF
page geometry.
`SOURCE_DATE_EPOCH` is pinned to the input snapshot so Cairo does not insert a
fresh PDF creation time.

No Lean, package installation, network access or source-report mutation is
part of this build. `source-hashes.json` records the exact input snapshots;
`build_overview.py` verifies them before drawing. V2's figure manifest should
add every final artifact hash, byte size and pixel/page dimension.

## Verified output and access limits

The current design render is a 2400×2000 SVG, an indexed-colour 1800×1500 PNG
below 256 KiB, and a one-page PDF. The PDF is **untagged** (Cairo limitation):
use the SVG's titles/descriptions or the HTML's visible text alternatives for
assistive technology. The overview compresses each topic to its decisive
identity; full hypotheses live in detailed panels and source links. Visual
review and hash agreement do not constitute a new mathematical or fidelity
certificate.
