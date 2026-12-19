#!/usr/bin/env python3
"""Independent adversarial checks for the elementary Chern-lattice model.

Exact SymPy calculations test fibre orientations, signs, normalization, charts,
and negative controls.  A separate Gauss--Legendre calculation is explicitly
NUMERICAL DIAGNOSTIC ONLY: neither it nor any grid is used to establish degree,
periodicity, a global bound, or an elliptic theorem.

Run (from this member directory):
  PYTHONDONTWRITEBYTECODE=1 python3 exact_global_adversary.py
"""
from __future__ import annotations

import json
import platform
from typing import Any

import numpy as np
import sympy as sp

x, y, m = sp.symbols("x y m", real=True)
sx, sy = sp.sin(x), sp.sin(y)
cx, cy = sp.cos(x), sp.cos(y)
I2 = sp.eye(2)
pauli_x = sp.Matrix([[0, 1], [1, 0]])
pauli_y = sp.Matrix([[0, -sp.I], [sp.I, 0]])
pauli_z = sp.Matrix([[1, 0], [0, -1]])
checks: list[str] = []


def simplify(z: Any) -> Any:
    return sp.trigsimp(sp.simplify(sp.expand(z)))


def check(condition: bool, label: str) -> None:
    if not condition:
        raise AssertionError(label)
    checks.append(label)


def zero(z: Any, label: str) -> None:
    check(simplify(z) == 0, label)


def matrix_zero(a: sp.Matrix, label: str) -> None:
    check(all(simplify(z) == 0 for z in a), label)


def d_vector(mass: Any) -> sp.Matrix:
    return sp.Matrix([sx, sy, mass + cx + cy])


def r2_expression(mass: Any) -> sp.Expr:
    return sp.expand(mass**2 + 2 + 2 * mass * (cx + cy) + 2 * cx * cy)


def pauli_dot(v: sp.Matrix) -> sp.Matrix:
    return v[0] * pauli_x + v[1] * pauli_y + v[2] * pauli_z


# Independently derive the exact norm and oriented-area numerator for arbitrary
# mass.  The requested model is mass=-1; other masses are negative controls.
d_gen = d_vector(m)
dx_gen, dy_gen = sp.diff(d_gen, x), sp.diff(d_gen, y)
zero(d_gen.dot(d_gen) - r2_expression(m), "general mass norm-squared formula")
zero(d_gen.dot(dx_gen.cross(dy_gen)) - (m * cx * cy + cx + cy),
     "general mass oriented-area numerator")

R = r2_expression(-1)
d = d_vector(-1)
r = sp.sqrt(R)
n = d / r
nx, ny = sp.diff(n, x), sp.diff(n, y)
H = pauli_dot(d)
K = pauli_dot(n)
zero(R - (1 + 2 * (1 - cx) * (1 - cy)), "requested model R=1+2(1-cosx)(1-cosy)")
zero(d.dot(dx_gen.subs(m, -1).cross(dy_gen.subs(m, -1))) - (cx + cy - cx * cy),
     "requested model Delta=cosx+cosy-cosx cosy")
zero(n.dot(n) - 1, "normalized vector has unit length")
matrix_zero(H * H - R * I2, "physical Hamiltonian H^2=R I")
matrix_zero(K * K - I2, "normalized companion K^2=I")

# Full functions, not just sampled points, are periodic in each variable.
for label, expression in (("n", n), ("H", H), ("K", K)):
    matrix_zero(expression.subs(x, x + 2 * sp.pi) - expression,
                f"{label}(x+2pi,y)={label}(x,y) identically")
    matrix_zero(expression.subs(y, y + 2 * sp.pi) - expression,
                f"{label}(x,y+2pi)={label}(x,y) identically")
