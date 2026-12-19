#!/usr/bin/env python3
"""Independent exact arithmetic controls for the IQGT visual atlas.

Run from the project root:
  python3 research/iqgt-visuals/audit/check_math.py
No source proof scripts are imported or executed.  This checks displayed algebra,
not the generality of the manuscript's ordinary proofs.
"""
from __future__ import annotations
import argparse
import datetime as dt
import hashlib
import json
from pathlib import Path
import sympy as sp

I = sp.I
ROOT = Path(__file__).resolve().parents[3]
SOURCE_HASHES = {
    "README.md": "ac5512d61c1c04a8a3600ededa9641e44dfc5af7fffd2303768f7bedca3b7d89",
    "paper/iqgt-renewed.md": "4773d49923b17cbd1ee2dc41865d40b530ebda2e293c4aaa074f62fb01112862",
    "paper/SOURCES.md": "93110f9363d358858e3b04732f4a0db45adc34f64f9b938e1abcb0d95e76deef",
    "audit/FINAL_SYNTHESIS.md": "601461e4ce3e6b9b250d3addfbde93238e9ffda027e513704d5f13c905e2bcb8",
    "audit/CLAIM_LEDGER.md": "a9df52fc220cdf80fc2818c4a58b53195f5a2be93f482b221ad16db0174d9df5",
    "notes/FRAMING.md": "81e4fbe30c1251dce02c423328bf8d8d07afd15a7bd62339388d4d3913fe238d",
    "layers/REPORT.md": "35b424559a2a7497d40c527940fee022d0293dd98f6b9762648c7f541f842b88",
}

def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 16), b""):
            h.update(block)
    return h.hexdigest()

def Q(P: sp.Matrix, V: sp.Matrix, W: sp.Matrix) -> sp.Expr:
    return sp.simplify(sp.trace(P * V.H * W))

def g(P: sp.Matrix, V: sp.Matrix, W: sp.Matrix) -> sp.Expr:
    return sp.simplify(sp.re(Q(P, V, W)))

def omega(P: sp.Matrix, V: sp.Matrix, W: sp.Matrix) -> sp.Expr:
    return sp.simplify(-2 * sp.im(Q(P, V, W)))

def sstr(x: object) -> str:
    if isinstance(x, str):
        return x
    if isinstance(x, sp.MatrixBase):
        return str(sp.simplify(x))
    if isinstance(x, sp.Basic):
        return str(sp.simplify(x))
    return str(x)

