#!/usr/bin/env python3
"""Generate the checked IQGT visual synthesis (no network, no TeX, Agg only).

Run from the project root:
    python3 research/iqgt-visuals/figures/generate_atlas.py
Verify source and artifact hashes afterwards:
    python3 research/iqgt-visuals/figures/generate_atlas.py --verify

All plotted numerical fixtures are exact examples already present in the
accepted manuscript or its checked scripts. This is evidence synthesis, not a
new proof, an independently rebuilt Lean gate, or a physical/experimental test.
"""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import math
import os
import platform
import re
import sys
import subprocess
from fractions import Fraction
from pathlib import Path

os.environ.setdefault("MPLBACKEND", "Agg")
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.backends.backend_pdf import PdfPages
from matplotlib.patches import Circle, FancyArrowPatch, FancyBboxPatch, Polygon
from PIL import Image, PngImagePlugin

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[2]
assert ROOT.name == "repo", f"unexpected project root: {ROOT}"

C = {
    "ink": "#17242D", "muted": "#52616A", "faint": "#52616A",
    "bg": "#F7F5F0", "paper": "#FFFFFF", "line": "#C7D0D3",
    "proved": "#2E6B57", "reused": "#52616A", "counter": "#A24A18",
    "open": "#963B46", "pending": "#9A5B00", "conditional": "#9A5B00",
    "blue_fill": "#E7F0F6", "green_fill": "#E8F0EB",
    "orange_fill": "#F8EAE2", "purple_fill": "#EFE9F3",
    "amber_fill": "#F6EEDF", "grey_fill": "#EEF2F5",
}
STATUS = {
    "PROVED HERE": ("●", C["proved"]),
    "REUSED KNOWN": ("■", C["reused"]),
    "COUNTEREXAMPLE": ("×", C["counter"]),
    "OPEN": ("○", C["open"]),
    "PENDING REVIEW": ("⋯", C["pending"]),
    "CONDITIONAL": ("◇", C["conditional"]),
}
STATUS_FILL = {
    "PROVED HERE": "#E8F0EB", "REUSED KNOWN": "#EEF2F5",
    "COUNTEREXAMPLE": "#F8EAE2", "OPEN": "#F6E8EA",
    "PENDING REVIEW": "#F6EEDF", "CONDITIONAL": "#F6EEDF",
}

def _srgb(hex_colour):
    return tuple(int(hex_colour[i:i+2], 16) / 255 for i in (1, 3, 5))

def _luminance(colour):
    def linear(x): return x / 12.92 if x <= .04045 else ((x + .055) / 1.055) ** 2.4
    r,g,b = map(linear, colour)
    return .2126*r + .7152*g + .0722*b

def _contrast(a, b):
    hi,lo = sorted((_luminance(_srgb(a)), _luminance(_srgb(b))), reverse=True)
    return (hi + .05) / (lo + .05)

STATUS_CONTRAST = {label: _contrast(colour, STATUS_FILL[label])
                   for label,(_,colour) in STATUS.items()}
assert min(STATUS_CONTRAST.values()) >= 4.5, STATUS_CONTRAST

plt.rcParams.update({
    "font.family": "DejaVu Sans", "font.size": 10,
    "mathtext.fontset": "dejavusans", "text.color": C["ink"],
    "axes.labelcolor": C["ink"], "axes.edgecolor": C["line"],
    "xtick.color": C["muted"], "ytick.color": C["muted"],
    "figure.facecolor": C["bg"], "axes.facecolor": C["paper"],
    "savefig.facecolor": C["bg"], "svg.fonttype": "none",
    "svg.hashsalt": "iqgt-renewal-visual-atlas-v1",
    "pdf.fonttype": 42, "ps.fonttype": 42,
})

SOURCE_PATHS = [
    "research/iqgt-ladder/README.md",
    "research/iqgt-ladder/paper/iqgt-renewed.md",
    "research/iqgt-ladder/paper/SOURCES.md",
    "research/iqgt-ladder/audit/FINAL_SYNTHESIS.md",
    "research/iqgt-ladder/audit/CLAIM_LEDGER.md",
    "research/iqgt-ladder/notes/FRAMING.md",
    "research/iqgt-ladder/layers/REPORT.md",
    "research/iqgt-ladder/moments/checks.py",
    "research/iqgt-visuals/design/tokens.json",
]
EXPECTED_SOURCE_HASHES = {
    "research/iqgt-ladder/README.md": "ac5512d61c1c04a8a3600ededa9641e44dfc5af7fffd2303768f7bedca3b7d89",
    "research/iqgt-ladder/paper/iqgt-renewed.md": "4773d49923b17cbd1ee2dc41865d40b530ebda2e293c4aaa074f62fb01112862",
    "research/iqgt-ladder/paper/SOURCES.md": "93110f9363d358858e3b04732f4a0db45adc34f64f9b938e1abcb0d95e76deef",
    "research/iqgt-ladder/audit/FINAL_SYNTHESIS.md": "601461e4ce3e6b9b250d3addfbde93238e9ffda027e513704d5f13c905e2bcb8",
    "research/iqgt-ladder/audit/CLAIM_LEDGER.md": "a9df52fc220cdf80fc2818c4a58b53195f5a2be93f482b221ad16db0174d9df5",
    "research/iqgt-ladder/notes/FRAMING.md": "81e4fbe30c1251dce02c423328bf8d8d07afd15a7bd62339388d4d3913fe238d",
    "research/iqgt-ladder/layers/REPORT.md": "35b424559a2a7497d40c527940fee022d0293dd98f6b9762648c7f541f842b88",
    "research/iqgt-visuals/design/tokens.json": "e0e4e8e24f53bba5f00760028d9ccda5039480632abc625615ee973001a99167",
}
PANELS: list[dict] = []
FIGURES: list[plt.Figure] = []


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def txt(ax, x, y, s, size=10, color=None, weight="normal", ha="left", va="center", **kw):
    return ax.text(x, y, s, fontsize=size, color=color or C["ink"], fontweight=weight,
                   ha=ha, va=va, linespacing=1.35, **kw)


def box(ax, x, y, w, h, face="paper", edge="line", radius=1.2, lw=1.0, ls="-"):
    p = FancyBboxPatch((x, y), w, h,
                       boxstyle=f"round,pad=0.02,rounding_size={radius}",
                       linewidth=lw, edgecolor=C.get(edge, edge), facecolor=C.get(face, face),
                       linestyle=ls, transform=ax.transData, zorder=0)
    ax.add_patch(p)
    return p


def arrow(ax, a, b, color="muted", lw=1.6, style="-|>", connectionstyle="arc3"):
    p = FancyArrowPatch(a, b, arrowstyle=style, mutation_scale=13,
                        linewidth=lw, color=C.get(color, color),
                        connectionstyle=connectionstyle, shrinkA=2, shrinkB=2)
    ax.add_patch(p)
    return p


def badge(ax, x, y, label, size=8.4):
    symbol, color = STATUS[label]
    label_full = f"{symbol} {label}"
    w = max(10.8, 0.61 * len(label_full) + 2.8)
    p = FancyBboxPatch((x, y-1.65), w, 3.3, boxstyle="round,pad=0.02,rounding_size=1.4",
                       linewidth=0, facecolor=STATUS_FILL[label], alpha=1.0)
    ax.add_patch(p)
    txt(ax, x+1.4, y, label_full, size=size, color=color, weight="bold")
    return w