for band in (-1, 1):
    P = (I2 + band * K) / 2
    matrix_zero(P.subs(x, x + 2 * sp.pi) - P,
                f"P_{band:+d} x-periodicity identically")
    matrix_zero(P.subs(y, y + 2 * sp.pi) - P,
                f"P_{band:+d} y-periodicity identically")
    matrix_zero(H * P - band * r * P,
                f"physical selected eigenvalue ({band:+d})r")
    matrix_zero(K * P - band * P,
                f"normalized selected eigenvalue {band:+d}")

# On a rectangle, a bilinear function attains both extrema at corners (fix one
# variable and use affinity in the other, twice).  This exact corner check thus
# certifies 0 <= (1-a)(1-b) <= 4 for a,b in [-1,1], without grid inference.
a, b = sp.symbols("a b", real=True)
bilinear = (1 - a) * (1 - b)
corner_values = [int(bilinear.subs({a: aa, b: bb}))
                 for aa in (-1, 1) for bb in (-1, 1)]
check(corner_values == [4, 0, 0, 0],
      "bilinear corner extrema give 0<=(1-a)(1-b)<=4")
check([int((1 + 2 * bilinear).subs({a: aa, b: bb}))
       for aa in (-1, 1) for bb in (-1, 1)] == [9, 1, 1, 1],
      "exact corner extrema give 1<=R<=9")

# At every nonsingular TRIM, d is vertical and orthogonal to both velocities.
# Hence the normalized differential is (cx/r,0,0), (0,cy/r,0).  With the
# outward sphere orientation q.(u cross v)>0, its local sign is sign(q)*cx*cy.
# We also calculate every entry directly from n=d/sqrt(R), rather than using
# this shortcut as an untested premise.
trim = ((0, 0), (sp.pi, 0), (0, sp.pi), (sp.pi, sp.pi))
mass_fibres: dict[str, Any] = {}
computed_degrees: dict[int, int] = {}
for mass in (-3, -1, 1, 3):
    dm = d_vector(mass)
    Rm = r2_expression(mass)
    nm = dm / sp.sqrt(Rm)
    nm_x, nm_y = sp.diff(nm, x), sp.diff(nm, y)
    north: list[str] = []
    south: list[str] = []
    north_signs: list[int] = []
    south_signs: list[int] = []
    rows: list[dict[str, Any]] = []
    for xx, yy in trim:
        point = {x: xx, y: yy}
        q = sp.simplify((mass + cx + cy).subs(point))
        if q == 0:
            raise AssertionError("unexpected singular mass in regular test")
        nv = sp.simplify(nm.subs(point))
        ux = sp.simplify(nm_x.subs(point))
        vy = sp.simplify(nm_y.subs(point))
        expected_u = sp.Matrix([sp.cos(xx) / sp.sqrt(q**2), 0, 0])
        expected_v = sp.Matrix([0, sp.cos(yy) / sp.sqrt(q**2), 0])
        matrix_zero(ux - expected_u,
                    f"direct normalized x derivative mass={mass} at ({xx},{yy})")
        matrix_zero(vy - expected_v,
                    f"direct normalized y derivative mass={mass} at ({xx},{yy})")
        oriented = sp.simplify(nv.dot(ux.cross(vy)))
        local_sign = int(sp.sign(oriented))
        expected_sign = int(sp.sign(q) * sp.cos(xx) * sp.cos(yy))
        check(local_sign == expected_sign != 0,
              f"nonzero outward local sign mass={mass} at ({xx},{yy})")
        pole = "north" if q > 0 else "south"
        check(nv == sp.Matrix([0, 0, 1 if q > 0 else -1]),
              f"TRIM target pole mass={mass} at ({xx},{yy})")
        if pole == "north":
            north.append(f"({xx},{yy})")
            north_signs.append(local_sign)
        else:
            south.append(f"({xx},{yy})")
            south_signs.append(local_sign)
        rows.append({"point": [str(xx), str(yy)], "q": str(q), "pole": pole,
                     "normalized_nx": [str(z) for z in ux],
                     "normalized_ny": [str(z) for z in vy],
                     "outward_area_density": str(oriented),
                     "local_sign": local_sign})
    degree_north = sum(north_signs)
    degree_south = sum(south_signs)
    check(degree_north == degree_south,
          f"independent north/south signed sums agree for mass={mass}")
    computed_degrees[mass] = degree_north
    mass_fibres[str(mass)] = {
        "north_preimages": north, "north_local_signs": north_signs,
        "south_preimages": south, "south_local_signs": south_signs,
        "signed_degree_from_north": degree_north,
        "signed_degree_from_south": degree_south,
        "unsigned_south_count_is_not_degree": len(south),
        "trim_rows": rows,
    }

