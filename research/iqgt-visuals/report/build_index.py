#!/usr/bin/env python3
"""Build the offline IQGT atlas index and its equivalent text-only edition.

Standard library only. Run from any directory:
    python3 research/iqgt-visuals/report/build_index.py
The script does not fetch content, execute mathematics, or modify source reports.
"""
from __future__ import annotations

import html
import json
import struct
from pathlib import Path

ATLAS = Path(__file__).resolve().parents[1]
ROOT = ATLAS.parent.parent
REPORT = ATLAS / "report"
FIGURES = ATLAS / "figures"
SOURCE_PIN = "2026-12-18T15:00:25+00:00"
MANUSCRIPT_HASH = "4773d49923b17cbd1ee2dc41865d40b530ebda2e293c4aaa074f62fb01112862"

STATUS = {
    "proved": ("●", "PROVED HERE"),
    "reused": ("■", "REUSED KNOWN"),
    "counterexample": ("×", "COUNTEREXAMPLE"),
    "open": ("○", "OPEN"),
    "conditional": ("◇", "CONDITIONAL"),
    "pending": ("⋯", "PENDING REVIEW"),
}
STATUS_HELP = {
    "proved": "Ordinary exact proof organized in this synthesis; no worldwide-priority claim.",
    "reused": "Established or source-reported mathematics, deliberately not renamed as a new result.",
    "counterexample": "An exact mathematical witness against an inference, not an experimental claim.",
    "open": "Not established by the accepted manuscript.",
    "conditional": "Valid only with the stated carrier, convention, support or connection hypotheses.",
    "pending": "Under separate mathematical review; no conclusion or candidate result is imported.",
}

PAP = "../iqgt-ladder/paper/iqgt-renewed.md"
SRC = "../iqgt-ladder/paper/SOURCES.md"
LEDGER = "../iqgt-ladder/audit/CLAIM_LEDGER.md"
FRAME = "../iqgt-ladder/notes/FRAMING.md"
LAYERS = "../iqgt-ladder/layers/REPORT.md"