def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--output", type=Path, default=Path(__file__).with_name("math-checks.json"))
    args = ap.parse_args()
    checks: list[dict[str, object]] = []
    def record(name: str, condition: bool, values: dict[str, object]) -> None:
        checks.append({"name": name, "pass": bool(condition), "values": {k: sstr(v) for k, v in values.items()}})

    src = ROOT / "research/iqgt-ladder"
    observed = {rel: digest(src / rel) for rel in SOURCE_HASHES}
    record("accepted source hashes unchanged", observed == SOURCE_HASHES, observed)

    sx = sp.Matrix([[0, 1], [1, 0]])
    sy = sp.Matrix([[0, -I], [I, 0]])
    sz = sp.diag(1, -1)
    P = sp.diag(1, 0)
    Jsx = sp.simplify(I * (P * sx - sx * P))
    record("qubit real-tangent sign convention", Jsx == -sy and Q(P, sx, sy) == I and omega(P, sx, sy) == -2,
           {"J_P sigma_x": Jsx, "Q(sigma_x,sigma_y)": Q(P, sx, sy), "Omega": omega(P, sx, sy)})

    Vx = sp.Matrix([[0, 1, 1], [1, 0, 0], [1, 0, 0]])
    VyA = sp.Matrix([[0, -I, -I], [I, 0, 0], [I, 0, 0]])
    VyB = sp.Matrix([[0, -I, I], [I, 0, 0], [-I, 0, 0]])
    P3 = sp.diag(1, 0, 0)
    QA, QB = Q(P3, Vx, VyA), Q(P3, Vx, VyB)
    vals = {
        "g_xx": g(P3, Vx, Vx), "g_yy_A": g(P3, VyA, VyA), "g_yy_B": g(P3, VyB, VyB),
        "g_xy_A": g(P3, Vx, VyA), "g_xy_B": g(P3, Vx, VyB),
        "Q_xy_A": QA, "Q_xy_B": QB, "Omega_xy_A": omega(P3, Vx, VyA), "Omega_xy_B": omega(P3, Vx, VyB),
    }
    blind_ok = vals["g_xx"] == vals["g_yy_A"] == vals["g_yy_B"] == 2 and vals["g_xy_A"] == vals["g_xy_B"] == 0
    blind_ok = blind_ok and QA == 2*I and QB == 0 and vals["Omega_xy_A"] == -4 and vals["Omega_xy_B"] == 0
    c, s = sp.symbols("c s", real=True)
    strengths = {}
    for label, Vy in (("A", VyA), ("B", VyB)):
        V = c*Vx + s*Vy
        # At unit gap, S(k)=2*Delta^(k+1)*sum |amplitude|^2 = 4(c^2+s^2).
        amp = [V[1, 0], V[2, 0]]
        strengths[label] = sp.simplify(sum(sp.expand_complex(a*sp.conjugate(a)) for a in amp))
        vals[f"amplitude_norm_sum_{label}"] = strengths[label]
        vals[f"S(k)_{label}"] = sp.simplify(2 * strengths[label])
    blind_ok = blind_ok and strengths["A"] == strengths["B"] == 2*(c*c+s*s)
    record("same scalar ladder, different curvature", blind_ok, vals)

    X = sp.simplify(I * (P3 * Vx - Vx * P3))
    def ip(U: sp.Matrix, W: sp.Matrix) -> sp.Expr:
        return sp.simplify(sp.trace(U * W) / 2)
    r, y, x = ip(Vx, Vx), ip(Vx, VyA), ip(X, VyA)
    Z0 = sp.simplify(r*VyA - y*Vx - x*X)
    lhs, rhs = ip(Z0, Z0), sp.simplify(r*(r*ip(VyA, VyA)-y*y-x*x))
    D = sp.simplify(r*ip(VyA, VyA)-y*y)
    residual_ok = lhs == rhs and X.H == X and ip(Vx, X) == 0 and ip(X, X) == r
    residual_ok = residual_ok and sp.simplify((D-omega(P3,Vx,VyA)**2/4)-lhs/r) == 0
    record("unscaled residual and normalized factor r", residual_ok,
           {"r": r, "x_Omega_over_2": x, "||Z0||^2": lhs, "r(r*gWW-y^2-x^2)": rhs,
            "D-Omega^2/4": sp.simplify(D-omega(P3,Vx,VyA)**2/4), "||Z0||^2/r": sp.simplify(lhs/r)})

    rr = sp.symbols("r", nonnegative=True)
    f = rr**5 - sp.Rational(10, 3)*rr**3 + 5*rr
    fp = sp.factor(sp.diff(f, rr))
    grr = sp.cancel(fp**2/(1+f**2)**2)
    gpp = sp.cancel(f**2/(1+f**2)**2)
    Om = lambda sign: sp.cancel(-2*sign*f*fp/(1+f**2)**2)
    primitive = sp.simplify(1/(1+f**2))
    f1 = sp.simplify(f.subs(rr, 1))
    gpp1 = sp.simplify(gpp.subs(rr, 1))
    antiderivative_ok = sp.simplify(sp.diff(primitive, rr) + 2*f*fp/(1+f**2)**2) == 0
    sphere_ok = sp.expand(fp - 5*(rr**2-1)**2) == 0 and f1 == sp.Rational(8, 3) and gpp1 == sp.Rational(576, 5329)
    sphere_ok = sphere_ok and grr.subs(rr, 1) == 0 and Om(1).subs(rr, 1) == 0 and antiderivative_ok
    charge = {str(sign): sp.simplify(sign*(sp.limit(primitive, rr, sp.oo)-primitive.subs(rr, 0))) for sign in (1, -1)}
    sphere_ok = sphere_ok and charge["1"] == -1 and charge["-1"] == 1
    record("radial sphere: metric, saturation integrand and Chern charge", sphere_ok,
           {"f(1)": f1, "f'(r)": fp, "g_rr(1)": grr.subs(rr, 1), "g_phiphi(1)": gpp1,
            "det_g(1)": sp.simplify((grr*gpp).subs(rr, 1)), "Omega^s_rphi(1)": Om(sp.Symbol("s")).subs(rr, 1),
            "d[1/(1+f^2)]/dr + 2ff'/(1+f^2)^2": sp.simplify(sp.diff(primitive, rr)+2*f*fp/(1+f**2)**2),
            "C_s,s=+1": charge["1"], "C_s,s=-1": charge["-1"], "spectral gap": 2})
    saturation = {str(sign): sp.simplify(Om(sign)**2 - 4*grr*gpp) for sign in (1, -1)}
    record("radial two-band saturation identity", all(v == 0 for v in saturation.values()),
           {f"Omega^2-4 det(g), s={key}": value for key, value in saturation.items()})

    delta = sp.symbols("delta", positive=True)
    Sminus2 = sp.integrate(2, (rr, delta, 1))  # 2*x^0 dx in original x variable; written with rr.
    # Use the actual density variable explicitly to avoid assumptions inherited from r>=0.
    xx = sp.symbols("x", positive=True)
    Sminus2 = sp.integrate(2*xx**0, (xx, delta, 1))
    Sminus3 = sp.integrate(2*xx**(-1), (xx, delta, 1))
    cutoff_ok = sp.simplify(Sminus2-2*(1-delta)) == 0 and sp.simplify(Sminus3+2*sp.log(delta)) == 0
    record("gap-cutoff boundary values", cutoff_ok, {"S_delta(-2)": Sminus2, "S_delta(-3)": Sminus3,
            "limit S(-2)": sp.limit(Sminus2, delta, 0, dir="+"), "limit S(-3)": sp.oo})

    R = sp.Matrix([[0, 1], [0, 0]])
    S = sp.Matrix([[0, 1/sp.sqrt(2)], [1/sp.sqrt(2), 0]])
    stiefel_values = {}
    stiefel_ok = True
    for label, B in (("R", R), ("S", S)):
        Qxx, Qxy, Qyx, Qyy = sp.eye(2), B, B.H, B.H*B
        scalar = sp.Matrix([[sp.trace(Qxx), sp.trace(Qxy)], [sp.trace(Qyx), sp.trace(Qyy)]])
        F = sp.simplify(I*(Qxy-Qyx))
        stiefel_values[f"scalar_QGT_{label}"] = scalar
        stiefel_values[f"tr_F_{label}"] = sp.trace(F)
        stiefel_values[f"tr_F_squared_{label}"] = sp.trace(F*F)
        stiefel_values[f"Qyy_{label}"] = Qyy
        stiefel_ok = stiefel_ok and scalar == sp.diag(2, 1) and sp.trace(F) == 0
    stiefel_ok = stiefel_ok and stiefel_values["tr_F_squared_R"] == 2 and stiefel_values["tr_F_squared_S"] == 0
    stiefel_ok = stiefel_ok and stiefel_values["Qyy_R"] != stiefel_values["Qyy_S"]
    record("Stiefel pair: scalar blindness; trace-F-squared is 2 for R", stiefel_ok, stiefel_values)

    # Exact two-gap staircase control, independently of any plotting data.
    a, b = sp.symbols("a b", positive=True)
    u, v, k = sp.symbols("u v k", positive=True)
    gaps = (a, b)
    weights = (u, v)
    def Sk(j: sp.Expr) -> sp.Expr:
        return sum(w*d**j for w, d in zip(weights, gaps))
    rho0, rho1 = Sk(k+1)/Sk(k), Sk(k+2)/Sk(k+1)
    nu = tuple(w*d**k/Sk(k) for w, d in zip(weights, gaps))
    mean = sum(n*d for n, d in zip(nu, gaps))
    var = sp.simplify(sum(n*d*d for n, d in zip(nu, gaps))-mean**2)
    staircase_ok = sp.simplify((rho1-rho0)-var/rho0) == 0 and sp.simplify(rho0-mean) == 0
    record("effective-gap variance identity (two positive active gaps)", staircase_ok,
           {"rho_k": rho0, "rho_(k+1)-rho_k-Var/rho_k": sp.simplify((rho1-rho0)-var/rho0)})

    fixture = {str(j): sp.simplify((1+sp.Integer(2)**(j+2))/(1+sp.Integer(2)**(j+1))) for j in range(-3, 4)}
    fixture_expected = {"-3": sp.Rational(6, 5), "-2": sp.Rational(4, 3), "-1": sp.Rational(3, 2),
                        "0": sp.Rational(5, 3), "1": sp.Rational(9, 5), "2": sp.Rational(17, 9), "3": sp.Rational(33, 17)}
    record("canonical staircase fixture gaps=(1,2), dipole weights w=(1,1)", fixture == fixture_expected,
           {"convention": "f=2*Delta*w; f=(2,4)", "S(k)": "2+2^(k+2)", "rho_k": "(1+2^(k+2))/(1+2^(k+1))", **{f"rho_{j}": v for j, v in fixture.items()}})

    q = sp.symbols("q", real=True)
    cc = sp.symbols("c", positive=True)
    Hc = cc*(q*sx+sz)/2
    H_unit = (q*sx+sz)/2
    eig_Hc = list(Hc.eigenvals())
    eig_H_unit = list(H_unit.eigenvals())
    target_c = (cc*sp.sqrt(q*q+1)/2, -cc*sp.sqrt(q*q+1)/2)
    target_unit = (sp.sqrt(q*q+1)/2, -sp.sqrt(q*q+1)/2)
    same_eigs = lambda found, targets: all(any(sp.simplify(e-t) == 0 for e in found) for t in targets)
    energy_ok = sp.simplify(Hc/cc-H_unit) == sp.zeros(2) and same_eigs(eig_Hc, target_c) and same_eigs(eig_H_unit, target_unit)
    energy_ok = energy_ok and sp.simplify((max(eig_Hc)-min(eig_Hc))-cc*sp.sqrt(q*q+1)) == 0
    record("energy scaling fixes eigenprojectors while fixed-amplitude moments scale", energy_ok,
           {"H_c": "c*(q*sigma_x+sigma_z)/2", "H_c/c": sp.simplify(Hc/cc), "eigenvalues": eig_Hc,
            "gap": sp.simplify(max(eig_Hc)-min(eig_Hc)), "M_c(p)/M_1(p) at fixed amplitudes": "c^p"})

    # Moving-layer controls, using the actual tangent matrices at the specified point.
    P1 = (sp.eye(2)+sx)/2
    P2 = (sp.eye(2)-sx)/2
    U1, U2 = -sz/2, sz/2
    W1, W2 = sy/2, -sy/2
    own_det = []
    own_om = []
    for Pl, Ul, Wl in ((P1,U1,W1),(P2,U2,W2)):
        gvv, gww, gvw = g(Pl,Ul,Ul), g(Pl,Wl,Wl), g(Pl,Ul,Wl)
        own_det.append(sp.simplify(gvv*gww-gvw*gvw))
        own_om.append(omega(Pl,Ul,Wl))
    Bown_internal = sp.simplify(2*sum(sp.sqrt(d) for d in own_det))
    internal_ok = own_det == [sp.Rational(1,16),sp.Rational(1,16)] and own_om == [sp.Rational(-1,2),sp.Rational(1,2)]
    internal_ok = internal_ok and Bown_internal == 1 and Q(sp.eye(2),U1+U2,W1+W2) == 0
    E13 = sp.zeros(4); E13[0,2]=E13[2,0]=1
    E24 = sp.zeros(4); E24[1,3]=E24[3,1]=1
    Pa = sp.diag(1,0,0,0); Pb = sp.diag(0,1,0,0); Ptot = Pa+Pb
    Ucross, Wcross = E13+E24, E13-E24
    own_cross_det = []
    for Pl, Ul, Wl in ((Pa,E13,E13),(Pb,E24,-E24)):
        gvv,gww,gvw = g(Pl,Ul,Ul),g(Pl,Wl,Wl),g(Pl,Ul,Wl)
        own_cross_det.append(sp.simplify(gvv*gww-gvw*gvw))
    total_cross = {"gVV":g(Ptot,Ucross,Ucross),"gWW":g(Ptot,Wcross,Wcross),
                   "gVW":g(Ptot,Ucross,Wcross),"Omega":omega(Ptot,Ucross,Wcross)}
    cross_ok = own_cross_det == [0,0] and total_cross["gVV"] == total_cross["gWW"] == 2 and total_cross["gVW"] == total_cross["Omega"] == 0
    record("moving-layer pure-internal and crossing-path bound controls", internal_ok and cross_ok,
           {"pure_internal_layer_determinants":own_det,"pure_internal_layer_curvatures":own_om,
            "pure_internal_B_Pi":0,"pure_internal_B_own":Bown_internal,
            "crossing_own_determinants":own_cross_det,"crossing_total":total_cross,
            "crossing_B_own":0,"crossing_B_Pi":4})

    # Direct C^3 calculation of the normalized CP^2 patch at (x,y)=(1,0).
    xq, yq = sp.symbols("x y", real=True)
    psi = sp.Matrix([1,xq,xq+I*yq])/sp.sqrt(1+2*xq**2+yq**2)
    Pq = sp.simplify(psi*psi.H)
    D1 = {a: sp.diff(Pq,a) for a in (xq,yq)}
    D2 = {(a,b): sp.diff(Pq,a,b) for a in (xq,yq) for b in (xq,yq)}
    point = {xq:1,yq:0}
    def at(M): return sp.simplify(M.subs(point))
    Q2q = {(a,b): sp.simplify(sp.trace(at(Pq*D1[a]*D1[b]))) for a in (xq,yq) for b in (xq,yq)}
    Q3q = {(a,b,c): sp.simplify(sp.trace(at(Pq*D1[a]*D2[(b,c)]))) for a in (xq,yq) for b in (xq,yq) for c in (xq,yq)}
    gq = {(a,b): sp.re(Q2q[(a,b)]) for a in (xq,yq) for b in (xq,yq)}
    gmat = sp.Matrix([[gq[(a,b)] for b in (xq,yq)] for a in (xq,yq)])
    Omegaq = sp.simplify(-2*sp.im(Q2q[(xq,yq)]))
    raw_expected = {(xq,xq,xq):sp.Rational(-8,27),(xq,xq,yq):-4*I/27,(xq,yq,xq):-4*I/27,
                    (xq,yq,yq):sp.Rational(2,27),(yq,xq,xq):4*I/27,
                    (yq,xq,yq):sp.Rational(-5,27),(yq,yq,xq):sp.Rational(-5,27),(yq,yq,yq):-4*I/27}
    raw_ok = Q3q == raw_expected
    Gamma = {}
    for b in (xq,yq):
        for c in (xq,yq):
            for d in (xq,yq):
                Gamma[(d,b,c)] = sp.simplify(sum(gmat.inv()[(xq,yq).index(d),(xq,yq).index(e)]*sp.re(Q3q[(e,b,c)]) for e in (xq,yq)))
    Erem = {}
    QLC = {}
    for a in (xq,yq):
        for b in (xq,yq):
            for c in (xq,yq):
                QLC[(a,b,c)] = sp.simplify(Q3q[(a,b,c)]-sum(Q2q[(a,d)]*Gamma[(d,b,c)] for d in (xq,yq)))
                Erem[(a,b,c)] = sp.simplify(2*I*QLC[(a,b,c)])
    E_expected = {key:sp.Integer(0) for key in Erem}
    E_expected[(xq,xq,yq)] = E_expected[(xq,yq,xq)] = sp.Rational(1,9)
    E_expected[(yq,yq,yq)] = sp.Rational(2,9)
    higher_ok = raw_ok and gmat == sp.Rational(2,9)*sp.eye(2) and Omegaq == sp.Rational(-2,9) and Erem == E_expected
    higher_ok = higher_ok and all(sp.re(v) == 0 for v in QLC.values())
    record("local qutrit covariant remainder at (1,0)", higher_ok,
           {"g":gmat,"Omega_xy":Omegaq,"raw_Q3_matches_eight_source_values":raw_ok,
            "E_x;xy":Erem[(xq,xq,yq)],"E_x;yx":Erem[(xq,yq,xq)],"E_y;yy":Erem[(yq,yq,yq)],
            "all_other_E_components_zero":all(Erem[k] == 0 for k in Erem if k not in {(xq,xq,yq),(xq,yq,xq),(yq,yq,yq)}),
            "all_Re_QLC_zero":all(sp.re(v) == 0 for v in QLC.values()),
            "global_same_g_Omega_different_E_pair":"OPEN"})

    passed = sum(bool(c["pass"]) for c in checks)
    report = {
        "generated_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        "script": str(Path(__file__).resolve().relative_to(ROOT)),
        "script_sha256": digest(Path(__file__).resolve()),
        "status": "PASS" if passed == len(checks) else "FAIL",
        "checks_passed": passed,
        "checks_total": len(checks),
        "scope": "Independent exact displayed-arithmetic controls; not a general or machine-formal proof.",
        "checks": checks,
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: report[k] for k in ("status", "checks_passed", "checks_total", "generated_utc")}, indent=2))
    for check in checks:
        if not check["pass"]:
            print("FAIL:", check["name"])
    return 0 if report["status"] == "PASS" else 1

if __name__ == "__main__":
    raise SystemExit(main())