check(computed_degrees == {-3: 0, -1: 1, 1: -1, 3: 0},
      "mass negative controls reject a universal degree-one claim")
check(mass_fibres["-1"]["north_preimages"] == ["(0,0)"],
      "requested mass has unique north preimage")
check(mass_fibres["-1"]["north_local_signs"] == [1],
      "requested north local degree is +1")
check(mass_fibres["-1"]["south_local_signs"] == [1, 1, -1],
      "requested south signs are +1,+1,-1 in TRIM order")
check(len(mass_fibres["-1"]["south_preimages"]) == 3,
      "unsigned south cardinality three is not the degree")

# The mass values at which d=0 are explicit obstructions to normalizing or
# assigning a gapped degree.  This table is exact substitution, not sampling.
singular_masses: dict[str, list[str]] = {}
for mass in (-2, 0, 2):
    zeros = []
    for xx, yy in trim:
        point = {x: xx, y: yy}
        if sp.simplify(d_vector(mass).subs(point)) == sp.zeros(3, 1):
            zeros.append(f"({xx},{yy})")
    check(bool(zeros), f"mass={mass} has an exact gap-closing TRIM")
    singular_masses[str(mass)] = zeros
check(singular_masses == {"-2": ["(0,0)"], "0": ["(pi,0)", "(0,pi)"],
                          "2": ["(pi,pi)"]},
      "gap-closing negative controls are exactly located")

# At p* distinguish physical gap 2 sqrt(3) from normalized companion gap 2.
pstar = {x: sp.pi / 2, y: sp.pi / 2}
Hstar = sp.simplify(H.subs(pstar))
Kstar = sp.simplify(K.subs(pstar))
matrix_zero(Hstar * Hstar - 3 * I2, "physical H(p*)^2=3I")
matrix_zero(Kstar * Kstar - I2, "normalized K(p*)^2=I")
check(sp.simplify(R.subs(pstar)) == 3, "R(p*)=3 and physical gap is 2sqrt(3)")
check(sp.simplify(nx.subs(pstar) - ny.subs(pstar)) == sp.zeros(3, 1),
      "p* normalized null direction nx-ny")
check(sp.simplify(nx.subs(pstar)).dot(sp.simplify(nx.subs(pstar))) == sp.Rational(2, 9),
      "p* retained normalized tangent has squared norm 2/9")

# Verify the project curvature sign at a non-TRIM regular exact point directly
# from matrix projectors, independently of the solid-angle shortcut.
regular_point = {x: sp.pi / 4, y: sp.pi / 3}
curvature_checks: dict[str, str] = {}
for band in (-1, 1):
    P = (I2 + band * K) / 2
    Px, Py = sp.diff(P, x), sp.diff(P, y)
    P0 = sp.simplify(P.subs(regular_point))
    V = sp.simplify(Px.subs(regular_point))
    W = sp.simplify(Py.subs(regular_point))
    omega = sp.simplify(sp.I * sp.trace(P0 * (V * W - W * V)))
    Delta = cx + cy - cx * cy
    expected = sp.simplify((-band * Delta / (2 * r**3)).subs(regular_point))
    zero(omega - expected, f"direct matrix Omega sign for band {band:+d}")
    curvature_checks[str(band)] = str(expected)