def base_panel(number, title, subtitle, statuses, description, section):
    fig = plt.figure(figsize=(12, 7.6), dpi=100)
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(0, 120); ax.set_ylim(0, 76); ax.axis("off")
    box(ax, 0, 0, 120, 76, face="bg", edge="bg", radius=0)
    txt(ax, 5.5, 70.5, f"{number:02d}", size=20, color=C["faint"], weight="bold")
    txt(ax, 13, 70.7, title, size=20, weight="bold")
    txt(ax, 13, 66.6, subtitle, size=10.2, color=C["muted"])
    xx = 5.5
    for st in statuses:
        xx += badge(ax, xx, 62.0, st) + 1.2
    ax.plot([5.5, 114.5], [58.5, 58.5], color=C["line"], lw=1)
    txt(ax, 5.5, 2.4, f"Source: renewed manuscript {section}  ·  Evidence synthesis; not a new proof or physical/experimental claim.",
        size=7.2, color=C["muted"])
    meta = {
        "id": f"panel-{number:02d}", "number": number, "title": title,
        "subtitle": subtitle, "statuses": statuses, "description": description,
        "source_section": section,
        "files": {"svg": f"panel-{number:02d}-{PANEL_SLUGS[number]}.svg",
                  "png": f"panel-{number:02d}-{PANEL_SLUGS[number]}.png"},
    }
    PANELS.append(meta); FIGURES.append(fig)
    return fig, ax, meta


PANEL_SLUGS = {
    1: "carriers", 2: "residual", 3: "momentum", 4: "layers",
    5: "topology", 6: "higher-information", 7: "method", 8: "open-work",
}


def finish_panel(fig, ax, meta):
    path_stem = OUT / meta["files"]["svg"][:-4]
    save_figure(fig, path_stem, meta["title"], meta["description"], dpi=100)
    plt.close(fig)


def accessible_svg(path: Path, title: str, description: str):
    s = path.read_text(encoding="utf-8")
    # Matplotlib emits one outer svg element. No scripts, images, links or fonts
    # are fetched by the output; all visible lettering remains SVG text.
    match = re.search(r"<svg\b[^>]*>", s)
    if not match:
        raise RuntimeError(f"no SVG root in {path}")
    opening = match.group(0)
    tid, did = f"{path.stem}-title", f"{path.stem}-desc"
    replacement = opening[:-1] + f' role="img" aria-labelledby="{tid} {did}">'
    def esc(t):
        return t.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    insertion = f"\n <title id=\"{tid}\">{esc(title)}</title>\n <desc id=\"{did}\">{esc(description)}</desc>"
    s = s[:match.start()] + replacement + insertion + s[match.end():]
    # Matplotlib also emits an unlabelled root title from the Title metadata.
    # Keep the single id-bearing title referenced by aria-labelledby.
    s = re.sub(r"\n <title>[^\n]*</title>", "", s, count=1)
    if len(re.findall(r"<title(?:\s|>)", s)) != 1:
        raise RuntimeError(f"expected exactly one SVG root title in {path}")
    path.write_text(s, encoding="utf-8")


