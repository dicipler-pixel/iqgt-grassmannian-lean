#!/usr/bin/env python3
"""Reproduce the bounded D7 source extraction and an exact sign control.

This checks the bytes and exact HTML MathML alttext of the downloaded primary
sources.  It does not turn those hashes into a proof of the surrounding
mathematics; LEDGER.md records the source reading and mathematical scope.
"""

import argparse
import hashlib
import json
import re
from pathlib import Path

import bs4
import sympy as sp
from bs4 import BeautifulSoup


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def compact(text):
    return re.sub(r"\s+", " ", text).strip()


def html_equations(path, ids):
    soup = BeautifulSoup(path.read_text(encoding="utf-8"), "html.parser")
    result = {}
    for equation_id in ids:
        node = soup.find(id=equation_id)
        assert node is not None, f"missing {equation_id} in {path.name}"
        alttext = [m.get("alttext") for m in node.select("math")]
        assert alttext, f"no MathML alttext for {equation_id}"
        result[equation_id] = alttext
    return result


def normalization_control():
    x, y = sp.symbols("x y", real=True)
    u = sp.Matrix([1, x + sp.I * y])
    p = sp.simplify(u * u.H / (u.H * u)[0])
    at_origin = {x: 0, y: 0}
    p0 = sp.simplify(p.subs(at_origin))
    px = sp.simplify(sp.diff(p, x).subs(at_origin))
    py = sp.simplify(sp.diff(p, y).subs(at_origin))
    ux = sp.diff(u, x).subs(at_origin)
    uy = sp.diff(u, y).subs(at_origin)

    qxx = sp.simplify(sp.trace(p0 * px * px))
    qxy = sp.simplify(sp.trace(p0 * px * py))
    qyy = sp.simplify(sp.trace(p0 * py * py))
    omega = sp.simplify(sp.I * (qxy - sp.conjugate(qxy)))
    # Roy arXiv:1208.2055v1 Eq. (1), specialized to this normalized path at 0.
    a = sp.simplify((ux.H * uy)[0])
    roy_b = sp.simplify(-sp.I * (a - sp.conjugate(a)))
    det_g = sp.simplify(sp.re(qxx) * sp.re(qyy) - sp.re(qxy) ** 2)

    assert p0 == sp.diag(1, 0)
    assert px == sp.Matrix([[0, 1], [1, 0]])
    assert py == sp.Matrix([[0, -sp.I], [sp.I, 0]])
    assert qxy == sp.I
    assert omega == -2
    assert roy_b == 2
    assert det_g == 1
    assert roy_b**2 / 4 == det_g
    assert roy_b + omega == 0

    return {
        "model": "u(x,y)=(1,x+i*y)/sqrt(1+x^2+y^2), evaluated at x=y=0",
        "P": sp.sstr(p0),
        "P_x": sp.sstr(px),
        "P_y": sp.sstr(py),
        "Q_xy = Tr(P P_x P_y)": sp.sstr(qxy),
        "IQGT Omega_xy = i(Q_xy-conjugate(Q_xy))": sp.sstr(omega),
        "Roy B = -i(<u_x|u_y>-conjugate(<u_x|u_y>))": sp.sstr(roy_b),
        "det_g": sp.sstr(det_g),
        "Roy_B^2/4": sp.sstr(roy_b**2 / 4),
        "Roy_B + IQGT_Omega": sp.sstr(roy_b + omega),
        "meaning": "The absolute-value determinant bound is saturated while the two curvature signs are opposite.",
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--source-dir", type=Path, required=True)
    args = parser.parse_args()
    manifest_path = Path(__file__).with_name("source_manifest.json")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    by_key = {s["key"]: s for s in manifest["sources"]}

    hashes = {}
    for source in manifest["sources"]:
        path = args.source_dir / source["file"]
        assert path.is_file(), f"missing source {path}"
        actual = sha256(path)
        hashes[source["key"]] = {"expected": source["sha256"], "actual": actual}
        assert actual == source["sha256"], f"hash mismatch: {source['key']}"

    equations = {
        "avdoshkin_popov": html_equations(
            args.source_dir / by_key["avdoshkin_popov"]["file"],
            ["S5.E30", "S5.E32", "S5.E33", "S5.E34", "S5.E35", "S5.E36"],
        ),
        "mitscherling_avdoshkin_moore": html_equations(
            args.source_dir / by_key["mitscherling_avdoshkin_moore"]["file"],
            ["S2.E8", "S2.E15", "S2.E16", "S2.E17", "S2.E19", "S2.E27",
             "S2.E29", "S2.E30", "S2.E31", "S2.E42", "S2.E43", "S2.E44",
             "S2.E45", "S2.E46"],
        ),
    }

    pdf_markers = {
        "mera_mitscherling": [
            "arXiv:2205.07900v2",
            "gn = g1 + g2 + Tr (dP1 dP2 )",
            "Tr (dP1 dP2 ) = −2",
            "In contrast, the Abelian Berry curvature Fn",
            "Provided P1 + P2 is a constant projector",
        ],
        "mera_ozawa": [
            "arXiv:2103.11583v3",
            "Proposition 3 (Cauchy-Schwarz-type inequality",
            "Theorem 3. For two-dimensional two-band models,",
            "Proposition 1. For two-dimensional two-band",
        ],
        "roy": [
            "arXiv:1208.2055v1",
            "coordinate transformation with det(t) = 1",
            "det(g α (k)) ≥",
        ],
    }
    marker_results = {}
    for key, markers in pdf_markers.items():
        text = compact((args.source_dir / by_key[key]["text_file"]).read_text(errors="strict"))
        marker_results[key] = {}
        for marker in markers:
            found = compact(marker) in text
            marker_results[key][marker] = found
            assert found, f"missing text marker in {key}: {marker}"

    result = {
        "status": "PASS",
        "source_dir": str(args.source_dir),
        "dependencies": {"python": "3", "beautifulsoup4": bs4.__version__, "sympy": sp.__version__},
        "hashes": hashes,
        "html_equation_alttext": equations,
        "pdf_text_markers": marker_results,
        "normalization_control": normalization_control(),
        "limits": [
            "Equation extraction and hashes do not replace the source-scope reading in LEDGER.md.",
            "The sign control is exact algebra at one point, not a numerical proof of a general theorem.",
            "No novelty or exhaustive-priority conclusion is generated by this script.",
        ],
    }
    print(json.dumps(result, indent=2, ensure_ascii=False, sort_keys=True))


if __name__ == "__main__":
    main()