# Stereographically scaled eigenframes have honest, complementary defects.
# This is NOT by itself a proof that no other global frame exists.
chart_data: dict[str, Any] = {}
north_chart_defects = []
south_chart_defects = []
for xx, yy in trim:
    point = {x: xx, y: yy}
    nv = sp.simplify(n.subs(point))
    finite_scaled = sp.Matrix([1 + nv[2], nv[0] + sp.I * nv[1]])
    pole_scaled = sp.Matrix([nv[0] - sp.I * nv[1], 1 - nv[2]])
    if nv[2] == -1:
        check(finite_scaled == sp.zeros(2, 1),
              f"finite-chart scaled frame vanishes at south ({xx},{yy})")
        check(pole_scaled == sp.Matrix([0, 2]),
              f"pole-chart scaled frame nonvanishing at south ({xx},{yy})")
        north_chart_defects.append(f"({xx},{yy})")
    else:
        check(pole_scaled == sp.zeros(2, 1),
              f"pole-chart scaled frame vanishes at north ({xx},{yy})")
        check(finite_scaled == sp.Matrix([2, 0]),
              f"finite-chart scaled frame nonvanishing at north ({xx},{yy})")
        south_chart_defects.append(f"({xx},{yy})")
chart_data = {"finite_scaled_frame_vanishes_at_south": north_chart_defects,
              "inverse_scaled_frame_vanishes_at_north": south_chart_defects,
              "scope": "chart defects only; not a complete topological no-global-frame proof"}

# Half-angle coordinates are rational only on charts excluding x=pi or y=pi.
u, v = sp.symbols("u v", real=True)
half_angle_sub = {sx: 2 * u / (1 + u**2), cx: (1 - u**2) / (1 + u**2),
                  sy: 2 * v / (1 + v**2), cy: (1 - v**2) / (1 + v**2)}
half_d = sp.simplify(d.subs(half_angle_sub, simultaneous=True))
expected_half_d = sp.Matrix([
    2 * u / (1 + u**2), 2 * v / (1 + v**2),
    -1 + (1 - u**2) / (1 + u**2) + (1 - v**2) / (1 + v**2)])
matrix_zero(half_d - expected_half_d, "exact half-angle rational chart formula")
check(sp.tan(sp.pi / 2) == sp.zoo,
      "half-angle chart is not a global chart at x=pi")

# Exact obstruction to 'one north preimage implies degree one' without the
# regular-value hypothesis.  Let f=(2-cosx-cosy)/4 in [0,1].  The image of cap_n
# lies on one great-circle arc in the northern hemisphere, so its oriented area
# pullback is identically zero and its ordinary mapping degree is zero.  Still
# f=0, hence cap_n=N, only at (0,0) modulo 2pi.  Both normalized derivatives
# vanish there: the unique preimage is not a regular value preimage.
f_cap = (2 - cx - cy) / 4
cap_n = sp.Matrix([sp.sin(f_cap), 0, sp.cos(f_cap)])
cap_nx, cap_ny = sp.diff(cap_n, x), sp.diff(cap_n, y)
cap_K = pauli_dot(cap_n)
zero(cap_n.dot(cap_n) - 1, "counterexample cap map is globally normalized")
matrix_zero(cap_K * cap_K - I2, "counterexample cap companion has exact gap two")
matrix_zero(cap_n.subs(x, x + 2 * sp.pi) - cap_n,
            "counterexample cap x-periodicity identically")
matrix_zero(cap_n.subs(y, y + 2 * sp.pi) - cap_n,
            "counterexample cap y-periodicity identically")
zero(cap_n.dot(cap_nx.cross(cap_ny)),
     "counterexample cap has identically zero oriented area density")
check(sp.simplify(cap_n.subs({x: 0, y: 0})) == sp.Matrix([0, 0, 1]),
      "counterexample cap has north value at (0,0)")
matrix_zero(cap_nx.subs({x: 0, y: 0}),
            "counterexample cap north x derivative is zero")