def save_figure(fig, stem: Path, title: str, description: str, dpi: int):
    svg, png = stem.with_suffix(".svg"), stem.with_suffix(".png")
    fig.savefig(svg, format="svg", metadata={"Title": title, "Description": description, "Date": None})
    accessible_svg(svg, title, description)
    fig.savefig(png, format="png", dpi=dpi, metadata={"Title": title, "Description": description})
    # Lossless palette quantization keeps previews small without resampling or
    # changing their exact pixel dimensions. Text remains readable at 100%.
    im = Image.open(png).convert("RGB")
    quantized = im.quantize(colors=192, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
    info = PngImagePlugin.PngInfo(); info.add_text("Title", title); info.add_text("Description", description)
    quantized.save(png, optimize=True, pnginfo=info)
    if png.stat().st_size >= 256 * 1024:
        raise RuntimeError(f"preview too large: {png} ({png.stat().st_size} bytes)")


def panel_01():
    desc = ("Four separate slots: base parameters x, Hamiltonian H(x), orthogonal projector Pi(x), and an independent physical evolution law. "
            "Coordinates and eigenframes are calculation choices, not extra carriers. For off-diagonal complexified tangents and real self-adjoint tangents, "
            "Q_Pi(A,B)=Trace(Pi A-dagger B), Q=g-i Omega/2, and J_Pi V=i[Pi,V]. The real-tangent and self-adjointness hypotheses are explicit.")
    fig, ax, meta = base_panel(1, "Separate carriers", "The geometry is specified before a frame, chart or evolution law is chosen.",
                               ["REUSED KNOWN"], desc, "§1–§1.1, Eqs. (1)–(5)")
    labels = [("base parameters", r"$x\in X$", "blue_fill"),
              ("Hamiltonian", "$H(x)$", "green_fill"),
              ("selected orthogonal projector", r"$\Pi(x)\in\mathrm{Gr}(k,\mathcal{H})$", "blue_fill")]
    xs = [7, 33, 59]
    for x, (head, math_s, fc) in zip(xs, labels):
        box(ax, x, 44, 22, 10, face=fc)
        txt(ax, x+2, 50.8, head, size=8.6, color=C["muted"], weight="bold")
        txt(ax, x+11, 47.0, math_s, size=15, ha="center")
    arrow(ax, (29.5, 49), (32.5, 49)); arrow(ax, (55.5, 49), (58.5, 49))
    box(ax, 90, 43, 23, 12, face="grey_fill", ls="--")
    txt(ax, 92, 51.8, "physical evolution", size=9, color=C["muted"], weight="bold")
    txt(ax, 101.5, 47.6, "declared separately", size=10.5, ha="center")
    txt(ax, 101.5, 44.9, r"not implied by $\Pi$", size=8.8, color=C["muted"], ha="center")
    txt(ax, 85.5, 48.8, "≠", size=18, color=C["counter"], ha="center")

    box(ax, 7, 23, 59, 16, face="paper")
    txt(ax, 10, 35.7, "Intrinsic off-diagonal tangent", size=10.5, weight="bold")
    txt(ax, 10, 31.9, r"$R=I-\Pi,\qquad \Pi A\Pi=RAR=0,\qquad S_A=RA\Pi$", size=12.2)
    txt(ax, 10, 27.8, r"$Q_\Pi(A,B)=\mathrm{Tr}(\Pi A^\dagger B)=\langle S_A,S_B\rangle_{\rm HS}$", size=13.3)
    txt(ax, 10, 24.6, "Frame / coordinate choice computes this carrier; it does not redefine it.", size=8.6, color=C["muted"])

    box(ax, 70, 15, 43, 24, face="blue_fill", edge="proved")
    txt(ax, 73, 35.4, "Exact real-tangent convention", size=10.5, color=C["proved"], weight="bold")
    txt(ax, 73, 31.6, r"$V=V^\dagger,\quad W=W^\dagger$", size=12)
    txt(ax, 73, 27.8, r"$Q_\Pi(V,W)=g_\Pi(V,W)-\frac{i}{2}\Omega_\Pi(V,W)$", size=13)
    txt(ax, 73, 23.8, r"$g_\Pi(V,W)=\frac{1}{2}\mathrm{Tr}(VW)$", size=11.6)
    txt(ax, 73, 19.8, r"$J_\Pi V=i[\Pi,V],\qquad \Omega(V,W)=2g(J_\Pi V,W)$", size=11.6)
    txt(ax, 73, 16.8, "Literal $iV$ is generally not a real tangent.", size=8.4, color=C["counter"])
    box(ax, 7, 9, 59, 9, face="grey_fill")
    txt(ax, 10, 14.8, "Separation rule", size=9.2, weight="bold")
    txt(ax, 10, 11.6, "A coordinate called time, an eigenframe and a dynamical process are three different extra choices.", size=8.8)
    finish_panel(fig, ax, meta)


def panel_02():
    desc = ("Residual panel. With X=J_Pi V, r=g(V,V), y=g(V,W), x=g(X,W)=Omega/2, Z0=rW-yV-xX and "
            "norm(Z0)^2=r(r norm(W)^2-y^2-x^2). For V nonzero, D-Omega^2/4=r norm(W-aV-bJ_Pi V)^2 with a=y/r and b=Omega/(2r). "
            "Saturation is the self-adjoint partner W=aV+bJ_Pi V; b fixes orientation. If V=0 and W nonzero, the bound is 0=0 but the partner formula is not necessary. "
            "Only the abstract real-inner-product residual is Lean checked here; the full matrix Frobenius J bridge is open.")
    fig, ax, meta = base_panel(2, "Residual: the deficit has a direction", "An exact identity, not merely a determinant inequality.",
                               ["PROVED HERE", "REUSED KNOWN", "OPEN"], desc, "§1.2, Eqs. (6)–(8); audit/FINAL_SYNTHESIS.md tier 1")
    box(ax, 7, 39, 65, 16, face="blue_fill", edge="proved")
    txt(ax, 10, 51.3, r"$X=J_\Pi V,\quad r=g(V,V),\quad y=g(V,W),\quad x=g(X,W)=\Omega/2$", size=11.7)
    txt(ax, 10, 46.8, "$Z_0=rW-yV-xX$", size=15, weight="bold")
    txt(ax, 39.5, 42.5, r"$\|Z_0\|_g^2=r\,(r\|W\|_g^2-y^2-x^2)$", size=14.3, ha="center")
    box(ax, 7, 22, 65, 13, face="paper")
    txt(ax, 39.5, 30.8, r"$D-\frac{\Omega^2}{4}=r\left\|W-aV-bJ_\Pi V\right\|_g^2\geq0$", size=15, ha="center")
    txt(ax, 39.5, 25.4, r"$V\ne0:\quad a=y/r,\quad b=\Omega/(2r),\quad D=r\|W\|_g^2-y^2$", size=11.5, ha="center", color=C["muted"])

    box(ax, 77, 29, 36, 26, face="paper")
    txt(ax, 80, 51.4, "Oriented saturation", size=10.5, weight="bold")
    o=(86,35); arrow(ax,o,(106,35),color="proved",lw=2); arrow(ax,o,(86,49),color="reused",lw=2)
    txt(ax, 107, 35, "$V$", size=12, color=C["proved"]); txt(ax, 84.5, 50, r"$J_\Pi V$", size=11, color=C["reused"], ha="right")
    arrow(ax,o,(97,44),color="counter",lw=2)
    txt(ax, 98, 45, r"$W=aV+bJ_\Pi V$", size=10.5, color=C["counter"])
    txt(ax, 80, 31.2, "$b>0$: positive orientation  ·  $b<0$: reversed", size=8.5)

    box(ax, 77, 12, 36, 13, face="orange_fill", edge="counter")
    txt(ax, 80, 21.2, "Boundary retained", size=9.5, color=C["counter"], weight="bold")
    txt(ax, 80, 17.9, r"$V=0,\;W\ne0$", size=12.5)
    txt(ax, 80, 14.4, "Bound: $0=0$. Partner form not necessary.", size=8.7)

    box(ax, 7, 9, 65, 9, face="purple_fill", edge="open")
    txt(ax, 10, 14.8, "ABSTRACT LEAN SUBSET ONLY", size=9.2, color=C["open"], weight="bold")
    txt(ax, 10, 11.5, r"Checked: abstract real-inner-product identity + equality cases.  OPEN: matrix/Frobenius/$J_\Pi$/trace bridge.", size=8.6)
    finish_panel(fig, ax, meta)


def staircase_exact():
    # Existing exact fixture in moments/checks.py: weights=(1,1), gaps=(1,2).
    vals = {}
    for k in range(-3, 4):
        n = 1 + Fraction(2) ** (k + 2)
        d = 1 + Fraction(2) ** (k + 1)
        vals[k] = n / d
    assert vals[-3] == Fraction(6, 5)
    assert vals[-2] == Fraction(4, 3)
    assert vals[-1] == Fraction(3, 2)
    assert vals[0] == Fraction(5, 3)
    assert vals[1] == Fraction(9, 5)
    assert vals[2] == Fraction(17, 9)
    assert vals[3] == Fraction(33, 17)
    return vals


def panel_03():
    desc = ("The real index k reweights one fixed spectrum. nu_k(m)=f_m Delta_m^k/S(k), rho_k=S(k+1)/S(k)=E_nu_k(Delta), and "
            "rho_(k+1)-rho_k=Var_nu_k(Delta)/rho_k. Plotted exact checked fixture: weights 1,1 and gaps 1,2, with rho points 6/5, 4/3, 3/2, 5/3, 9/5, 17/9, 33/17. "
            "This is a weighting staircase, not time or chemistry. Exact same-QGT/different-gap witness for c>0: H_c(q)=c(q sigma_x+sigma_z)/2 keeps Pi and Q fixed, has gap c sqrt(q^2+1), and with fixed amplitudes scales M(p) by c^p. Separate qutrit counterexample: both models have identical scalar metric and every scalar S(k), but Omega_A=-4 and Omega_B=0.")
    fig, ax, meta = base_panel(3, "Spectral ladder: reweight, do not animate", "One fixed gap spectrum; the real index $k$ changes only the weights.",
                               ["PROVED HERE", "REUSED KNOWN", "COUNTEREXAMPLE", "CONDITIONAL"], desc, "§2.1–§2.4, Eqs. (9)–(20); moments/checks.py")
    # Main staircase plot.
    axp = fig.add_axes([0.075, 0.31, 0.43, 0.275], facecolor=C["paper"])
    ks = np.linspace(-5, 5, 401)
    rho = (1 + np.exp2(ks + 2)) / (1 + np.exp2(ks + 1))
    axp.plot(ks, rho, color=C["proved"], lw=2.4, solid_capstyle="round")
    axp.axhline(1, color=C["reused"], lw=1.2, ls="--")
    axp.axhline(2, color=C["counter"], lw=1.2, ls=":")
    vals = staircase_exact()
    kpts = list(vals); rpts = [float(vals[k]) for k in kpts]
    axp.scatter(kpts, rpts, s=33, facecolor=C["paper"], edgecolor=C["proved"], linewidth=1.5, zorder=3)
    for k in [-3, 0, 3]:
        axp.annotate(f"{vals[k]}", (k, float(vals[k])), textcoords="offset points", xytext=(0, 8), ha="center", fontsize=8, color=C["ink"])
    axp.text(4.72, 1.045, r"$\Delta_{min}=1$", color=C["reused"], fontsize=8.2, ha="right")
    axp.text(4.72, 1.965, r"$\Delta_{max}=2$", color=C["counter"], fontsize=8.2, ha="right", va="top")
    axp.set(xlim=(-5, 5), ylim=(0.9, 2.08), xlabel="real weighting index $k$", ylabel=r"effective gap $\rho_k$")
    axp.set_xticks(range(-4, 5, 2)); axp.tick_params(labelsize=8)
    axp.grid(color=C["line"], alpha=.55, lw=.6)
    for s in axp.spines.values(): s.set_visible(False)
    txt(ax, 8.5, 53.6, "Exact checked fixture", size=9.4, weight="bold")
    txt(ax, 8.5, 50.7, r"$w=(1,1),\;\Delta=(1,2),\;f=2\Delta w$", size=10.5)
    txt(ax, 8.5, 47.5, r"$\rho_k=\frac{1+2^{k+2}}{1+2^{k+1}}$", size=12.5)

    box(ax, 63, 38, 50, 17, face="blue_fill", edge="proved")
    txt(ax, 66, 51.2, r"$\nu_k(m)=f_m\Delta_m^k/S(k)$", size=11.8)
    txt(ax, 66, 47.0, r"$\rho_k=S(k+1)/S(k)=\mathbb{E}_{\nu_k}[\Delta]$", size=12.2)
    txt(ax, 66, 42.0, r"$\rho_{k+1}-\rho_k=\mathrm{Var}_{\nu_k}(\Delta)/\rho_k\geq0$", size=12.5)
    txt(ax, 66, 39.25, r"CONDITIONAL rung: $g_{DD}=M(-2)=S(-3)/2=\beta_0$ (fixed response + matching convention).", size=7.5)
    box(ax, 63, 23, 50, 11, face="grey_fill")
    txt(ax, 66, 30.5, "BLINDNESS WARNING", size=8.8, color=C["counter"], weight="bold")
    txt(ax, 66, 26.6, "Same scalar $g$ and every scalar $S(k)$", size=9.3)
    txt(ax, 66, 23.9, r"yet $\Omega^A_{xy}=-4$  versus  $\Omega^B_{xy}=0$", size=11.5, color=C["counter"])
    box(ax, 7, 6.5, 106, 11, face="orange_fill", edge="counter")
    txt(ax, 10, 15.1, "Two information boundaries", size=9.3, color=C["counter"], weight="bold")
    txt(ax, 10, 11.8, "$k$ is weighting, not time; scalar rungs cannot recover signed curvature. No chemical or temporal interpretation follows.", size=8.7)
    txt(ax, 10, 8.2, r"Same-QGT/different-gap ($c>0$): $H_c(q)=c(q\sigma_x+\sigma_z)/2$ keeps $\Pi,Q$ fixed; gap $c\sqrt{q^2+1}$; fixed amplitudes give $M_c(p)=c^pM(p)$.", size=8.5)
    finish_panel(fig, ax, meta)


def panel_04():
    desc = ("Moving layers. Each actual layer derivative V_alpha splits into external induced E_alpha and internal flag I_alpha; similarly W splits into F and J. "
            "Internal derivatives sum to zero. Q_total(V,W)=sum own Q_P_alpha(V_alpha,W_alpha)-mathcal I(V,W), where mathcal I is real. "
            "Own-layer signed curvatures add, internal curvature cancels in total, and internal metric costs subtract. Exact negative controls: pure internal sphere rotation has B_Pi=0 and B_own=1; separately crossing paths have B_own=0 and B_Pi=4. No universal own-versus-total ordering.")
    fig, ax, meta = base_panel(4, "Motion and layers: two kinds of jet", "An actual layer path is external induced motion plus internal flag motion.",
                               ["PROVED HERE", "COUNTEREXAMPLE", "REUSED KNOWN"], desc, "§3.1–§3.2, Eqs. (21)–(25)")
    # Jet decomposition.
    box(ax, 7, 34, 47, 21, face="paper")
    txt(ax, 10, 51.4, r"At each layer $P_\alpha$", size=10.4, weight="bold")
    txt(ax, 10, 47.2, r"$V_\alpha=E_\alpha+I_\alpha$", size=14.5)
    txt(ax, 33, 47.2, r"$W_\alpha=F_\alpha+J_\alpha$", size=13.2)
    txt(ax, 10, 42.7, r"$E_\alpha=L_\alpha(V)$: external / induced", size=9.4, color=C["proved"])
    txt(ax, 10, 38.7, r"$I_\alpha=V_\alpha-E_\alpha$: internal / flag", size=9.4, color=C["counter"])
    txt(ax, 10, 35.5, r"$\sum_\alpha E_\alpha=\partial_x\Pi,\qquad\sum_\alpha I_\alpha=0$", size=10.5)
    # Schematic lanes.
    box(ax, 59, 39, 54, 16, face="blue_fill")
    txt(ax, 62, 51.3, "Total sees external rows", size=9.4, color=C["proved"], weight="bold")
    for yy, lab in [(47.3, "$P_1$"), (43.1, "$P_2$")]:
        box(ax, 63, yy-1.4, 10, 3.2, face="paper", radius=.5)
        txt(ax, 68, yy, lab, size=11, ha="center")
        arrow(ax, (75, yy), (88, yy), color="proved")
        txt(ax, 90, yy, "$E,F$", size=11, color=C["proved"])
    txt(ax, 103, 45.2, r"$V=\partial_x\Pi$", size=11, ha="center")
    box(ax, 59, 22, 54, 13, face="orange_fill")
    txt(ax, 62, 31.3, r"Internal motion can be invisible to $\Pi$", size=9.3, color=C["counter"], weight="bold")
    arrow(ax, (70, 24.7), (87, 29.0), color="counter", connectionstyle="arc3,rad=-.25")
    arrow(ax, (70, 29.0), (87, 24.7), color="counter", connectionstyle="arc3,rad=-.25")
    txt(ax, 94, 26.8, r"$\sum I_\alpha=0$", size=12, color=C["counter"])
    # Formula and negative controls.
    box(ax, 7, 22, 47, 8, face="blue_fill", edge="proved")
    txt(ax, 30.5, 26.0, r"$Q_{\rm total}=\sum_\alpha Q_{\rm own}^{(\alpha)}-\mathcal{I}$", size=14, ha="center")
    box(ax, 7, 9, 106, 9, face="grey_fill")
    txt(ax, 10, 14.5, r"$\mathcal{I}\in\mathbb{R}$  ⇒  internal curvatures cancel IN TOTAL; internal metric costs remain.", size=10, weight="bold")
    txt(ax, 10, 11.0, r"Controls: pure internal rotation $0=B_\Pi<B_{\rm own}=1$  ·  crossing layer paths $0=B_{\rm own}<B_\Pi=4$  ·  no universal own/total ordering.", size=8.5)
    txt(ax, 60, 18.7, "Signed own-layer curvatures add; this does not say own-layer metrics add.", size=8.6, color=C["muted"])
    finish_panel(fig, ax, meta)


def sphere_values():
    f1 = Fraction(8, 3)
    gphi = f1 * f1 / (1 + f1 * f1) ** 2
    assert gphi == Fraction(576, 5329)
    return {"f(1)": "8/3", "f'(1)": "0", "g_rr(1)": "0", "g_phiphi(1)": str(gphi),
            "gap": "2", "C_s": "-s", "degree": "1"}


def panel_05():
    desc = ("Topology separation using the actual smooth radial two-band sphere model gamma(z)=z(5-10|z|^2/3+|z|^4), f(r)=r^5-10r^3/3+5r. "
            "At r=1, f=8/3, f'=0, g_rr=0 and g_phiphi=576/5329. The spectral gap is 2 everywhere and C_s=-s. "
            "The left graphs plot g_rr and g_phiphi separately versus r and mark the interior Gram-null circle at r=1. "
            "This is S^2, not a torus lattice. Contrast: a translated monopole has genuine gap-closing continuation walls at mu=plus/minus1 and layer charge exchange; no QGT is assigned at those singular walls.")
    fig, ax, meta = base_panel(5, "Topology: a Gram-null circle is not a wall", "A smooth $S^2$ construction separates pullback rank from bundle continuation.",
                               ["PROVED HERE", "COUNTEREXAMPLE", "REUSED KNOWN"], desc, "§3.3, Eqs. (26)–(28); layers/REPORT.md §5–§6")
    txt(ax, 8, 54.8, r"$f(r)=r^5-\frac{10}{3}r^3+5r,\qquad f'(r)=5(r^2-1)^2$", size=11.8)
    rs = np.linspace(.25, 2.05, 500)
    f = rs**5 - (10/3)*rs**3 + 5*rs
    fp = 5*(rs**2-1)**2
    den = (1+f*f)**2
    grr = fp**2/den; gpp = f*f/den
    a1 = fig.add_axes([.075, .425, .405, .17], facecolor=C["paper"])
    a2 = fig.add_axes([.075, .185, .405, .17], facecolor=C["paper"], sharex=a1)
    for a, ys, color, lab, marker in [
        (a1, grr, C["proved"], "$g_{rr}=f'^2/(1+f^2)^2$", "o"),
        (a2, gpp, C["reused"], r"$g_{\phi\phi}=f^2/(1+f^2)^2$", "s")]:
        a.plot(rs, ys, color=color, lw=2.1)
        a.axvline(1, color=C["counter"], lw=1.2, ls="--")
        a.scatter([1], [0 if a is a1 else 576/5329], s=38, marker=marker, color=color, zorder=3)
        a.text(.97, .90, lab, transform=a.transAxes, ha="right", va="top", fontsize=9, color=color)
        a.grid(color=C["line"], alpha=.5, lw=.6); a.tick_params(labelsize=7.5)
        for s in a.spines.values(): s.set_visible(False)
    a1.text(.51, .62, "$r=1$: zero radial row", transform=a1.transAxes, fontsize=8.5, color=C["counter"])
    a2.text(.52, .78, r"$g_{\phi\phi}(1)=576/5329$", transform=a2.transAxes, fontsize=8.5, color=C["counter"])
    a2.set(xlim=(.25, 2.05), xlabel="radial coordinate $r$ (finite chart; poles excluded from these plots)")
    a1.set_ylabel("radial metric", fontsize=8); a2.set_ylabel("angular metric", fontsize=8)
    plt.setp(a1.get_xticklabels(), visible=False)

    box(ax, 60, 31, 53, 24, face="blue_fill", edge="proved")
    txt(ax, 63, 51.2, "Smooth sphere chamber", size=10.5, color=C["proved"], weight="bold")
    # Circle schematic with null ring marker.
    circ = Circle((70.5, 41.3), 6.0, fill=False, edgecolor=C["proved"], lw=1.7)
    ax.add_patch(circ)
    ax.add_patch(Circle((70.5, 41.3), 3.8, fill=False, edgecolor=C["counter"], lw=1.7, linestyle="--"))
    txt(ax, 70.5, 41.3, "$S^2$", size=12, ha="center")
    txt(ax, 70.5, 33.5, "interior circle $r=1$", size=8.2, ha="center", color=C["counter"])
    txt(ax, 80, 47.0, r"$\det g(1)=0$  but  angular direction survives", size=9.1)
    txt(ax, 80, 42.9, "eigenvalue gap $=2$ everywhere", size=10.2, weight="bold")
    txt(ax, 80, 38.7, r"$C_s=\frac{1}{2\pi}\int\Omega^s=s[\frac{1}{1+f^2}]_0^\infty=-s$", size=11.2)
    txt(ax, 80, 34.5, "degree 1  ·  no bundle discontinuity", size=9.1, color=C["muted"])

    box(ax, 60, 9, 53, 17, face="orange_fill", edge="counter")
    txt(ax, 63, 22.4, "Separate: genuine singular continuation wall", size=9.6, color=C["counter"], weight="bold")
    txt(ax, 63, 18.9, r"$H_\mu(q)=(q-\mu e_z)\cdot\sigma$ on fixed $|q|=1$", size=10.3)
    txt(ax, 63, 15.5, r"gap closes at $\mu=\pm1$: no QGT assigned on the wall", size=9)
    txt(ax, 63, 12.0, r"$(C_+,C_-):\;(0,0)\to(-1,+1)\to(0,0)$  ·  sum remains zero", size=9.8)
    txt(ax, 8, 7.2, "NOT A TORUS LATTICE. The explicit gapped nonzero-Chern lattice realization remains pending mathematical review.", size=8.5, color=C["pending"], weight="bold")
    finish_panel(fig, ax, meta)


def panel_06():
    desc = ("Higher-order information. Raw third projector arrays transform with a Hessian term under general base coordinates; a declared connection correction is required. "
            "Q_nabla uses D_beta_gamma minus Gamma D_delta. Levi-Civita correction can leave an imaginary extrinsic remainder E; local qutrit values are E_x;xy=E_x;yx=1/9 and E_y;yy=2/9. "
            "The scalar trace loses full matrix Q, F, G and frame connection A. Exact rank-two Stiefel patches R and S share scalar g=diag(2,1) and zero scalar Omega, but F_R is nonzero and F_S=0, and matrix Q_yy differs. "
            "A pair of globally distinct maps with identical g, Omega but different E remains open.")
    fig, ax, meta = base_panel(6, "Higher order: the trace is not the whole frame", "Connection repair and matrix information are separate additions.",
                               ["PROVED HERE", "REUSED KNOWN", "COUNTEREXAMPLE", "OPEN", "CONDITIONAL"], desc, "§4.1–§4.3, Eqs. (29)–(36); CLAIM_LEDGER.md item 4")
    box(ax, 7, 32, 52, 23, face="green_fill", edge="reused")
    txt(ax, 10, 51.3, "Raw rank three needs base transport", size=10.2, color=C["reused"], weight="bold")
    txt(ax, 10, 47.0, r"$Q^{(y)}_{a;bc}=J^\alpha_aJ^\beta_bJ^\gamma_cQ^{(x)}_{\alpha;\beta\gamma}+J^\alpha_aH^\delta_{bc}Q^{(x)}_{\alpha\delta}$", size=10.4)
    txt(ax, 10, 41.8, r"$Q^\nabla_{\alpha;\beta\gamma}=\mathrm{Tr}[P D_\alpha(D_{\beta\gamma}-\Gamma^\delta_{\beta\gamma}D_\delta)]$", size=11.1)
    txt(ax, 10, 37.8, r"CONDITIONAL on declared $\Gamma$: corrected covariance.", size=8.7)
    txt(ax, 10, 34.4, "Affine charts alternatively preserve the raw form.", size=8.2)
    box(ax, 64, 32, 49, 23, face="purple_fill", edge="open")
    txt(ax, 67, 51.3, "Levi–Civita correction can leave $E$", size=10.1, color=C["open"], weight="bold")
    txt(ax, 67, 46.8, r"$Q^{\rm LC}_{\alpha;\beta\gamma}=-\frac{i}{2}E_{\alpha;\beta\gamma}$", size=12.7)
    txt(ax, 67, 41.8, "Local qutrit at $(1,0)$:", size=9.1)
    txt(ax, 67, 38.0, r"$E_{x;xy}=E_{x;yx}=1/9,\quad E_{y;yy}=2/9$", size=11.2)
    txt(ax, 67, 34.3, "Local witness only — not a global map pair.", size=8.7, color=C["open"])

    box(ax, 7, 9, 106, 18, face="orange_fill", edge="counter")
    txt(ax, 10, 23.2, r"Scalar trace $\mathrm{tr}\,\mathcal{Q}=Q$", size=11, weight="bold")
    txt(ax, 33, 23.2, r"does not reconstruct $\mathcal{Q},\;F,\;G,\;A$", size=11, color=C["counter"], weight="bold")
    # Two patches as directly labelled columns.
    txt(ax, 16, 18.7, "Patch $R$", size=10.5, weight="bold", ha="center")
    txt(ax, 16, 14.9, r"$F^R\ne0$", size=12, ha="center", color=C["counter"])
    txt(ax, 16, 11.5, r"$\mathcal{Q}^R_{yy}=\mathrm{diag}(0,1)$", size=9.5, ha="center")
    txt(ax, 48, 18.7, "Patch $S$", size=10.5, weight="bold", ha="center")
    txt(ax, 48, 14.9, "$F^S=0$", size=12, ha="center", color=C["reused"])
    txt(ax, 48, 11.5, r"$\mathcal{Q}^S_{yy}=I/2$", size=9.5, ha="center")
    txt(ax, 80, 18.3, "Identical scalar data", size=9.7, weight="bold", ha="center")
    txt(ax, 80, 14.8, r"$g=\mathrm{diag}(2,1),\quad\Omega=0$", size=11, ha="center")
    txt(ax, 80, 11.2, "no unitary gauge makes the frame matrices equal", size=8.5, ha="center", color=C["muted"])
    txt(ax, 66, 28.5, r"○ OPEN: two globally distinct maps with identical $g,\Omega$ but different $E$.", size=8.7, color=C["open"], weight="bold")
    finish_panel(fig, ax, meta)


def panel_07():
    desc = ("Historical comparison is methodological, not identification. A five-step chain: define the intrinsic object before a chart; declare inverse metric frame and regularity hypotheses; calibrate signed normalization; distinguish local differential identities from global topological constancy; replace or validate a physical carrier only with model hypotheses and decisive tests. "
            "Source-reported timeline separates 1905 operational transformations, Minkowski 1909 explicit indefinite geometry, and 1916 covariant field equations. There is no QGT-to-gravity, Chern-to-Bianchi, or curvature-to-entropy implication. Existing finite local Palomar work is source-reported here, not rerun.")
    fig, ax, meta = base_panel(7, "Method, not identification", "Historical comparison supplies discipline for checking carriers — not a unified physical theory.",
                               ["REUSED KNOWN"], desc, "§5.1–§5.3; notes/FRAMING.md part V; paper/SOURCES.md §1")
    steps = [
        ("1", "DEFINE", "object before\ncoordinate chart"),
        ("2", "DECLARE", "inverse · metric · frame\nregularity hypotheses"),
        ("3", "CALIBRATE", "signed normalization\nwith explicit witnesses"),
        ("4", "SEPARATE", "local differential identity\nglobal / topological constancy"),
        ("5", "TEST", "model hypotheses\nand decisive countertests"),
    ]
    xs = [7, 28.4, 49.8, 71.2, 92.6]
    for i, (x, (n, head, body)) in enumerate(zip(xs, steps)):
        box(ax, x, 35, 19.5, 19, face="blue_fill" if i % 2 == 0 else "green_fill")
        txt(ax, x+2, 50.8, n, size=15, color=C["faint"], weight="bold")
        txt(ax, x+9.75, 46.5, head, size=8.8, weight="bold", ha="center")
        txt(ax, x+9.75, 40.0, body, size=8.2, ha="center", color=C["muted"])
        if i < 4: arrow(ax, (x+19.8, 44.5), (x+21.0, 44.5), color="faint", lw=1.1)
    box(ax, 7, 19, 106, 11, face="paper")
    txt(ax, 10, 26.2, "SOURCE-BOUNDED HISTORICAL MAP", size=8.8, color=C["muted"], weight="bold")
    txt(ax, 10, 22.2, "1905 operational transformations", size=9.5)
    arrow(ax, (38, 22.2), (43, 22.2), color="faint")
    txt(ax, 45, 22.2, "1909 Minkowski: explicit indefinite geometry", size=9.5)
    arrow(ax, (82, 22.2), (85, 22.2), color="faint")
    txt(ax, 87, 22.2, "1916 covariant equations", size=9.5)
    box(ax, 7, 7.5, 106, 8.5, face="orange_fill", edge="counter")
    txt(ax, 60, 12.8, "NO IMPLIED ARROWS:  QGT ⇏ spacetime metric   ·   Chern ⇏ Bianchi   ·   curvature ⇏ entropy", size=10.2, color=C["counter"], weight="bold", ha="center")
    txt(ax, 60, 9.4, "Finite/local Palomar status is source-reported, not freshly rerun for this atlas; no whole-GR or physical validation claim.", size=8.4, color=C["muted"], ha="center")
    finish_panel(fig, ax, meta)


def panel_08():
    desc = ("Open ledger and next tests. PENDING mathematical review: the independent lattice work in swarm smxt45yqa; it is not proved or accepted by this atlas. Required test: an explicit gapped nonzero-Chern torus or lattice with located det-g null point, independent gap and rank continuation, and degree or Chern certificate. "
            "Other open items: full matrix Frobenius J Lean bridge; infinite-layer and non-Abelian flag lift with Q F G A retained; two globally distinct maps with identical g and Omega but different E; mixed support across rank change; independent complete spectral data and model-specific physical tests. No visual element certifies these items.")
    fig, ax, meta = base_panel(8, "Boundary: what would change the ledger", "Open work stays open; each item has a concrete falsifiable next test.",
                               ["OPEN", "PENDING REVIEW"], desc, "§6.4 and §7; audit/CLAIM_LEDGER.md decisive next tests; README deliberate non-closures")
    # Pending lattice panel gets deliberate striped/hatched border, text not colour alone.
    box(ax, 7, 33, 106, 22, face="amber_fill", edge="pending", lw=1.6, ls="--")
    txt(ax, 10, 51.0, "⋯ PENDING MATHEMATICAL REVIEW — explicit lattice", size=11.2, color=C["pending"], weight="bold")
    txt(ax, 10, 46.7, "Independent 8-member swarm smxt45yqa is checking research/chern-lattice.", size=9.7)
    txt(ax, 10, 42.8, r"Needed together: explicit torus/lattice map  +  located $\det g=0$ point  +  fixed nonzero gap  +  independent rank/continuation  +  degree/Chern certificate.", size=8.8)
    txt(ax, 10, 38.6, "The smooth $S^2$ model in panel 05 is not a substitute. This atlas does not inspect, mutate or certify those candidate files.", size=8.9, color=C["pending"], weight="bold")
    txt(ax, 10, 35.0, "Status marker: ⋯ / dashed border / words PENDING REVIEW — never promoted to PROVED by colour or layout.", size=8.2, color=C["muted"])

    rows = [
        ("Matrix bridge", r"Instantiate the abstract residual in Frobenius space; retain equal-norm, orthogonality and $V=0,W\ne0$ cases."),
        ("Higher information", r"Construct two complete maps with identical $g,\Omega$ everywhere but different extrinsic remainder $E$."),
        ("Layer / frame lift", r"Prove infinite-tail convergence; then reproduce the defect from frame blocks and name retained $\mathcal{Q},F,G,A$."),
        ("Mixed rank boundary", "State support-compatible SLD rules; test each identity without assigning finite values to zero denominators."),
        ("Spectrum / physical models", "Supply complete positive-gap weighted data incl. continua; replay both scalar-blind models; specify model + kill criterion."),
    ]
    y = 28.3
    for i, (head, body) in enumerate(rows):
        txt(ax, 9, y, f"○ {head}", size=9.3, color=C["open"], weight="bold")
        txt(ax, 35, y, body, size=8.35)
        if i < len(rows)-1: ax.plot([8,112],[y-2.0,y-2.0],color=C["line"],lw=.6)
        y -= 4.15
    txt(ax, 7, 5.0, "Acceptance is a mathematical gate, not a visual one. No physical, chemical, temporal, entropy or gravity-replacement conclusion is encoded.", size=8.2, color=C["muted"])
    finish_panel(fig, ax, meta)


def overview_card(ax, x, y, w, h, n, title, status, equation, body):
    body = re.sub(r"\\n(?=[A-Z$])", "\n", body)
    box(ax, x, y, w, h, face="paper", edge="line", radius=1.0)
    txt(ax, x+1.6, y+h-3.0, f"{n:02d}", size=12, color=C["faint"], weight="bold")
    txt(ax, x+5.2, y+h-3.0, title, size=11.2, weight="bold")
    badge(ax, x+1.6, y+h-7.1, status, size=6.8)
    txt(ax, x+w/2, y+h-13.1, equation, size=11.4, ha="center")
    txt(ax, x+w/2, y+3.2, body, size=7.5, color=C["muted"], ha="center", va="bottom")


def make_overview():
    desc = ("One-page visual atlas overview with eight linked topics. Separate carriers and exact real tangent Q=g-i Omega/2; residual with abstract Lean scope and open matrix bridge; spectral weighting staircase with scalar curvature blindness; moving-layer defect; smooth sphere Gram-null circle with gap2 and C_s=-s, distinct from a singular continuation wall; higher-order connection and full frame information; historical method without identity; and open work with lattice pending mathematical review.")
    fig = plt.figure(figsize=(16, 10), dpi=120)
    ax = fig.add_axes([0,0,1,1]); ax.set_xlim(0,160); ax.set_ylim(0,100); ax.axis("off")
    box(ax,0,0,160,100,face="bg",edge="bg",radius=0)
    txt(ax, 6, 94.3, "IQGT renewal — a visual synthesis of evidence", size=23, weight="bold")
    txt(ax, 6, 89.7, "Eight exact mathematical scopes. Labels distinguish established material, local proofs, counterexamples and open work.", size=10.4, color=C["muted"])
    txt(ax, 154, 94.0, "ATLAS / 2026-12-18", size=9, color=C["faint"], weight="bold", ha="right")
    txt(ax, 154, 90.1, "No physical or completed-lattice claim", size=8.5, color=C["counter"], ha="right")
    # Direct non-colour legend.
    legend = [(6,"PROVED HERE"),(32,"REUSED KNOWN"),(61,"COUNTEREXAMPLE"),(94,"OPEN"),(111,"PENDING REVIEW")]
    for x,label in legend: badge(ax,x,84.4,label,size=6.7)
    txt(ax,154,84.4,"Symbols + words + colour; never colour alone.",size=7.4,color=C["muted"],ha="right")
    w,h=36,33.5; xs=[6,45,84,123]; ys=[45.5]*4+[8.5]*4
    cards = [
        (1,"Separate carriers","REUSED KNOWN",r"$Q_\Pi=g_\Pi-\frac{i}{2}\Omega_\Pi$",r"$x$ · $H(x)$ · $\Pi(x)$ · evolution are separate.\nReal self-adjoint tangents; frame ≠ carrier."),
        (2,"Exact residual","PROVED HERE",r"$D-\Omega^2/4=r\|W-aV-bJ_\Pi V\|^2$",r"Lean checks abstract real-inner-product scope only.\n$V=0,W\ne0$ retained; full matrix bridge OPEN."),
        (3,"Spectral ladder","COUNTEREXAMPLE",r"$\rho_{k+1}-\rho_k=\mathrm{Var}_{\nu_k}(\Delta)/\rho_k$",r"Fixed spectrum, changing weights — not time.\nSame scalar rungs can hide $\Omega=-4$ vs $0$."),
        (4,"Moving layers","PROVED HERE",r"$Q_{\rm total}=\sum Q_{\rm own}-\mathcal{I},\quad\mathcal{I}\in\mathbb{R}$","External induced + internal flag jets.\nInternal curvatures cancel IN TOTAL; metric costs subtract."),
        (5,"Topology / walls","COUNTEREXAMPLE",r"$g_{rr}(1)=0,\;g_{\phi\phi}(1)=576/5329$",r"Smooth $S^2$: gap $2$, $C_s=-s$. Not a lattice.\nSingular monopole wall is a separate example."),
        (6,"Higher information","OPEN",r"$Q^\nabla_{\alpha;\beta\gamma}=\mathrm{Tr}[PD_\alpha(D_{\beta\gamma}-\Gamma D)]$",r"Raw rank three needs a base connection.\nScalar trace loses $\mathcal{Q},F,G,A$; global pair OPEN."),
        (7,"Historical method","REUSED KNOWN","DEFINE → DECLARE → CALIBRATE → TEST","Method comparison, not identification.\nQGT ⇏ gravity · Chern ⇏ Bianchi · curvature ⇏ entropy."),
        (8,"Open boundary","PENDING REVIEW",r"$\det g=0$ lattice: PENDING REVIEW","Independent lattice checks are not certified here.\nNext: gap + rank + located null point + Chern/degree."),
    ]
    for (n,title,status,eq,body),x,y in zip(cards,xs+xs,ys):
        overview_card(ax,x,y,w,h,n,title,status,eq,body)
    txt(ax,6,3.5,"Read the per-panel SVGs for complete formulas and scope notes. Source: research/iqgt-ladder/paper/iqgt-renewed.md (accepted synthesis), hash pinned in manifest.",size=7.8,color=C["muted"])
    txt(ax,154,3.5,"Atlas = synthesis of evidence, never a novelty / fidelity / physical-validation certificate.",size=7.8,color=C["muted"],ha="right")
    save_figure(fig, OUT/"overview", "IQGT renewal — one-page visual atlas", desc, dpi=120)
    pdf_path=OUT/"overview.pdf"
    fig.savefig(pdf_path,format="pdf",metadata={"Title":"IQGT renewal — one-page visual atlas","Subject":desc,"Author":"IQGT visual synthesis team","CreationDate":None})
    FIGURES.append(fig)
    return fig


def exact_data():
    vals = staircase_exact()
    return {
        "purpose": "Exact values used in the visual atlas; symbolic receipts, not a new proof.",
        "momentum_fixture": {
            "origin": "research/iqgt-ladder/moments/checks.py check_defects_and_staircase, first example",
            "weights_w": [1, 1], "positive_gaps_Delta": [1, 2], "convention": "f_i=2 Delta_i w_i",
            "S(k)": "2 + 2^(k+2)", "rho_k": "(1 + 2^(k+2))/(1 + 2^(k+1))",
            "plotted_rho": {str(k): str(v) for k,v in vals.items()},
            "limits": {"k_to_minus_infinity": "1", "k_to_plus_infinity": "2"},
        },
        "same_QGT_different_gap": {"c": ">0", "H_c(q)": "c(q sigma_x + sigma_z)/2", "projector_and_entire_QGT_hierarchy": "fixed",
                                      "gap_c": "c sqrt(q^2+1)", "amplitudes": "fixed", "M_c(p)": "c^p M(p)"},
        "curvature_blindness": {"common_scalar_g": [[2,0],[0,2]], "common_scalar_S(k)": "4(c^2+s^2) at common unit gap",
                                  "Q_xy_A": "2i", "Omega_xy_A": "-4", "Q_xy_B": "0", "Omega_xy_B": "0"},
        "radial_sphere": {
            "domain": "S^2 = C union infinity; not a torus lattice",
            "f(r)": "r^5 - (10/3)r^3 + 5r", "f'(r)": "5(r^2-1)^2",
            "g_rr": "f'(r)^2/(1+f(r)^2)^2", "g_phiphi": "f(r)^2/(1+f(r)^2)^2",
            "Omega_s_rphi": "-2*s*f(r)*f'(r)/(1+f(r)^2)^2", **sphere_values(),
        },
        "moving_layers": {"pure_internal": {"B_Pi": 0, "B_own": 1}, "crossing_paths": {"B_own": 0, "B_Pi": 4}},
        "higher_order_local_qutrit": {"point_(x,y)": [1,0], "g": "2I/9", "Omega_xy": "-2/9",
                                        "E_x;xy": "1/9", "E_x;yx": "1/9", "E_y;yy": "2/9",
                                        "global_same_g_Omega_different_E_pair": "OPEN"},
        "stiefel_trace_blindness": {"common_scalar_g": "diag(2,1)", "common_scalar_Omega": 0,
                                      "patch_R": {"F": "nonzero traceless", "Q_yy": "diag(0,1)"},
                                      "patch_S": {"F": 0, "Q_yy": "I/2"}},
        "lattice": {"status": "PENDING mathematical review", "independent_swarm": "smxt45yqa",
                    "candidate_path_not_read_or_modified": "research/chern-lattice"},
    }


def source_hashes(enforce=True):
    result = {}
    for rel in SOURCE_PATHS:
        p = ROOT/rel
        digest = sha256(p)
        result[rel] = {"sha256": digest, "bytes": p.stat().st_size}
        if enforce and rel in EXPECTED_SOURCE_HASHES and digest != EXPECTED_SOURCE_HASHES[rel]:
            raise RuntimeError(f"source changed since atlas drafting: {rel}\nexpected {EXPECTED_SOURCE_HASHES[rel]}\nactual   {digest}")
    return result


def artifact_record(path: Path):
    rel = str(path.relative_to(OUT))
    rec = {"sha256": sha256(path), "bytes": path.stat().st_size}
    if path.suffix == ".png":
        with Image.open(path) as im:
            rec["dimensions_px"] = list(im.size)
            if im.size != ((1920,1200) if path.stem == "overview" else (1200,760)):
                raise RuntimeError(f"unexpected PNG dimensions: {path}: {im.size}")
    elif path.suffix == ".svg":
        s=path.read_text(encoding="utf-8")
        m=re.search(r'<svg[^>]*width="([\d.]+)pt"[^>]*height="([\d.]+)pt"[^>]*viewBox="([^"]+)"',s)
        if m: rec["svg_width_height_pt"]=[float(m.group(1)),float(m.group(2))]; rec["viewBox"]=m.group(3)
        rec["accessible_title_desc"] = ('role="img"' in s and "<desc" in s and len(re.findall(r"<title(?:\s|>)", s)) == 1)
        rec["external_references"] = bool(re.search(r'(?:href|src)=["\']https?://',s))
        if not rec["accessible_title_desc"] or rec["external_references"]:
            raise RuntimeError(f"SVG accessibility/reference check failed: {path}")
    elif path.suffix == ".pdf":
        info = subprocess.run(["pdfinfo", str(path)], check=True, text=True,
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE).stdout
        pages = int(re.search(r"^Pages:\s+(\d+)$", info, re.M).group(1))
        detail = subprocess.run(["pdfinfo", "-f", "1", "-l", str(pages), str(path)],
                                check=True, text=True, stdout=subprocess.PIPE,
                                stderr=subprocess.PIPE).stdout
        sizes = [[float(a), float(b)] for a,b in re.findall(
            r"^Page(?:\s+\d+)? size:\s+([\d.]+) x ([\d.]+) pts", detail, re.M)]
        rec["page_count"] = pages
        rec["page_sizes_pt"] = sizes
        rec["tagged_pdf"] = bool(re.search(r"^Tagged:\s+yes", info, re.M))
        if len(sizes) != pages:
            raise RuntimeError(f"could not record every PDF page size: {path}: {sizes}")
    return rec


def write_manifest():
    artifacts={}
    for p in sorted(OUT.rglob("*")):
        if not p.is_file() or p.name in {"manifest.json"} or "__pycache__" in p.parts:
            continue
        if p.suffix in {".svg",".png",".pdf",".json",".md",".py"}:
            artifacts[str(p.relative_to(OUT))]=artifact_record(p)
    manifest={
        "schema":"iqgt-visuals-manifest-v1",
        "generated_utc":dt.datetime.now(dt.timezone.utc).isoformat(),
        "drafting_source_snapshot_utc":"2026-12-18T15:00:32.756891+00:00",
        "scope":"Visual synthesis of the accepted manuscript only. No new proof campaign, no completed-lattice claim, no external publication.",
        "source_hashes":source_hashes(enforce=True),
        "generator":{"path":"research/iqgt-visuals/figures/generate_atlas.py","sha256":sha256(Path(__file__).resolve()),
                     "python":sys.version.split()[0],"platform":platform.platform(),
                     "matplotlib":matplotlib.__version__,"numpy":np.__version__,"pillow":Image.__version__},
        "artifacts":artifacts,
        "preview_limit_bytes":256*1024,
        "status_badge_contrast_ratios":{k:round(v,3) for k,v in STATUS_CONTRAST.items()},
        "checks":{"source_hashes_match_drafting_snapshot":True,"svg_accessible_titles":True,"status_badge_contrast_wcag_aa":True,
                  "no_external_svg_references":True,"png_previews_below_256_KiB":True,"pdf_page_geometry_recorded":True,
                  "lattice_status":"PENDING mathematical review; no candidate artifact included"},
        "limitations":[
            "Exact scripted arithmetic and source comparison are not independent Lean re-verification or a replacement for the manuscript proofs.",
            "PNG text alternatives live in metadata and the HTML/accessibility layer; PDF tagged-reading order is not certified.",
            "SVG uses local generic DejaVu Sans text; appearance may vary slightly if that font is unavailable, with no network fallback.",
            "The independent lattice team's candidate files and result are neither included nor certified.",
            "Source-reported historical/Palomar material was not rerun for this visual atlas.",
        ],
    }
    (OUT/"manifest.json").write_text(json.dumps(manifest,indent=2,sort_keys=True)+"\n",encoding="utf-8")


def verify():
    sources=source_hashes(enforce=True)
    manifest=json.loads((OUT/"manifest.json").read_text(encoding="utf-8"))
    errors=[]
    for rel,rec in manifest["artifacts"].items():
        p=OUT/rel
        if not p.exists(): errors.append(f"missing {rel}"); continue
        if sha256(p)!=rec["sha256"]: errors.append(f"hash mismatch {rel}")
        if p.suffix==".png" and p.stat().st_size>=256*1024: errors.append(f"oversize {rel}")
    if manifest["source_hashes"]!=sources: errors.append("source hash/size records differ")
    if errors: raise SystemExit("VERIFY FAILED\n"+"\n".join(errors))
    print(f"PASS: {len(manifest['artifacts'])} artifact hashes, {len(sources)} source hashes, dimensions and preview-size records verified.")
    print("Lattice remains PENDING mathematical review; no lattice result is certified by this check.")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify",action="store_true",help="verify existing manifest and source/artifact hashes without rebuilding")
    args=parser.parse_args()
    if args.verify: verify(); return
    source_hashes(enforce=True)
    # Dependency-light exact controls are deliberately regenerated, not copied
    # from the old JSON output. No old report is modified.
    data=exact_data()
    (OUT/"data").mkdir(exist_ok=True)
    (OUT/"data"/"exact-values.json").write_text(json.dumps(data,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    for fn in [panel_01,panel_02,panel_03,panel_04,panel_05,panel_06,panel_07,panel_08]: fn()
    overview=make_overview()
    content={"title":"IQGT renewal — visual atlas","generated_from":"research/iqgt-ladder/paper/iqgt-renewed.md",
             "scope_note":"Evidence synthesis only; lattice PENDING mathematical review; no physical/experimental or completed-lattice claim.",
             "panels":PANELS,"overview":{"svg":"overview.svg","png":"overview.png","pdf":"overview.pdf","description":"Eight exact mathematical scopes with direct labels and status symbols."}}
    (OUT/"atlas-content.json").write_text(json.dumps(content,indent=2,ensure_ascii=False,sort_keys=True)+"\n",encoding="utf-8")
    # Multi-page vector reading copy: overview followed by full-size panel pages.
    with PdfPages(OUT/"atlas.pdf",metadata={"Title":"IQGT renewal — visual atlas","Author":"IQGT visual synthesis team","Subject":"Evidence synthesis; lattice pending mathematical review","CreationDate":None}) as pdf:
        pdf.savefig(overview)
        for old in FIGURES[:-1]:
            # Panel figures were closed after raster/vector export; savefig still
            # works on the retained objects and does not rebuild any mathematics.
            pdf.savefig(old)
    write_manifest()
    print(f"Generated {len(PANELS)} panel SVG/PNG pairs, one-page overview SVG/PNG/PDF, atlas.pdf and manifest.json")
    for p in sorted(OUT.glob("*.png")): print(f"  {p.name}: {Image.open(p).size[0]}x{Image.open(p).size[1]}, {p.stat().st_size} bytes")
    verify()


if __name__ == "__main__":
    main()