PANELS = [
    {
        "id": "p01-carriers", "number": "01", "slug": "panel-01-carriers",
        "title": "Separate carriers, one fixed convention",
        "statuses": ["reused"],
        "alt": "Flow from base parameters to Hamiltonian to selected orthogonal projector, with frame, coordinates and evolution kept in separate labelled slots.",
        "lead": "The orthogonal spectral projector is the geometric carrier. Coordinates, eigenframes and any evolution law are separate inputs; the diagram does not infer one from another.",
        "equations": [
            "x ⟶ H(x) ⟶ Π(x),    Π = Π† = Π²",
            "QΠ(A,B) = Tr(Π A†B) = ⟨RAΠ,RBΠ⟩HS,    R = I−Π",
            "Real self-adjoint V,W:  QΠ(V,W) = gΠ(V,W) − (i/2)ΩΠ(V,W)",
            "gΠ(V,W) = ½Tr(VW);  ΩΠ(V,W) = i Tr(Π[V,W]);  JΠV = i[Π,V]",
        ],
        "facts": [],
        "scope": "The sign convention is fixed throughout the atlas. The real-tangent curvature formula is not exported to arbitrary complexified or oblique tangents. This projector geometry is reused known mathematics, not a new-priority claim.",
        "sources": [("Manuscript §§1–1.1, Eqs. (1)–(5)", PAP), ("Framing, Part I", FRAME)],
    },
    {
        "id": "p02-residual", "number": "02", "slug": "panel-02-residual",
        "title": "The residual makes saturation exact",
        "statuses": ["proved", "reused", "open"], "formal": True,
        "alt": "Exact residual decomposition against V and J-projector V, with oriented saturation, the V equals zero boundary and a separate abstract Lean scope badge.",
        "lead": "The unscaled residual turns the determinant deficit into a squared distance. Saturation becomes an explicit self-adjoint partner condition, including its orientation and zero cases.",
        "equations": [
            "X = JΠV;  r = g(V,V), y = g(V,W), x = g(X,W) = Ω(V,W)/2",
            "Z₀ = rW − yV − xX;  ‖Z₀‖² = r(rg(W,W) − y² − x²)",
            "D = g(V,V)g(W,W) − g(V,W)² = r g(W,W) − y²",
            "D − Ω²/4 = r‖W − aV − bJΠV‖² ≥ 0,  a = y/r, b = Ω/(2r)",
            "Unscaled saturation ⇔ Z₀ = 0;  sign(b) records orientation",
            "V = 0: the inequality is 0 = 0 for every W; W need not vanish, and the normalized partner formula is not necessary",
        ],
        "facts": [],
        "scope": "ABSTRACT LEAN SUBSET ONLY: five declarations check the identity and residual criterion in an abstract real inner-product space. The matrix/Frobenius/JΠ/trace instantiation remains OPEN. The determinant bound itself is REUSED KNOWN; the exact residual organization is PROVED HERE without a novelty-priority claim.",
        "sources": [("Manuscript §1.2, Eqs. (6)–(8)", PAP), ("Claim ledger, D1 residual scope", LEDGER)],
    },
    {
        "id": "p03-momentum", "number": "03", "slug": "panel-03-momentum",
        "title": "One spectrum, reweighted—not a new spectrum",
        "statuses": ["proved", "reused", "counterexample", "conditional"],
        "alt": "Effective-gap staircase for one fixed two-gap spectrum, beside fixed-projector energy scaling and two scalar-indistinguishable couplings with different signed curvature.",
        "lead": "Changing k tilts weights on one fixed positive-gap spectrum. Two distinct separations follow: equal QGT does not fix the gap, and complete scalar ladder data do not fix signed curvature.",
        "equations": [
            "fₘ = 2Δₘ|aₘ|²;  S(k) = Σₘ fₘΔₘᵏ;  νₖ(m) = fₘΔₘᵏ/S(k)",
            "ρₖ = S(k+1)/S(k) = Eνₖ[Δ];  ρₖ₊₁ − ρₖ = Varνₖ(Δ)/ρₖ ≥ 0",
            "ρₖ → Δmin as k → −∞;  ρₖ → Δmax as k → +∞",
            "For c>0: Hc(q) = c(qσx+σz)/2 ⇒ same projector and QGT, Δc = c√(q²+1); fixed amplitudes give Mc(p) = c^pM(p)",
            "Qutrit pair: identical scalar metric g and every real-direction oscillator rung, but Qxyᴬ = 2i, Qxyᴮ = 0 and Ωxyᴬ = −4, Ωxyᴮ = 0",
            "CONDITIONAL: gDD = M(−2) = S(−3)/2 = β₀ for H₀+λD, fixed selected state and matching positive-gap conventions",
        ],
        "facts": ["The plotted fixture has equal dipole weights w₀=w₁=1 and gaps Δ=(1,2), hence oscillator strengths f=(2,4), S(k)=2+2^(k+2), and ρₖ=(1+2^(k+2))/(1+2^(k+1)). It is an exact algebraic example, not measured data."],
        "scope": "The staircase is monotone because the increment is normalized variance. Neither reweighting nor energy scaling supplies an evolution interpretation. The polarizability identity is conditional cross-terminology; a single rung cannot reconstruct the spectral measure.",
        "sources": [("Manuscript §§2.1–2.4, Eqs. (9)–(20)", PAP), ("Claim ledger, D3, D6 and rung nonuniqueness", LEDGER)],
    },
    {
        "id": "p04-layers", "number": "04", "slug": "panel-04-layers",
        "title": "Moving layers: which jet is moving?",
        "statuses": ["proved", "counterexample", "reused"],
        "alt": "Total, external induced and internal layer jets feed an exact QGT defect formula, with internal metric cost and cancelling signed internal curvature labelled separately.",
        "lead": "Actual own-layer derivatives differ from external induced tangents. Their exact decomposition makes the internal QGT sum real: metric costs subtract, while signed internal curvature cancels in the total.",
        "equations": [
            "Eα = Lα(V),  Iα = Vα−Eα;  Σα Eα = ∂xΠ,  Σα Iα = 0",
            "Qtotal(V,W) = Σα Qown,α(V,W) − 𝓘(V,W),    Im 𝓘 = 0",
            "𝓘(V,W) = Σα<β 2 Re Tr(Aαβ†Bαβ)",
            "Own signed curvatures add; internal metric Gram costs subtract from the total",
        ],
        "facts": ["Aligned saturation can still fail in total: (D₁,Ω₁)=(1,2), (D₂,Ω₂)=(4,4), B_ind=6, but det G=10 and BΠ=2√10>6."],
        "scope": "Induced tangents and actual layer paths must not be interchanged. There is no universal ordering of total and own-layer scalar bounds. The induced fixed-total decomposition is REUSED KNOWN; the actual moving-jet derivation and countercontrols are PROVED HERE.",
        "sources": [("Manuscript §§3.1–3.2, Eqs. (21)–(25)", PAP), ("Claim ledger, D2 and aligned-saturation counterexample", LEDGER)],
    },
    {
        "id": "p05-topology", "number": "05", "slug": "panel-05-topology",
        "title": "A Gram-null circle is not a bundle wall",
        "statuses": ["proved", "counterexample", "reused"],
        "alt": "Smooth radial sphere profile with an interior metric-null circle contrasted against a genuinely singular translated-monopole continuation wall.",
        "lead": "On a smooth degree-one S² construction, nonzero Chern charge survives an entire interior circle with a zero radial metric row. A separate translated-monopole model supplies the genuinely singular continuation contrast.",
        "equations": [
            "γ(z) = z(5 − (10/3)|z|² + |z|⁴);  f(r) = r⁵ − (10/3)r³ + 5r;  f′(r) = 5(r²−1)²",
            "grr = f′²/(1+f²)²;  gφφ = f²/(1+f²)²;  Ωˢrφ = −2sff′/(1+f²)²",
            "At r=1: f=8/3, grr=0, gφφ=576/5329, Ωˢrφ=0;  spectral gap = 2",
            "Cs = (1/2π)∫Ωˢ = s[1/(1+f²)]₀^∞ = −s,  s=±1",
        ],
        "facts": [],
        "scope": "This is a smooth S² map, not a torus or lattice. Rank, bundle and gap remain smooth at the interior r=1 circle, although the pullback metric degenerates. At the translated-monopole gap closings μ=±1, selected projectors cannot be continued and no wall QGT is assigned. That wall-exchange result is REUSED KNOWN; the radial construction does not make singular continuations harmless.",
        "sources": [("Manuscript §3.3, Eqs. (26)–(28)", PAP), ("Layers report §§5–6, only for the sphere/wall contrast", LAYERS)],
    },
    {
        "id": "p06-information", "number": "06", "slug": "panel-06-higher-information",
        "title": "Higher order needs a connection; trace loses data",
        "statuses": ["proved", "reused", "counterexample", "conditional", "open"],
        "alt": "Raw rank-three coordinate Hessian corrected by a declared base connection, followed by a filter from full frame data to scalar metric and curvature with an exact Stiefel counterexample.",
        "lead": "Two independent information repairs are needed: a declared base connection for rank-three covariance, and full frame data where scalar traces discard matrix and connection content.",
        "equations": [
            "Qα;βγ = Tr(P DαDβγ);  the raw coordinate change has an extra term J^α_a H^δ_bc Q^(x)_αδ",
            "Q∇α;βγ = Tr[P Dα(Dβγ − Γᵟβγ Dδ)]",
            "Re Qᴸᶜ = 0;  Qᴸᶜα;βγ = −(i/2)Eα;βγ",
            "Local qutrit at (1,0): Eₓ;ₓᵧ = Eₓ;ᵧₓ = 1/9 and Eᵧ;ᵧᵧ = 2/9",
            "Stiefel patches R,S share scalar g=diag(2,1) and Ω=0, but Fᴿ≠0, Fˢ=0 and the symmetric matrix G differs",
        ],
        "facts": [],
        "scope": "The raw hierarchy and derivative identities are REUSED KNOWN. Gauge invariance is not base-coordinate covariance, and the connection must be declared. Scalar Q=tr 𝓠 does not recover all 𝓠,F,G,A data. A local nonzero E witness does not close the OPEN request for two complete maps with identical g,Ω everywhere but different E.",
        "sources": [("Manuscript §§4.1–4.3, Eqs. (29)–(36)", PAP), ("Source register §§2 and 4", SRC)],
    },
    {
        "id": "p07-method", "number": "07", "slug": "panel-07-method",
        "title": "Historical method, not identification",
        "statuses": ["reused"],
        "alt": "Five-step chain of carrier, inverse hypotheses, continuation class, signed normalization and explicit countertests, separated from a source-bounded historical strip.",
        "lead": "The historical comparison is a checklist for mathematical discipline, not a derivation of one geometry from another. Source-bounded episodes stay distinct from the IQGT carrier.",
        "equations": [],
        "facts": [
            "CARRIER — define the intrinsic object before choosing a chart",
            "INVERSE — state metric, rank and invertibility hypotheses",
            "CONTINUATION — separate local identities from global bundle regularity",
            "SIGN — calibrate conventions with normalized, signed witnesses",
            "FALSIFY — retain exact counterexamples and source-access boundaries",
        ],
        "scope": "The 1905 operational transformations, Minkowski’s separate 1909 indefinite geometry and the 1913–1916 revisions do not supply an IQGT derivation. No Chern-from-Bianchi, QGT-to-gravity, curvature-to-entropy or intrinsic-bath implication is drawn. Finite/local historical integrations remain source-bounded REUSED KNOWN work, not whole-theory validation.",
        "sources": [("Manuscript §§5.1–5.3", PAP), ("Framing, Part V", FRAME), ("Source register §§1 and 5", SRC)],
    },
    {
        "id": "p08-boundary", "number": "08", "slug": "panel-08-open-work",
        "title": "The boundary is a test programme",
        "statuses": ["open", "pending"],
        "alt": "Concise open ledger pairing each unresolved mathematical bridge with a decisive next test, plus a dashed pending-review lattice box with no result claimed.",
        "lead": "Every open item is paired with a falsifiable next certificate. The lattice entry is a review marker only: it contributes no proved value, geometry or success badge to this atlas.",
        "equations": [],
        "facts": [
            "○ MATRIX BRIDGE — instantiate the residual on Frobenius space with JΠ; retain V=0,W≠0 and check the exact source hash and axiom scope",
            "○ LAYERS / FRAME — evaluate both sides in a three-layer exact example; formulate infinite-layer topology; name the retained 𝓠,F,G,A target",
            "○ GLOBAL REMAINDER — construct and independently verify two complete maps with identical g,Ω everywhere but different E; otherwise locate the obstruction",
            "○ MIXED BOUNDARY — test support-compatible SLD identities through rank change without assigning 0⁻¹ terms",
            "○ SPECTRAL DATA — provide complete positive-gap weighted data including any continuum and run both scalar-blind countertests",
            "⋯ LATTICE — PENDING MATHEMATICAL REVIEW by independent swarm smxt45yqa. Acceptance would require a gapped nonzero-Chern lattice with located det g=0 and independent gap/rank plus degree/Chern certificates; research/chern-lattice is not accepted evidence here",
        ],
        "scope": "This panel is a work list, not a result summary. The smooth S² example is not a lattice substitute. No candidate file, verdict or anticipated outcome from the independent lattice review is imported or visually promoted.",
        "sources": [("Manuscript §6.4, Open programme", PAP), ("Claim ledger, exact decisive next tests", LEDGER), ("Renewal README, deliberate non-closures", "../iqgt-ladder/README.md")],
    },
]