matrix_zero(cap_ny.subs({x: 0, y: 0}),
            "counterexample cap north y derivative is zero")
cap_corners = [sp.simplify(f_cap.subs({cx: aa, cy: bb}))
               for aa in (-1, 1) for bb in (-1, 1)]
check(cap_corners == [1, sp.Rational(1, 2), sp.Rational(1, 2), 0],
      "affine corner extrema give cap parameter range [0,1]")

# NUMERICAL DIAGNOSTIC ONLY.  The exact oriented fibre sums above are the
# independent discrete calculation; convergent quadrature is not called a proof.
def area_quadrature(order: int) -> float:
    nodes, weights = np.polynomial.legendre.leggauss(order)
    angles = np.pi * (nodes + 1.0)
    scaled_weights = np.pi * weights
    X, Y = np.meshgrid(angles, angles, indexing="ij")
    A, B = np.cos(X), np.cos(Y)
    RR = 3.0 - 2.0 * A - 2.0 * B + 2.0 * A * B
    Delta = A + B - A * B
    density = Delta / RR**1.5
    return float(np.einsum("i,j,ij->", scaled_weights, scaled_weights, density))

quadrature: dict[str, Any] = {}
for order in (24, 48, 72):
    area = area_quadrature(order)
    ratio = area / (4.0 * float(np.pi))
    quadrature[str(order)] = {"solid_angle_integral": area,
                              "divided_by_4pi": ratio,
                              "minus_exact_signed_fibre_sum": ratio - computed_degrees[-1]}
check(abs(quadrature["72"]["minus_exact_signed_fibre_sum"]) < 2e-7,
      "numerical area diagnostic agrees with independent exact fibre sum")

result = {
    "status": "PASS",
    "exact_assertions_passed": len(checks),
    "python": platform.python_version(),
    "sympy": sp.__version__,
    "numpy": np.__version__,
    "requested_model": "d=(sin x,sin y,-1+cos x+cos y), outward sphere orientation",
    "computed_degree_by_regular_pole_sums": computed_degrees,
    "requested_north_and_south": mass_fibres["-1"],
    "all_mass_fibre_controls": mass_fibres,
    "singular_mass_controls": singular_masses,
    "nonregular_unique_north_counterexample": {
        "map": "cap_n(x,y)=(sin f,0,cos f), f=(2-cosx-cosy)/4",
        "periodic_normalized_and_gap_two": True,
        "unique_north_preimage_mod_2pi": "(0,0), because 0<=f<=1 and f=0 iff cosx=cosy=1",
        "north_differential": "zero in both coordinate directions; north is not a regular value",
        "oriented_area_density": "0 identically; image lies on a great-circle arc",
        "ordinary_degree": 0,
        "conclusion": "unique finite north fibre without regularity does not imply degree one"
    },
    "physical_gap": "2 sqrt(R), with R=1+2(1-cosx)(1-cosy); global range [2,6]",
    "normalized_companion_gap": "2",
    "gap_at_pstar": {"physical": "2 sqrt(3)", "normalized": "2"},
    "direct_matrix_curvature_at_regular_point": curvature_checks,
    "project_chern_sign_from_degree": {"degree": computed_degrees[-1],
                                      "C_plus": -computed_degrees[-1],
                                      "C_minus": computed_degrees[-1]},
    "chart_controls": chart_data,
    "half_angle_scope": "u=tan(x/2),v=tan(y/2) excludes x=pi and y=pi modulo 2pi; not a global torus chart",
    "numerical_diagnostic_not_proof": quadrature,
    "elliptic_scope": "No wp, elliptic periodicity, pole, valency, or degree-2 claim is tested or established by this elementary-model script.",
    "formal_scope": "These are exact symbolic and numerical Python checks, not Lean theorems. Fibre sums assume the ordinary regular-value degree theorem; they do not supply its missing Lean bridge.",
    "checks": checks,
}
print(json.dumps(result, indent=2, sort_keys=True))
