#!/usr/bin/env python3
"""Build the self-contained IQGT visual overview; no third-party imports."""
from __future__ import annotations

import hashlib
import json
from fractions import Fraction
from html import escape
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOKENS = json.loads((HERE / "tokens.json").read_text())
RECEIPT = json.loads((HERE / "source-hashes.json").read_text())
for rel, expected in RECEIPT["sources"].items():
    actual = hashlib.sha256((ROOT / rel).read_bytes()).hexdigest()
    if actual != expected:
        raise SystemExit(f"Input snapshot changed: {rel}\nexpected {expected}\nactual   {actual}")

C = TOKENS["palette"]
SANS = TOKENS["typography"]["sans"]
MATH = TOKENS["typography"]["math"]
MONO = TOKENS["typography"]["mono"]
W, H = TOKENS["canvas"]["overview_svg"]
out: list[str] = []


def emit(value: str) -> None:
    out.append(value)


def rect(x, y, w, h, fill="none", stroke="none", sw=1, rx=0, dash=None, **attrs):
    extra = "".join(f' {k.replace("_", "-")}="{escape(str(v))}"' for k, v in attrs.items())
    d = f' stroke-dasharray="{dash}"' if dash else ""
    emit(f'<rect x="{x:.2f}" y="{y:.2f}" width="{w:.2f}" height="{h:.2f}" rx="{rx}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"{d}{extra}/>')


def line(x1, y1, x2, y2, stroke=None, sw=2, dash=None, marker=None):
    stroke = stroke or C["rule"]
    d = f' stroke-dasharray="{dash}"' if dash else ""
    m = f' marker-end="url(#{marker})"' if marker else ""
    emit(f'<line x1="{x1:.2f}" y1="{y1:.2f}" x2="{x2:.2f}" y2="{y2:.2f}" stroke="{stroke}" stroke-width="{sw}"{d}{m}/>')


def circle(cx, cy, r, fill="none", stroke="none", sw=1, **attrs):
    extra = "".join(f' {k.replace("_", "-")}="{escape(str(v))}"' for k, v in attrs.items())
    emit(f'<circle cx="{cx:.2f}" cy="{cy:.2f}" r="{r:.2f}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"{extra}/>')


def path(d, fill="none", stroke="none", sw=1, dash=None, marker=None, **attrs):
    da = f' stroke-dasharray="{dash}"' if dash else ""
    ma = f' marker-end="url(#{marker})"' if marker else ""
    extra = "".join(f' {k.replace("_", "-")}="{escape(str(v))}"' for k, v in attrs.items())
    emit(f'<path d="{d}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"{da}{ma}{extra}/>')


def poly(points, stroke, sw=3, fill="none"):
    p = " ".join(f"{x:.2f},{y:.2f}" for x, y in points)
    emit(f'<polyline points="{p}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}" stroke-linejoin="round" stroke-linecap="round"/>')


def text(x, y, value, size=20, fill=None, weight=400, anchor="start", family=None, style=None, **attrs):
    fill = fill or C["ink"]
    family = family or SANS
    st = f' font-style="{style}"' if style else ""
    extra = "".join(f' {k.replace("_", "-")}="{escape(str(v))}"' for k, v in attrs.items())
    emit(f'<text x="{x:.2f}" y="{y:.2f}" fill="{fill}" font-size="{size}" font-weight="{weight}" font-family="{escape(family)}" text-anchor="{anchor}"{st}{extra}>{escape(str(value))}</text>')


def label(x, y, value, colour="muted", size=17):
    text(x, y, value.upper(), size, C[colour], 700, letter_spacing="1.2")


def badge(x, y, key, compact=False):
    spec = TOKENS["status"][key]
    value = spec["mark"] + "  " + spec["label"]
    if compact and key == "pending":
        value = spec["mark"] + "  PENDING"
    width = 28 + len(value) * 9.3
    rect(x, y, width, 30, C["surface"], C[spec["colour"]], 1.2, 15)
    text(x + 14, y + 21, value, 16, C[spec["colour"]], 700)
    return width


def note_box(x, y, w, h, title_value, body_lines, colour="blue", fill=None):
    fill = fill or C["pale_" + colour] if "pale_" + colour in C else C["surface"]
    rect(x, y, w, h, fill, C[colour], 1.2, 10)
    text(x + 14, y + 25, title_value, 18, C[colour], 700)
    for i, value in enumerate(body_lines):
        text(x + 14, y + 49 + 22 * i, value, 17, C["ink"])