def esc(value: str) -> str:
    return html.escape(value, quote=True)


def png_size(path: Path, fallback: tuple[int, int]) -> tuple[int, int]:
    """Read PNG IHDR only; fall back before the computational lane has run."""
    try:
        with path.open("rb") as stream:
            header = stream.read(24)
        if header[:8] == b"\x89PNG\r\n\x1a\n" and header[12:16] == b"IHDR":
            return struct.unpack(">II", header[16:24])
    except OSError:
        pass
    return fallback


def status_html(code: str) -> str:
    mark, label = STATUS[code]
    return f'<p class="status {code}"><span class="mark" aria-hidden="true">{mark}</span>{label}</p>'


def status_text(panel: dict) -> str:
    values = [STATUS[code][1] for code in panel["statuses"]]
    if panel.get("formal"):
        values.append("ABSTRACT LEAN SUBSET ONLY")
    return "; ".join(values)


def build() -> None:
    parts: list[str] = []
    add = parts.append
    add("<!doctype html>")
    add('<html lang="en">')
    add("<head>")
    add('<meta charset="utf-8">')
    add('<meta name="viewport" content="width=device-width, initial-scale=1">')
    add('<meta name="color-scheme" content="light">')
    add('<meta name="description" content="An offline, scope-labelled visual synthesis of the accepted IQGT renewal manuscript: eight mathematical panels, exact counterexamples and open tests.">')
    add("<title>IQGT renewal — visual evidence atlas</title>")
    add("<style>")
    add((REPORT / "atlas.css").read_text(encoding="utf-8"))
    add("</style>")
    add("</head>")
    add("<body>")
    add('<a class="skip-link" href="#atlas">Skip to atlas panels</a>')
    add('<header class="masthead"><div class="wrap">')
    add('<p class="eyebrow">Mathematical synthesis · not a new proof campaign</p>')
    add("<h1>IQGT renewal:<br>visual evidence atlas</h1>")
    add('<p class="subtitle">Eight linked views of separate carriers, exact local identities, spectral weighting, moving layers, higher information and the boundary between metric, topology and unfinished work.</p>')
    add('<p class="scope-note"><strong>Reading rule:</strong> this atlas organizes evidence already scoped in the accepted manuscript. It is not a novelty or fidelity certificate. <strong>PROVED HERE</strong> means proved in this workspace, not first in literature. The smooth sphere model is not a completed lattice construction.</p>')
    add(f'<p class="meta">Source snapshot: <time datetime="2026-12-18T15:00:25+00:00">{SOURCE_PIN}</time><br>Accepted manuscript SHA-256: <code>{MANUSCRIPT_HASH}</code></p>')
    add("</div></header>")
    add('<main id="atlas" class="wrap">')
    add('<nav class="topic-nav" aria-labelledby="topic-heading"><h2 id="topic-heading">Eight panels</h2><ol>')
    for panel in PANELS:
        add(f'<li><a href="#{panel["id"]}"><span aria-hidden="true">{panel["number"]} · </span>{esc(panel["title"])}</a></li>')
    add("</ol></nav>")

    add('<details class="legend"><summary>Proof and scope labels — read before interpreting colours or marks</summary><dl>')
    for code, (mark, label) in STATUS.items():
        add(f'<div><dt><span aria-hidden="true">{mark}</span> {label}</dt><dd>{esc(STATUS_HELP[code])}</dd></div>')
    add('<div><dt>▣ ABSTRACT LEAN SUBSET ONLY</dt><dd>A scope badge for the five abstract residual declarations; it does not extend formal checking to matrix, Frobenius, JΠ, trace, topology or physical interpretations.</dd></div>')
    add('<div><dt>Exact computation</dt><dd>Symbolic fixtures and scripts are falsification support, not a substitute for the stated ordinary proof or a restricted formal artifact.</dd></div>')
    add("</dl></details>")

    ow, oh = png_size(FIGURES / "overview.png", (1800, 1500))
    add('<section class="overview" aria-labelledby="overview-title">')
    add('<p class="eyebrow">One-page overview</p><h2 id="overview-title">Object → identity → weighting → motion → topology → information → method → boundary</h2>')
    add('<p>The overview is a map, not a compressed proof. Open any detailed SVG below for the full equation and hypothesis path.</p>')
    add('<figure><a class="art-link" href="figures/overview.svg" aria-label="Open the full-resolution one-page overview SVG">')
    add(f'<img class="art" src="figures/overview.png" width="{ow}" height="{oh}" fetchpriority="high" decoding="async" alt="One-page map of the eight-panel IQGT atlas, with written proof-status labels and a dashed pending-review lattice entry." aria-describedby="overview-caption"></a>')
    add('<figcaption id="overview-caption"><div class="file-links"><strong>Overview formats:</strong><a href="figures/overview.svg">accessible SVG</a><a href="figures/overview.png">PNG preview</a><a href="figures/overview.pdf">one-page overview PDF</a><a href="figures/atlas.pdf">complete 9-page reading-copy PDF</a></div>')
    add('<div class="file-links"><strong>Large-text two-column alternative:</strong><a href="design/overview.svg">accessible SVG</a><a href="design/overview.png">PNG preview</a><a href="design/overview.pdf">one-page PDF</a></div>')
    add('<p class="meta">The alternative covers the same eight topics with larger text and no additional evidence claim.</p></figcaption></figure></section>')

    for panel in PANELS:
        slug = panel["slug"]
        width, height = png_size(FIGURES / f"{slug}.png", (1200, 760))
        add(f'<section class="panel" id="{panel["id"]}" aria-labelledby="{panel["id"]}-title">')
        add(f'<div class="panel-head"><span class="panel-number">{panel["number"]}</span><h2 id="{panel["id"]}-title">{esc(panel["title"])}</h2></div>')
        add(f'<div class="status-list" aria-label="Evidence status: {esc(status_text(panel))}">')
        for code in panel["statuses"]:
            add(status_html(code))
        if panel.get("formal"):
            add('<p class="status formal"><span class="mark" aria-hidden="true">▣</span>ABSTRACT LEAN SUBSET ONLY</p>')
        add("</div>")
        add('<figure>')
        add(f'<a class="art-link" href="figures/{slug}.svg" aria-label="Open full-resolution SVG for panel {panel["number"]}: {esc(panel["title"])}">')
        add(f'<img class="art" src="figures/{slug}.png" width="{width}" height="{height}" loading="lazy" decoding="async" alt="{esc(panel["alt"])}" aria-describedby="{panel["id"]}-caption"></a>')
        add(f'<figcaption id="{panel["id"]}-caption"><p class="lead">{esc(panel["lead"])}</p>')
        add(f'<div class="file-links"><strong>Panel formats:</strong><a href="figures/{slug}.svg">accessible SVG</a><a href="figures/{slug}.png">PNG preview</a><a class="text-only" href="report/panels/{panel["id"]}.txt">text-only panel</a></div>')
        add('<details class="math-scope"><summary>Equations, scope and source locators</summary>')
        if panel["equations"]:
            add('<ul class="equations" aria-label="Self-contained text equations">')
            for equation in panel["equations"]:
                add(f'<li tabindex="0">{esc(equation)}</li>')
            add("</ul>")
        if panel["facts"]:
            add('<ul class="facts">')
            for fact in panel["facts"]:
                add(f'<li>{esc(fact)}</li>')
            add("</ul>")
        add(f'<p class="scope"><strong>Scope boundary.</strong> {esc(panel["scope"])}</p>')
        add('<div class="sources"><p><strong>Accepted-source locators:</strong></p><ul>')
        for label, href in panel["sources"]:
            add(f'<li><a href="{esc(href)}">{esc(label)}</a></li>')
        add("</ul></div></details>")
        add('<p class="back"><a href="#atlas">Back to panel navigation</a></p>')
        add("</figcaption></figure></section>")

    add('<section class="composition" aria-labelledby="composition-title"><h2 id="composition-title">Reproduction, provenance and limits</h2>')
    add('<p><a href="manifest.json">Complete atlas manifest</a> · <a href="figures/manifest.json">Figure-lane manifest</a> · <a href="report/caption-ledger.json">Structured caption ledger</a> · <a href="report/text-alternative.txt">Complete text-only edition</a> · <a href="report/README.md">Composition notes</a> · <a href="audit/REPORT.md">Independent visual audit</a></p>')
    add("<p>From the project root, using the existing offline Python environment:</p>")
    add("<pre><code>python3 research/iqgt-visuals/design/render_overview.py\npython3 research/iqgt-visuals/figures/generate_atlas.py\npython3 research/iqgt-visuals/report/build_index.py\npython3 research/iqgt-visuals/report/build_manifest.py\npython3 research/iqgt-visuals/report/validate.py</code></pre>")
    add("<p>The figure generator uses Agg and exact scripted values. The composition builder uses only the Python standard library. No Lean run, network access, font download, TeX renderer, package installation or mutation of the accepted reports is part of this atlas build.</p>")
    add('<ul class="limitations"><li>Equations are rendered as selectable SVG text/geometry and repeated as self-contained Unicode text in the expandable captions; no KaTeX or JavaScript dependency is used.</li><li>Native SVG title/description and HTML alternatives improve access, but browser and screen-reader support varies. The PNGs are previews; use SVG or the text-only edition for close reading.</li><li>Color is never the sole status cue. Captions and direct labels carry written statuses and symbols. Print rules expose collapsed equation/scope details.</li><li>Composition checks verify links, dimensions, file budgets and accessibility metadata, not mathematical proof. The independent visual audit records mathematical/caption review.</li></ul></section>')
    add("</main>")
    add('<footer><div class="wrap">Visual synthesis of the accepted IQGT renewal · preserve the source reports’ mathematical scope · no completed-lattice, priority, physical-validation or whole-theory claim.</div></footer>')
    add("</body></html>")

    (ATLAS / "index.html").write_text("\n".join(parts) + "\n", encoding="utf-8")

    ledger = {
        "schema": "iqgt-visual-caption-ledger-1",
        "source_pin": SOURCE_PIN,
        "manuscript_sha256": MANUSCRIPT_HASH,
        "status_vocabulary": {code: {"mark": mark, "label": label, "meaning": STATUS_HELP[code]} for code, (mark, label) in STATUS.items()},
        "panels": PANELS,
    }
    (REPORT / "caption-ledger.json").write_text(json.dumps(ledger, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    text = [
        "IQGT RENEWAL — VISUAL EVIDENCE ATLAS: TEXT-ONLY EDITION",
        "========================================================",
        "",
        "Visual synthesis only; not a new proof, novelty/fidelity certificate or completed-lattice claim.",
        f"Source snapshot: {SOURCE_PIN}",
        f"Accepted manuscript SHA-256: {MANUSCRIPT_HASH}",
        "",
        "STATUS VOCABULARY",
    ]
    for code, (mark, label) in STATUS.items():
        text.append(f"{mark} {label}: {STATUS_HELP[code]}")
    text.append("▣ ABSTRACT LEAN SUBSET ONLY: only the five abstract residual declarations; matrix/Frobenius/JΠ/trace scope remains open.")
    text.extend(["", "ONE-PAGE OVERVIEW", "-----------------", "Files: figures/overview.svg, figures/overview.png and figures/overview.pdf.", "Sequence: object → identity → weighting → motion → topology → extra information → method → boundary."])
    panel_text_dir = REPORT / "panels"
    panel_text_dir.mkdir(exist_ok=True)
    for panel in PANELS:
        panel_start = len(text)
        text.extend(["", f"[{panel['id']}]", f"{panel['number']}. {panel['title'].upper()}", "=" * (len(panel["title"]) + 4), f"Status: {status_text(panel)}", f"Visual: {panel['alt']}", panel["lead"]])
        if panel["equations"]:
            text.append("Equations:")
            text.extend(f"  • {value}" for value in panel["equations"])
        if panel["facts"]:
            text.append("Details:")
            text.extend(f"  • {value}" for value in panel["facts"])
        text.append("Scope boundary: " + panel["scope"])
        text.append("Accepted sources (paths relative to research/iqgt-visuals/):")
        text.extend(f"  • {label}: {href}" for label, href in panel["sources"])
        text.append(f"Artifacts: figures/{panel['slug']}.svg and figures/{panel['slug']}.png")
        panel_text = text[panel_start:]
        (panel_text_dir / f"{panel['id']}.txt").write_text("\n".join(panel_text).lstrip() + "\n", encoding="utf-8")
    text.extend(["", "COMPOSITION LIMITS", "------------------", "SVG and HTML use native text alternatives without network fonts, scripts or TeX rendering. PNG files are previews. Caption composition does not verify mathematical proofs; consult the accepted reports and independent visual audit."])
    (REPORT / "text-alternative.txt").write_text("\n".join(text) + "\n", encoding="utf-8")
    print(f"Wrote {ATLAS / 'index.html'}")
    print(f"Wrote {REPORT / 'caption-ledger.json'} and text-alternative.txt for {len(PANELS)} panels")


if __name__ == "__main__":
    build()
