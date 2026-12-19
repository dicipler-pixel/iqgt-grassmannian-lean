"""Exact witnesses separating an intrinsic projector QGT from spectrum and time.

Run from the project root:
    python3 research/iqgt-ladder/notes/history/check_separation.py \
        > research/iqgt-ladder/notes/history/separation-check.json

This is exact symbolic falsification support, not a Lean proof or an empirical test.
"""
import json
import sympy as sp

c, q, lam = sp.symbols("c q lambda", positive=True, real=True)
I = sp.I
sx = sp.Matrix([[0, 1], [1, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])
eye = sp.eye(2)
r = sp.sqrt(q**2 + 1)

# H_c(q) has c-dependent energies but a c-independent lower spectral projector.
H = c * (q * sx + sz) / 2
Pi = (eye - (q * sx + sz) / r) / 2
V = sp.simplify(sp.diff(Pi, q))
Q = sp.simplify(sp.trace(Pi * V * V))
g = sp.simplify(sp.trace(V * V) / 2)
V_at_1 = sp.simplify(V.subs(q, 1))
g_at_1 = sp.simplify(g.subs(q, 1))

assert sp.simplify(Pi * Pi - Pi) == sp.zeros(2)
assert sp.trace(Pi) == 1
assert c not in Pi.free_symbols
assert H.subs(c, 2 * c) / 2 == H  # spectrum changes, eigenvectors do not
# Certify the selected-sign spectral equation, not merely idempotence.
assert sp.simplify(H * Pi + c * r * Pi / 2) == sp.zeros(2)
assert sp.simplify(Pi * H + c * r * Pi / 2) == sp.zeros(2)
assert sp.simplify(H * (eye - Pi) - c * r * (eye - Pi) / 2) == sp.zeros(2)
assert sp.simplify(Q - g) == 0
assert g_at_1 == sp.Rational(1, 16)
assert sp.simplify(Pi * V + V * Pi - V) == sp.zeros(2)

# Fixed real amplitudes and positive gaps.  Every integer and every real p has
# pairSum_c(p) = c**p pairSum_1(p); the squares are elementary identities.
amplitudes = [sp.Integer(2), sp.Rational(1, 3)]
base_gaps = [sp.sqrt(2), sp.Integer(3)]

def pair_sum(scale, power):
    return sum(a**2 * (scale * d)**power
               for a, d in zip(amplitudes, base_gaps))

moment_rows = []
for p in [-3, -2, -1, 0, 1, 2]:
    lhs = sp.expand_power_base(pair_sum(c, p), force=True)
    rhs = sp.expand_power_base(c**p * pair_sum(1, p), force=True)
    assert sp.simplify(lhs - rhs) == 0
    moment_rows.append({"p": p, "ratio_pairSum_c_over_pairSum_1": str(c**p)})

# With the current definitions S(k) = 2 pairSum(k+1).
def S(scale, k):
    return 2 * pair_sum(scale, k + 1)

assert sp.simplify(S(c, -3) - 2 * pair_sum(c, -2)) == 0
assert sp.simplify(S(c, -3) - c**(-2) * S(1, -3)) == 0

# Reparametrizing a base curve q = lambda*t leaves the target QGT untouched,
# but the pulled-back time component of its metric is scaled by lambda^2.
V_time = lam * V_at_1
g_time = sp.simplify(sp.trace(V_time * V_time) / 2)
assert g_time == lam**2 * g_at_1

out = {
    "status": "PASS exact symbolic checks; falsification support only",
    "definitions": {
        "H_c(q)": sp.srepr(H),
        "Pi_lower(q)": sp.srepr(Pi),
        "gap_c(q)": "c*sqrt(q**2+1)",
    },
    "projector_path_independent_of_c": True,
    "QGT_independent_of_c": True,
    "V_at_q_1": sp.srepr(V_at_1),
    "Q_VV_at_q_1": sp.srepr(Q.subs(q, 1)),
    "g_VV_at_q_1": str(g_at_1),
    "gap_at_q_1": "c*sqrt(2)",
    "moment_scaling": moment_rows,
    "S_minus_3": {
        "relation": "S(-3)=2 pairSum(-2)",
        "ratio_S_c_over_S_1_at_k_minus_3": "c**(-2)",
        "value": sp.srepr(S(c, -3)),
    },
    "time_reparametrization_q_equals_lambda_t": {
        "target_QGT_changed": False,
        "g_tt_at_q_1": sp.srepr(g_time),
    },
}
print(json.dumps(out, indent=2, sort_keys=True))