def start_panel(number, slug, title_value, statuses, description, x, y, w, h):
    pid = f"p{number:02d}-{slug}"
    emit(f'<g id="{pid}" role="group" aria-labelledby="{pid}-title {pid}-desc">')
    emit(f'<title id="{pid}-title">Panel {number}: {escape(title_value)}</title>')
    emit(f'<desc id="{pid}-desc">{escape(description)}</desc>')
    rect(x, y, w, h, C["surface"], C["rule"], 1.2, 16)
    rect(x + 18, y + 17, 48, 42, C["ink"], C["ink"], 0, 8)
    text(x + 42, y + 47, f"{number:02d}", 23, C["surface"], 700, "middle", MONO)
    text(x + 82, y + 46, title_value, 28, C["ink"], 700)
    bx = x + 82
    for status in statuses:
        bx += badge(bx, y + 62, status) + 8
    return x, y


def end_panel():
    emit('</g>')


def box_text(x, y, w, h, main, sub=None, colour="blue", main_size=24):
    rect(x, y, w, h, C["pale_" + colour], C[colour], 1.4, 10)
    text(x + w / 2, y + (32 if sub else h / 2 + 8), main, main_size, C[colour], 600, "middle", MATH)
    if sub:
        text(x + w / 2, y + 54, sub, 16, C["muted"], 400, "middle")


emit('<?xml version="1.0" encoding="UTF-8"?>')
emit(f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" role="img" aria-labelledby="atlas-title atlas-desc">')
emit('<title id="atlas-title">IQGT renewal: a visual atlas of carriers, identities and information boundaries</title>')
emit('<desc id="atlas-desc">Eight linked mathematical panels. Separate carrier, exact residual, spectral reweighting, moving layers, smooth sphere and singular wall contrast, higher-order information, historical method, and open work. All evidence statuses are written. The lattice is pending review, not proved.</desc>')
emit('<defs>')
for name, colour in (("arrow", C["muted"]), ("arrowBlue", C["blue"]), ("arrowRed", C["red"]), ("arrowOchre", C["ochre"])):
    emit(f'<marker id="{name}" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M 0 0 L 10 5 L 0 10 z" fill="{colour}"/></marker>')
emit('</defs>')
rect(0, 0, W, H, C["paper"])
rect(64, 34, 8, 128, C["blue"], rx=4)
label(92, 52, "IQGT renewal / checked-manuscript visual synthesis", "blue", 18)
text(90, 108, "Carriers, identities & information boundaries", 50, C["ink"], 700)
text(92, 146, "Eight panels · exact conventions · ordinary proofs and counterexamples kept distinct · no physical-identification claim", 23, C["muted"])
# Two-row written status legend.
legend_items = ["proved", "reused", "counterexample", "open", "conditional", "pending"]
lx, ly = 1510, 42
for i, key in enumerate(legend_items):
    col, row = i % 3, i // 3
    badge(lx + col * 275, ly + row * 43, key, compact=True)
text(1510, 146, "● proved here = no worldwide priority claim", 18, C["muted"])
text(1510, 171, "Formal badge, where present: abstract Lean subset only", 17, C["muted"])
line(64, 188, 2336, 188, C["rule"], 1.5)

M, G = 64, 24
PW, PH = 1124, 397
XS = [64, 1212]
YS = [212, 633, 1054, 1475]

# 01 carriers
x, y = XS[0], YS[0]
start_panel(1, "carriers", "Separate the carrier from the chart", ["reused"],
            "Parameters feed a Hamiltonian and selected orthogonal projector. Charts and evolution remain separate. Q equals g minus i Omega over two on real tangents.", x, y, PW, PH)
by = y + 130
box_text(x + 28, by, 126, 64, "x", "base parameters", main_size=28)
box_text(x + 198, by, 150, 64, "H(x)", "Hamiltonian", main_size=25)
box_text(x + 398, by, 142, 64, "Π(x)", "spectral selection", main_size=25)
line(x + 154, by + 32, x + 190, by + 32, C["blue"], 2.4, marker="arrowBlue")
line(x + 348, by + 32, x + 390, by + 32, C["blue"], 2.4, marker="arrowBlue")
label(x + 30, y + 225, "Do not identify these slots", "muted")
box_text(x + 28, y + 239, 244, 43, "coordinates / frame", colour="teal", main_size=18)
box_text(x + 288, y + 239, 252, 43, "physical evolution", colour="ochre", main_size=18)
text(x + 570, y + 135, "QΠ(A,B) = Tr(Π A†B)", 25, C["blue"], 500, family=MATH)
text(x + 570, y + 169, "= ⟨RAΠ, RBΠ⟩HS,  R=I−Π", 23, C["blue"], 500, family=MATH)
text(x + 570, y + 214, "Q = g − iΩ/2", 30, C["purple"], 600, family=MATH)
text(x + 570, y + 249, "JΠV = i[Π,V]", 23, C["ink"], family=MATH)
text(x + 570, y + 280, "Ω(V,W) = i Tr(Π[V,W])", 23, C["ink"], family=MATH)
text(x + 570, y + 310, "Real tangents: V=V†, W=W†", 18, C["muted"])
rect(x + 28, y + 318, 1068, 56, C["pale_blue"], rx=9)
text(x + 48, y + 353, "Carrier  ≠  coordinate chart / frame  ≠  physical clock or occupation law", 21, C["blue"], 600)
end_panel()

# 02 residual
x, y = XS[1], YS[0]
start_panel(2, "residual", "Saturation has an exact oriented residual", ["proved", "reused"],
            "The residual measures failure of the self-adjoint partner form. The abstract real inner product identity is Lean checked; the matrix bridge is not. V zero is a separate case.", x, y, PW, PH)
# Qualitative decomposition, explicitly named as such.
ox, oy = x + 86, y + 274
line(ox, oy, ox + 296, oy, C["blue"], 3, marker="arrowBlue")
line(ox, oy, ox, oy - 150, C["purple"], 3, marker="arrowBlue")
line(ox, oy, ox + 236, oy - 112, C["ink"], 2.7, marker="arrow")
line(ox + 182, oy, ox + 236, oy - 112, C["ochre"], 2, "6 5")
text(ox + 305, oy + 7, "V", 24, C["blue"], family=MATH)
text(ox - 22, oy - 162, "X=JΠV", 22, C["purple"], family=MATH)
text(ox + 242, oy - 120, "W", 24, C["ink"], family=MATH)
text(ox + 197, oy - 52, "residual", 17, C["ochre"])
text(x + 30, y + 312, "schematic decomposition; equations at right are exact", 16, C["muted"])
rect(x + 28, y + 331, 398, 40, C["pale_green"], C["green"], 1.1, 8)
text(x + 44, y + 357, "ABSTRACT LEAN SUBSET ONLY", 17, C["green"], 700)
ex = x + 454
text(ex, y + 132, "X=JΠV,  r=g(V,V),  y=g(V,W),  x=g(X,W)=Ω/2", 20, C["muted"], family=MATH)
text(ex, y + 172, "Z₀ = rW − yV − xX", 26, C["teal"], 600, family=MATH)
text(ex, y + 207, "‖Z₀‖² = r(r‖W‖² − y² − x²)", 24, C["teal"], family=MATH)
text(ex, y + 251, "D − Ω²/4 = r‖W−aV−bX‖² ≥ 0", 24, C["ink"], 600, family=MATH)
text(ex, y + 281, "D=r‖W‖²−y²;  a=y/r,  b=Ω/(2r)  (orientation)", 19, C["purple"], family=MATH)
note_box(ex, y + 300, 642, 72, "ZERO CASE", ["V=0, W≠0: inequality is 0=0;", "partner representation is not necessary."], "orange")
end_panel()

# 03 momentum
x, y = XS[0], YS[1]
start_panel(3, "momentum", "Reweight one spectrum; never invoke a clock", ["proved", "counterexample", "conditional", "reused"],
            "The exact checked fixture has dipole weights w=(1,1), gaps=(1,2), and oscillator strengths f=2 Delta w=(2,4). Energy scaling preserves QGT but changes gaps. A qutrit pair shares all scalar moments but differs in curvature.", x, y, PW, PH)
label(x + 30, y + 113, "Exact checked fixture · not data", "ochre", 15)
text(x + 30, y + 136, "w=(1,1), Δ=(1,2), f=2Δw; S=2+2^(k+2)", 15, C["muted"], family=MATH)
px0, py0, pw, ph = x + 58, y + 154, 450, 110
for val in (Fraction(1), Fraction(3, 2), Fraction(2)):
    yy = py0 + ph - float(val - 1) * ph
    line(px0, yy, px0 + pw, yy, C["rule"], 1, "5 6" if val != 1 else None)
    text(px0 - 12, yy + 6, str(float(val)), 16, C["muted"], anchor="end")
line(px0, py0 + ph, px0 + pw + 12, py0 + ph, C["muted"], 1.3)
line(px0, py0 - 4, px0, py0 + ph, C["muted"], 1.3)
# Curve: declared real-k closed form. Integer markers: exact rational values.
points = []
for i in range(401):
    k = -5 + 10 * i / 400
    rho_real = (1 + 2.0 ** (k + 2)) / (1 + 2.0 ** (k + 1))
    points.append((px0 + (k + 5) * pw / 10, py0 + ph - (rho_real - 1) * ph))
poly(points, C["ochre"], 3)
for k in range(-5, 6):
    rho = (1 + Fraction(2) ** (k + 2)) / (1 + Fraction(2) ** (k + 1))
    assert rho == (2 + Fraction(2) ** (k + 3)) / (2 + Fraction(2) ** (k + 2))
    xx = px0 + (k + 5) * pw / 10
    yy = py0 + ph - float(rho - 1) * ph
    circle(xx, yy, 4.4, C["ochre"], C["surface"], 1)
for k in (-5, 0, 5):
    xx = px0 + (k + 5) * pw / 10
    text(xx, py0 + ph + 23, str(k), 15, C["muted"], anchor="middle")
text(px0 + pw / 2, py0 + ph + 48, "real weight index k (not time)", 17, C["muted"], anchor="middle")
text(px0 + pw, py0 - 9, "ρk", 20, C["ochre"], anchor="end", family=MATH)
text(x + 30, y + 337, "Conditional rung: gDD=M(−2)=S(−3)/2=β₀", 19, C["ink"], family=MATH)
text(x + 30, y + 363, "declared response + fixed polarization only", 16, C["muted"])
ex = x + 540
text(ex, y + 132, "ρk = S(k+1)/S(k) = Eνk[Δ]", 24, C["ochre"], 600, family=MATH)
text(ex, y + 169, "ρk+1 − ρk = Varνk(Δ)/ρk ≥ 0", 23, C["ink"], family=MATH)
text(ex, y + 199, "k→−∞: Δmin     k→+∞: Δmax", 19, C["muted"], family=MATH)
note_box(ex, y + 216, 556, 76, "SAME QGT ≠ SAME GAP", ["c>0; Hc=c(qσx+σz)/2: Π,Q fixed;", "Δ=c√(q²+1); fixed amplitudes: M(p)↦c^pM(p)."], "blue")
note_box(ex, y + 298, 556, 75, "ALL SCALAR RUNGS CAN BE BLIND", ["qutrits: S_A(k)=S_B(k) for every real k;", "Ωxy^A=−4,  Ωxy^B=0."], "orange")
end_panel()

# 04 layers
x, y = XS[1], YS[1]
start_panel(4, "layers", "Moving layers: metric cost, curvature cancellation", ["proved", "reused", "counterexample"],
            "Actual own-layer jets split into external and internal parts. Internal metric costs subtract and signed internal curvature cancels in total.", x, y, PW, PH)
box_text(x + 34, y + 129, 142, 59, "Pα", "actual layer", main_size=24)
box_text(x + 338, y + 129, 142, 59, "R", "total complement", colour="teal", main_size=24)
box_text(x + 34, y + 246, 142, 59, "Pβ", "sibling layer", colour="purple", main_size=24)
line(x + 180, y + 157, x + 328, y + 157, C["teal"], 3, marker="arrowBlue")
text(x + 224, y + 144, "external Eα", 17, C["teal"], 600)
path(f"M {x+80:.2f} {y+192:.2f} C {x+40:.2f} {y+215:.2f}, {x+40:.2f} {y+231:.2f}, {x+80:.2f} {y+242:.2f}", stroke=C["purple"], sw=2.5, marker="arrowBlue")
path(f"M {x+130:.2f} {y+242:.2f} C {x+180:.2f} {y+225:.2f}, {x+180:.2f} {y+207:.2f}, {x+130:.2f} {y+192:.2f}", stroke=C["purple"], sw=2.5, marker="arrowBlue")
text(x + 187, y + 229, "internal Iα", 17, C["purple"], 600)
text(x + 250, y + 261, "ΣEα=V", 20, C["ink"], family=MATH)
text(x + 250, y + 289, "ΣIα=0", 20, C["ink"], family=MATH)
text(x + 34, y + 339, "external ≠ actual own-layer derivative", 17, C["muted"])
text(x + 34, y + 363, "induced Parseval rows are a separate identity", 16, C["muted"])
ex = x + 520
text(ex, y + 136, "QΠ = Σα Qown,α − 𝓘", 28, C["teal"], 600, family=MATH)
text(ex, y + 174, "𝓘=Σα<β 2 Re Tr(Aαβ†Bαβ)", 22, C["ink"], family=MATH)
text(ex, y + 207, "Im 𝓘=0 — internal curvatures cancel IN TOTAL", 20, C["purple"], 600, family=MATH)
text(ex, y + 242, "gΠ=Σg_own−𝓘     ΩΠ=ΣΩ_own", 22, C["ink"], family=MATH)
rect(ex, y + 268, 576, 38, C["pale_orange"], C["orange"], 1.1, 8)
text(ex + 14, y + 293, "PURE INTERNAL", 16, C["orange"], 700)
text(ex + 218, y + 293, "0 = BΠ < Bown = 1", 20, C["ink"], family=MATH)
rect(ex, y + 321, 576, 38, C["pale_orange"], C["orange"], 1.1, 8)
text(ex + 14, y + 346, "CROSSING PATHS", 16, C["orange"], 700)
text(ex + 218, y + 346, "0 = Bown < BΠ = 4", 20, C["ink"], family=MATH)
end_panel()

# 05 topology
x, y = XS[0], YS[2]
start_panel(5, "topology", "A Gram-null circle is not a continuation wall", ["proved", "counterexample", "reused"],
            "Two different models. The radial sphere has an interior metric-null circle, fixed gap and nonzero charge. The translated monopole has genuine gap closing walls and charge exchange.", x, y, PW, PH)
label(x + 28, y + 117, "Smooth radial S² construction", "teal")
label(x + 620, y + 117, "Different model · genuine wall", "red")
line(x + 590, y + 106, x + 590, y + 374, C["rule"], 1.3)
# Exact derivative plot, not an invented radial-profile curve.
px0, py0, pw, ph = x + 62, y + 141, 448, 110
maxd = 5 * (1.6**2 - 1)**2
for val in (0, 5, 10):
    yy = py0 + ph - val / maxd * ph
    line(px0, yy, px0 + pw, yy, C["rule"], 1, "4 6" if val else None)
    text(px0 - 10, yy + 5, str(val), 14, C["muted"], anchor="end")
pts = []
for i in range(81):
    r = 1.6 * i / 80
    der = 5 * (r*r - 1)**2
    pts.append((px0 + r/1.6*pw, py0 + ph - der/maxd*ph))
poly(pts, C["teal"], 3)
xx = px0 + pw/1.6
line(xx, py0 - 2, xx, py0 + ph, C["ochre"], 2, "6 5")
circle(xx, py0 + ph, 6, C["paper"], C["ochre"], 3)
text(xx + 8, py0 + 17, "r=1: f′=0", 17, C["ochre"], 700)
line(px0, py0 + ph, px0 + pw + 8, py0 + ph, C["muted"], 1.2)
line(px0, py0, px0, py0 + ph, C["muted"], 1.2)
text(px0 + pw, py0 + ph + 22, "r", 18, C["muted"], anchor="end", family=MATH)
text(px0 + pw, py0 - 7, "f′(r)", 17, C["teal"], anchor="end", family=MATH)
text(x + 30, y + 283, "f=r^5−10r^3/3+5r;  f′=5(r²−1)²", 20, C["ink"], family=MATH)
text(x + 30, y + 312, "at r=1:  g=diag(0, 576/5329)", 22, C["teal"], 600, family=MATH)
text(x + 30, y + 340, "Ωrφ^s=0  ·  gap=2  ·  Cs=−s≠0 (s=±1)", 21, C["purple"], 600, family=MATH)
text(x + 30, y + 365, "smooth S² bundle; a full interior circle; not a lattice", 16, C["muted"])
# Separate translated-monopole chamber sketch.
wx, wy = x + 642, y + 176
text(wx, y + 146, "Hμ(q)=(q−μez)·σ", 21, C["ink"], family=MATH)
line(wx + 15, wy + 42, wx + 418, wy + 42, C["muted"], 2, marker="arrow")
for mu, xxwall in ((-1, wx + 145), (1, wx + 295)):
    line(xxwall, wy + 15, xxwall, wy + 79, C["red"], 4)
    circle(xxwall, wy + 42, 8, C["red"], C["surface"], 2)
    text(xxwall, wy + 102, f"μ={mu}", 18, C["red"], 700, "middle")
text(wx + 40, wy + 33, "(0,0)", 20, C["ink"], family=MATH)
text(wx + 173, wy + 33, "(−1,+1)", 20, C["purple"], 600, family=MATH)
text(wx + 329, wy + 33, "(0,0)", 20, C["ink"], family=MATH)
text(wx + 205, wy + 131, "(C+,C−) by regular chamber", 17, C["muted"], anchor="middle")
note_box(wx, y + 314, 444, 78, "GAP CLOSES AT μ=±1", ["no QGT assigned on singular wall;", "direct-sum charge stays zero."], "red")
end_panel()

# 06 higher information
x, y = XS[1], YS[2]
start_panel(6, "higher-information", "Third order needs a connection; trace loses frames", ["reused", "proved", "counterexample", "open"],
            "General base coordinates add a Hessian term. A declared base connection repairs covariance. Stiefel examples show identical scalar QGT hiding different matrix and frame data.", x, y, PW, PH)
label(x + 28, y + 117, "Raw array under a general chart", "ochre")
text(x + 28, y + 148, "Q(y)a;bc = J^αa J^βb J^γc Q(x)α;βγ + J^αa H^δbc Q(x)αδ", 21, C["ink"], family=MATH)
text(x + 28, y + 176, "the Hessian term blocks unrestricted (0,3) covariance", 18, C["orange"])
rect(x + 28, y + 193, 513, 111, C["pale_teal"], C["teal"], 1.2, 10)
text(x + 44, y + 219, "AFFINE CHART — or declare base Γ", 17, C["teal"], 700)
text(x + 44, y + 251, "Q^∇α;βγ = Tr[P Dα(Dβγ−Γ^δβγDδ)]", 20, C["ink"], family=MATH)
text(x + 44, y + 283, "Levi–Civita: Re Q^LC=0; Q^LC=−iE/2", 19, C["teal"], family=MATH)
# Trace/filter diagram.
label(x + 580, y + 207, "Matrix / frame information", "purple")
box_text(x + 580, y + 219, 178, 47, "𝓠, F, G, A", colour="purple", main_size=21)
line(x + 766, y + 242, x + 826, y + 242, C["purple"], 2.5, marker="arrowBlue")
text(x + 781, y + 228, "trace", 16, C["muted"])
box_text(x + 836, y + 219, 238, 47, "scalar g, Ω", colour="blue", main_size=21)
text(x + 580, y + 291, "R/S patches: scalar QGT=diag(2,1), Ω=0", 18, C["ink"], family=MATH)
text(x + 580, y + 317, "but F^R≠0, F^S=0;  Qyy^R≠Qyy^S", 18, C["orange"], family=MATH)
text(x + 580, y + 340, "symmetric G and connection A also need scope", 16, C["muted"])
rect(x + 28, y + 321, 513, 51, C["pale_red"], C["red"], 1.2, 9, "7 5")
text(x + 44, y + 342, "○ OPEN: global same-g,Ω / different-E map pair", 17, C["red"], 700)
text(x + 44, y + 363, "local qutrit witness does not close this scope", 16, C["ink"])
end_panel()

# 07 method
x, y = XS[0], YS[3]
start_panel(7, "method", "Shared method is not physical identification", ["reused", "counterexample"],
            "A source-bounded historical timeline is kept separate from IQGT. Five methodological checks are shared; no QGT to gravity, Chern to Bianchi, or curvature to entropy implication follows.", x, y, PW, PH)
label(x + 28, y + 116, "Source-bounded history · comparison only", "muted")
# Chronology line connects historical dates only.
line(x + 100, y + 155, x + 1000, y + 155, C["rule"], 2)
timeline = [(x + 100, "1905", "operational\ntransformations"), (x + 520, "1909", "Minkowski explicit\nindefinite geometry"), (x + 1000, "1913–1916", "revisions; covariant\nfield equations")]
for xx, year, desc in timeline:
    circle(xx, y + 155, 7, C["muted"], C["surface"], 1)
    text(xx, y + 139, year, 19, C["ink"], 700, "middle")
    for j, ln in enumerate(desc.split("\n")):
        text(xx, y + 181 + 20*j, ln, 16, C["muted"], anchor="middle")
label(x + 28, y + 233, "The methodological chain", "blue")
steps = [("01", "object", "before chart"), ("02", "inverse / frame", "+ regularity"), ("03", "signed", "normalization"), ("04", "local identity", "≠ global class"), ("05", "declared model", "earns hypotheses")]
for i, (num, a, b) in enumerate(steps):
    sx = x + 28 + i * 215
    rect(sx, y + 246, 186, 66, C["pale_blue"], C["blue"], 1, 9)
    text(sx + 12, y + 265, num, 14, C["blue"], 700, family=MONO)
    text(sx + 93, y + 283, a, 17, C["ink"], 600, "middle")
    text(sx + 93, y + 303, b, 16, C["muted"], anchor="middle")
    if i < 4:
        line(sx + 189, y + 279, sx + 208, y + 279, C["blue"], 1.8, marker="arrowBlue")
rect(x + 28, y + 327, 1068, 46, C["pale_orange"], C["orange"], 1.1, 9)
text(x + 44, y + 347, "×  Bianchi/tensor divergence  ≠  Chern integral c₁∈ℤ;  QGT  ≠  spacetime metric", 18, C["orange"], 700)
text(x + 44, y + 367, "No Einstein-anticipation, gravity-replacement, entropy or bath implication.", 16, C["ink"])
end_panel()

# 08 boundary
x, y = XS[1], YS[3]
start_panel(8, "boundary", "Open ledger: each gap needs a new certificate", ["open", "pending"],
            "Open matrix bridge, global remainder, layer frame and mixed support tasks each require new certificates. The lattice is only pending mathematical review; no result is imported.", x, y, PW, PH)
label(x + 30, y + 118, "Open item", "red")
label(x + 430, y + 118, "Next decisive certificate", "muted")
rows = [
    ("Matrix / JΠ bridge", "Frobenius instantiation; retain V=0,W≠0"),
    ("Global E independence", "two complete maps: same g,Ω; E differs"),
    ("∞ layers / non-Abelian", "tail convergence; report 𝓠,F,G,A separately"),
    ("Mixed rank boundary", "support-compatible SLD; never assign 0⁻¹"),
]
for i, (a, b) in enumerate(rows):
    yy = y + 144 + 39*i
    line(x + 28, yy + 13, x + 1096, yy + 13, C["rule"], 1)
    text(x + 30, yy, "○ " + a, 18, C["red"], 600)
    text(x + 430, yy, b, 18, C["ink"])
# Pending lattice is deliberately dashed and isolated from proved content.
rect(x + 28, y + 296, 1068, 77, C["pale_ochre"], C["ochre"], 2, 10, "9 6")
text(x + 44, y + 320, "⋯  LATTICE — PENDING MATHEMATICAL REVIEW", 19, C["ochre"], 800)
text(x + 44, y + 344, "located det g=0 is insufficient: independent gap/rank + degree/Chern certificates", 17, C["ink"])
text(x + 44, y + 365, "research/chern-lattice · swarm smxt45yqa · no candidate result or completion imported", 16, C["muted"])
end_panel()

# Footer / scope record.
line(64, 1900, 2336, 1900, C["rule"], 1.5)
text(64, 1934, "IQGT visual atlas · snapshot 2026-12-18 · visual synthesis of accepted manuscript, not a new proof or fidelity certificate", 19, C["muted"])
text(64, 1965, "Sign convention throughout: Q=g−iΩ/2; Ω=iTr(Π[V,W]); radial sphere Cs=−s.  Detailed panel captions retain hypotheses and formal-scope limits.", 18, C["ink"])
text(2336, 1965, "01 / 01", 18, C["muted"], 700, "end", MONO)
emit('</svg>')

(HERE / "overview.svg").write_text("\n".join(out) + "\n", encoding="utf-8")
print(f"wrote {HERE / 'overview.svg'} ({(HERE / 'overview.svg').stat().st_size} bytes)")
print(f"verified {len(RECEIPT['sources'])} source hashes at {RECEIPT['observed_utc']}")
