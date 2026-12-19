#!/usr/bin/env python3
"""Exact controls for the higher-order/non-Abelian IQGT lane.

Run: python3 research/iqgt-ladder/higher-order/higher_order_checks.py
Only Python's standard library and SymPy are used.  All assertions are exact;
this script is a check of the written algebra, not a replacement for it.
"""
import json
import sympy as sp

I = sp.I


def simp(z):
    return sp.simplify(sp.trigsimp(sp.expand(z)))


def tr(A):
    return simp(A.trace())


def real(z):
    return simp((z + sp.conjugate(z)) / 2)


def imag(z):
    return simp((z - sp.conjugate(z)) / (2 * I))


def qraw(P, Dalpha, Drest):
    return tr(P * Dalpha * Drest)


def zeros2(n=2):
    return [[sp.S.Zero for _ in range(n)] for _ in range(n)]


def zeros3(n=2):
    return [[[sp.S.Zero for _ in range(n)] for _ in range(n)] for _ in range(n)]


def covariant_third(Q2, Q3, Gamma, n=2):
    T = zeros3(n)
    for a in range(n):
        for b in range(n):
            for c in range(n):
                T[a][b][c] = simp(Q3[a][b][c] - sum(
                    Q2[a][d] * Gamma[d][b][c] for d in range(n)))
    return T


def christoffel_from_q(g, Q3, n=2):
    ginv = g.inv()
    Gamma = zeros3(n)
    for d in range(n):
        for b in range(n):
            for c in range(n):
                Gamma[d][b][c] = simp(sum(
                    ginv[d, e] * real(Q3[e][b][c]) for e in range(n)))
    return Gamma


def test_coordinate_counterexample():
    x, y, a = sp.symbols('x y a', real=True)
    P = sp.Matrix([[1, x], [x, x**2]]) / (1 + x**2)
    Px = sp.diff(P, x)
    Pxx = sp.diff(P, x, 2)
    Cx = qraw(P, Px, Pxx)
    Qxx = qraw(P, Px, Px)

    xy = y + a * y**2
    Py = P.subs(x, xy)
    Dy = sp.diff(Py, y)
    Dyy = sp.diff(Dy, y)
    Cy = qraw(Py, Dy, Dyy)
    at0 = {y: 0}
    Cx0 = simp(Cx.subs(x, 0))
    Cy0 = simp(Cy.subs(at0))
    Qxx0 = simp(Qxx.subs(x, 0))
    assert Cx0 == 0 and Qxx0 == 1 and Cy0 == 2*a

    # With x(y)=y+a*y^2: J(0)=1 and H(0)=2a.  The raw array
    # transforms with the extra J*H*Q term.
    J0, H0 = sp.Integer(1), 2*a
    assert simp(Cy0 - (J0**3 * Cx0 + J0 * H0 * Qxx0)) == 0

    # The flat-x connection has Gamma^x_xx=0 and Gamma^y_yy(0)=2a.
    Gamma_y0 = H0 / J0
    Ccov_y0 = simp(Cy0 - Gamma_y0 * (J0**2 * Qxx0))
    assert Ccov_y0 == 0
    # An affine change x=b+c*y has H=0 and C_y=c^3 C_x.
    b, c = sp.symbols('b c', real=True)
    Paffine = P.subs(x, b+c*y)
    Caffine = qraw(Paffine, sp.diff(Paffine, y), sp.diff(Paffine, y, 2))
    assert simp(Caffine.subs(y, 0)-c**3*Cx.subs(x, b)) == 0

    # Domain/negative control: a non-immersion chart has singular g although
    # the rank-one spectral projector and its unit gap are perfectly smooth.
    Pxy = P  # independent of y
    Dchart = [sp.diff(Pxy, x), sp.zeros(2)]
    Qchart = [[qraw(Pxy, Dchart[i], Dchart[j]) for j in range(2)]
              for i in range(2)]
    gchart = sp.Matrix([[real(Qchart[i][j]) for j in range(2)]
                        for i in range(2)])
    det_at_zero = simp(gchart.det().subs(x, 0))
    assert det_at_zero == 0 and simp(Pxy*Pxy-Pxy) == sp.zeros(2)
    assert Pxy.eigenvals() == {sp.Integer(1): 1, sp.Integer(0): 1}
    return {
        'C_x_at_0': str(Cx0), 'C_y_at_0': str(Cy0),
        'Q_xx_at_0': str(Qxx0), 'flat_x_Gamma_y_at_0': str(Gamma_y0),
        'C_covariant_y_at_0': str(Ccov_y0),
        'raw_extra_term_at_0': str(J0 * H0 * Qxx0),
        'nonimmersion_det_g_at_0': str(det_at_zero),
        'nonimmersion_projector_eigenvalues': '{0, 1}; gap = 1',
    }


def spherical_data():
    theta, phi = sp.symbols('theta phi', real=True)
    sx = sp.Matrix([[0, 1], [1, 0]])
    sy = sp.Matrix([[0, -I], [I, 0]])
    sz = sp.diag(1, -1)
    n = (sp.sin(theta)*sp.cos(phi), sp.sin(theta)*sp.sin(phi), sp.cos(theta))
    P = (sp.eye(2) + n[0]*sx + n[1]*sy + n[2]*sz) / 2
    coords = (theta, phi)
    D = [sp.diff(P, z) for z in coords]
    DD = [[sp.diff(D[b], coords[c]) for c in range(2)] for b in range(2)]
    Q2 = [[qraw(P, D[a], D[b]) for b in range(2)] for a in range(2)]
    Q3 = [[[qraw(P, D[a], DD[b][c]) for c in range(2)]
           for b in range(2)] for a in range(2)]
    g = sp.Matrix([[real(Q2[a][b]) for b in range(2)] for a in range(2)])
    Omega = [[simp(-2*imag(Q2[a][b])) for b in range(2)] for a in range(2)]
    return coords, P, Q2, Q3, g, Omega


def test_spherical_connection():
    coords, P, Q2, Q3, g, Omega = spherical_data()
    theta, phi = coords
    assert sp.simplify(P*P-P) == sp.zeros(2)
    assert sp.simplify(P-P.H) == sp.zeros(2)
    assert simp(g.det() - sp.sin(theta)**2/16) == 0
    assert simp(Omega[0][1] + sp.sin(theta)/2) == 0

    # Primary-source derivative identities, evaluated independently.
    metric_residuals = []
    curvature_residuals = []
    for a in range(2):
        for b in range(2):
            for c in range(2):
                lhs_g = sp.diff(g[b, c], coords[a])
                rhs_g = real(Q3[b][a][c] + Q3[c][a][b])
                metric_residuals.append(simp(lhs_g-rhs_g))
                lhs_o = sp.diff(Omega[b][c], coords[a])
                rhs_o = simp(-2*imag(Q3[b][a][c]-Q3[c][a][b]))
                curvature_residuals.append(simp(lhs_o-rhs_o))
    assert not any(metric_residuals)
    assert not any(curvature_residuals)

    Gamma = christoffel_from_q(g, Q3)
    expected = zeros3()
    expected[0][1][1] = -sp.sin(theta)*sp.cos(theta)  # Gamma^theta_phiphi
    expected[1][0][1] = sp.cot(theta)                # Gamma^phi_thetaphi
    expected[1][1][0] = sp.cot(theta)                # Gamma^phi_phitheta
    gamma_residuals = [simp(Gamma[d][b][c]-expected[d][b][c])
                       for d in range(2) for b in range(2) for c in range(2)]
    assert not any(gamma_residuals)
    T = covariant_third(Q2, Q3, Gamma)
    # For Levi-Civita, Re T=0 universally.  This CP^1 round-sphere example
    # is stronger: the full covariant remainder vanishes, while raw Q3 does not.
    assert not any(T[a][b][c] != 0 for a in range(2) for b in range(2) for c in range(2))
    assert any(Q3[a][b][c] != 0 for a in range(2) for b in range(2) for c in range(2))

    # The connection-corrected form of (29)-(30) is the actual covariant
    # derivative of g and Omega.  Here both vanish (two-dimensional base),
    # but the assertions compare formulas, not merely the final zero.
    covg_residuals, covo_residuals = [], []
    direct_covg, direct_covo = [], []
    for a in range(2):
        for b in range(2):
            for c in range(2):
                dg = sp.diff(g[b, c], coords[a]) - sum(
                    Gamma[d][a][b]*g[d, c] + Gamma[d][a][c]*g[b, d]
                    for d in range(2))
                do = sp.diff(Omega[b][c], coords[a]) - sum(
                    Gamma[d][a][b]*Omega[d][c] + Gamma[d][a][c]*Omega[b][d]
                    for d in range(2))
                dg = simp(dg)
                do = simp(do)
                direct_covg.append(dg)
                direct_covo.append(do)
                covg_residuals.append(simp(real(T[b][a][c]+T[c][a][b])-dg))
                covo_residuals.append(simp(-2*imag(T[b][a][c]-T[c][a][b])-do))
    assert not any(covg_residuals)
    assert not any(covo_residuals)
    assert not any(direct_covg)
    assert not any(direct_covo)

    # Nonlinear reparametrization at the equator.  T transforms with three
    # Jacobian factors, whereas the raw Q3 has an inhomogeneous Hessian term.
    u, v = sp.symbols('u v', real=True)
    a = sp.pi/2 - 1
    # theta=u+a*u^2, phi=v; at u=1, theta=pi/2.
    J = sp.diag(1+2*a, 1)  # at u=1, equals diag(pi-1,1)
    H = zeros3()
    H[0][0][0] = 2*a
    at = {theta: sp.pi/2, phi: 0}
    Q2x = [[simp(Q2[i][j].subs(at)) for j in range(2)] for i in range(2)]
    Q3x = [[[simp(Q3[i][j][k].subs(at)) for k in range(2)]
            for j in range(2)] for i in range(2)]
    Tx = covariant_third(Q2x, Q3x, zeros3())  # all Christoffels vanish at equator
    Q2y = zeros2()
    Q3y = zeros3()
    Ty_expected = zeros3()
    for i in range(2):
        for j in range(2):
            Q2y[i][j] = simp(sum(J[p, i]*J[q, j]*Q2x[p][q]
                                 for p in range(2) for q in range(2)))
            for k in range(2):
                Q3y[i][j][k] = simp(sum(
                    J[p, i]*J[q, j]*J[r, k]*Q3x[p][q][r]
                    for p in range(2) for q in range(2) for r in range(2))
                    + sum(J[p, i]*H[d][j][k]*Q2x[p][d]
                          for p in range(2) for d in range(2)))
                Ty_expected[i][j][k] = simp(sum(
                    J[p, i]*J[q, j]*J[r, k]*Tx[p][q][r]
                    for p in range(2) for q in range(2) for r in range(2)))
    gy = sp.Matrix([[real(Q2y[i][j]) for j in range(2)] for i in range(2)])
    Gammay = christoffel_from_q(gy, Q3y)
    Ty = covariant_third(Q2y, Q3y, Gammay)
    tensor_residuals = [simp(Ty[i][j][k]-Ty_expected[i][j][k])
                        for i in range(2) for j in range(2) for k in range(2)]
    assert not any(tensor_residuals)
    naive = simp(Q3y[0][0][0]-Ty_expected[0][0][0])
    assert naive != 0
    assert simp(Gammay[0][0][0] - 2*a/(1+2*a)) == 0

    return {
        'g': str(g), 'Omega_theta_phi': str(Omega[0][1]),
        'det_g': str(simp(g.det())),
        'derivative_identity_residuals': sum(z != 0 for z in metric_residuals+curvature_residuals),
        'christoffel_from_Re_Q_matches_round_sphere': True,
        'Levi_Civita_T_nonzero_components': sum(T[a][b][c] != 0 for a in range(2) for b in range(2) for c in range(2)),
        'raw_Q3_nonzero_components': sum(Q3[a][b][c] != 0 for a in range(2) for b in range(2) for c in range(2)),
        'covariant_identity_residuals': sum(z != 0 for z in covg_residuals+covo_residuals),
        'nonlinear_tensor_residuals': sum(z != 0 for z in tensor_residuals),
        'naive_raw_Q3_failure_at_equator_000': str(naive),
        'Gamma_y_theta_thetatheta': str(Gammay[0][0][0]),
    }



def test_extrinsic_qutrit():
    """Non-holomorphic CP^2 patch with nonzero Levi-Civita remainder."""
    x, y = sp.symbols('x y', real=True)
    N = 1 + 2*x**2 + y**2
    psi = sp.Matrix([1, x, x+I*y]) / sp.sqrt(N)
    P = (psi*psi.H).applyfunc(simp)
    assert (P*P-P).applyfunc(simp) == sp.zeros(3)
    coords = (x, y)
    D = [sp.diff(P, z) for z in coords]
    DD = [[sp.diff(D[b], coords[c]) for c in range(2)] for b in range(2)]
    Q2gen = [[qraw(P, D[a], D[b]) for b in range(2)] for a in range(2)]
    Q3gen = [[[qraw(P, D[a], DD[b][c]) for c in range(2)]
              for b in range(2)] for a in range(2)]
    at = {x: 1, y: 0}
    Q2 = [[simp(Q2gen[a][b].subs(at)) for b in range(2)] for a in range(2)]
    Q3 = [[[simp(Q3gen[a][b][c].subs(at)) for c in range(2)]
           for b in range(2)] for a in range(2)]
    g = sp.Matrix([[real(Q2[a][b]) for b in range(2)] for a in range(2)])
    Omega = [[simp(-2*imag(Q2[a][b])) for b in range(2)] for a in range(2)]
    assert g == sp.eye(2)*sp.Rational(2, 9)
    assert Omega[0][1] == -sp.Rational(2, 9)
    Gamma = christoffel_from_q(g, Q3)
    Gamma_expected = zeros3()
    Gamma_expected[0][0][0] = -sp.Rational(4, 3)
    Gamma_expected[0][1][1] = sp.Rational(1, 3)
    Gamma_expected[1][0][1] = Gamma_expected[1][1][0] = -sp.Rational(5, 6)
    assert not any(simp(Gamma[d][b][c]-Gamma_expected[d][b][c]) != 0
                   for d in range(2) for b in range(2) for c in range(2))
    T = covariant_third(Q2, Q3, Gamma)
    T_expected = zeros3()
    T_expected[0][0][1] = T_expected[0][1][0] = -I/18
    T_expected[1][1][1] = -I/9
    assert not any(simp(T[a][b][c]-T_expected[a][b][c]) != 0
                   for a in range(2) for b in range(2) for c in range(2))
    assert all(real(T[a][b][c]) == 0 for a in range(2) for b in range(2) for c in range(2))
    return {
        'point': '(x,y)=(1,0)',
        'psi': '(1,x,x+I*y)/sqrt(1+2*x^2+y^2)',
        'Q2': str(Q2), 'g': str(g), 'Omega_xy': str(Omega[0][1]),
        'Gamma': str(Gamma), 'Q3': str(Q3), 'T_LC': str(T),
        'real_parts_of_T_all_zero': True,
        'nonzero_components': 'T[x;xy]=T[x;yx]=-I/18, T[y;yy]=-I/9',
    }

def frame_patch(B):
    U0 = sp.Matrix(sp.eye(2)).col_join(sp.zeros(2))
    X = sp.zeros(2).col_join(sp.eye(2))
    Y = sp.zeros(2).col_join(B)
    Qxx = X.H*X
    Qxy = X.H*Y
    Qyx = Y.H*X
    Qyy = Y.H*Y
    F = simp(I*(Qxy-Qyx))
    G = simp((Qxy+Qyx)/2)
    scalar_Q = sp.Matrix([[tr(Qxx), tr(Qxy)], [tr(Qyx), tr(Qyy)]])
    return {'U0': U0, 'X': X, 'Y': Y, 'Qxx': Qxx, 'Qxy': Qxy,
            'Qyx': Qyx, 'Qyy': Qyy, 'F': F, 'G': G, 'scalar_Q': scalar_Q}


def test_nonabelian_pair():
    R = sp.Matrix([[0, 1], [0, 0]])
    S = sp.Matrix([[0, 1], [1, 0]]) / sp.sqrt(2)
    A = frame_patch(R)  # nilpotent off-diagonal block
    B = frame_patch(S)  # Hermitian off-diagonal block, same scalar traces
    assert A['scalar_Q'] == B['scalar_Q'] == sp.diag(2, 1)
    # Independent projector calculation, not merely Z_mu^dagger Z_nu.
    for patch in (A, B):
        U0, X, Y = patch['U0'], patch['X'], patch['Y']
        P0 = U0*U0.H
        Dx = X*U0.H + U0*X.H
        Dy = Y*U0.H + U0*Y.H
        direct_scalar = sp.Matrix([[qraw(P0, Dx, Dx), qraw(P0, Dx, Dy)],
                                   [qraw(P0, Dy, Dx), qraw(P0, Dy, Dy)]])
        assert direct_scalar == patch['scalar_Q']
        assert U0.H*Dx*Dy*U0 == patch['Qxy']
        assert U0.H*Dy*Dy*U0 == patch['Qyy']
        assert U0.H*Dx*Dx*U0 == patch['Qxx']
    assert A['F'] == sp.Matrix([[0, I], [-I, 0]])
    assert B['F'] == sp.zeros(2)
    assert tr(A['F']) == 0 and tr(A['F']*A['F']) == 2
    assert A['G'] != B['G']
    assert A['Qyy'] != B['Qyy']
    # M†M=I+x²I+y²Y†Y+xy(Y+Y†) has zero first derivative at zero.
    x, y = sp.symbols('x y', real=True)
    for Fpatch in (A, B):
        X, Y = Fpatch['X'], Fpatch['Y']
        Gram = sp.eye(2) + x**2*sp.eye(2) + y**2*(Y.H*Y) + x*y*(X.H*Y+Y.H*X)
        assert sp.diff(Gram, x).subs({x: 0, y: 0}) == sp.zeros(2)
        assert sp.diff(Gram, y).subs({x: 0, y: 0}) == sp.zeros(2)
    # Constant U(2) frame changes conjugate F and preserve its gauge invariants.
    W = sp.Matrix([[0, 1], [-1, 0]])
    Fgauge = simp(W.H*A['F']*W)
    assert tr(Fgauge) == 0 and tr(Fgauge*Fgauge) == 2
    return {
        'scalar_Q_both': str(A['scalar_Q']),
        'F_nilpotent_patch': str(A['F']), 'F_hermitian_patch': str(B['F']),
        'tr_F_nilpotent': str(tr(A['F'])),
        'tr_F_squared_nilpotent': str(tr(A['F']*A['F'])),
        'G_xy_nilpotent': str(A['G']), 'G_xy_hermitian': str(B['G']),
        'Q_yy_nilpotent': str(A['Qyy']), 'Q_yy_hermitian': str(B['Qyy']),
    }


def test_mixed_sld():
    rho = sp.diag(sp.Rational(3, 4), sp.Rational(1, 4))
    sx = sp.Matrix([[0, 1], [1, 0]])
    sy = sp.Matrix([[0, -I], [I, 0]])
    sz = sp.diag(1, -1)
    L1, L2 = sx, sy
    D1, D2 = L1/2, L2/2
    assert (rho*L1+L1*rho)/2 == D1
    assert (rho*L2+L2*rho)/2 == D2
    Q = tr(rho*L1*L2)/4
    FQ = tr(rho*(L1*L2+L2*L1))/2
    C = tr(rho*(L1*L2-L2*L1))
    Omega = simp(I*C/4)
    assert Q == I/8 and FQ == 0 and C == I and Omega == -sp.Rational(1, 4)
    assert simp(Q-(FQ/4-I*Omega/2)) == 0
    wrong = simp(FQ/4-I*C/8)
    assert wrong == sp.Rational(1, 8) and wrong != Q
    # Hou (41), using D1=sigma_x/2 and the diagonal eigenbasis.
    lam = [rho[0, 0], rho[1, 1]]
    pair_sum = sp.Rational(1, 2)*sum(
        D1[i, j]*D1[j, i]/(lam[i]+lam[j]) for i in range(2) for j in range(2))
    assert simp(pair_sum-tr(rho*L1*L1)/4) == 0
    assert tr(rho*L1*L1) == 1  # standard QFI, equal to 4*g^B here

    # Uniform rank-k fixed support: rho=P/k, L=2V on allowed tangents.
    P = sp.diag(1, 1, 0)
    E13 = sp.Matrix([[0, 0, 1], [0, 0, 0], [0, 0, 0]])
    E31 = E13.T
    V = E13+E31
    W = I*(P*V-V*P)  # self-adjoint J_P V
    k = sp.Integer(2)
    rhoP = P/k
    LV, LW = 2*V, 2*W
    assert (rhoP*LV+LV*rhoP)/2 == V/k
    assert (rhoP*LW+LW*rhoP)/2 == W/k
    Qproj = qraw(P, V, W)
    Qsld = tr(rhoP*LV*LW)/4
    gvv = tr(V*V)/2
    FQv = tr(rhoP*LV*LV)
    Omega_proj = simp(I*tr(P*(V*W-W*V)))
    Omega_mean = simp(I*tr(rhoP*(LV*LW-LW*LV))/4)
    assert Qproj == -I and Qsld == Qproj/k
    assert gvv == 1 and FQv == 4*gvv/k
    assert Omega_proj == 2 and Omega_mean == Omega_proj/k
    return {
        'full_rank_Q_F_C_Omega': [str(Q), str(FQ), str(C), str(Omega)],
        'wrong_Q_formula_value': str(wrong),
        'Bures_pair_sum_g11': str(pair_sum),
        'rank2_Q_projector': str(Qproj), 'rank2_Q_SLD': str(Qsld),
        'rank2_gVV': str(gvv), 'rank2_QFI_V': str(FQv),
        'rank2_Omega_projector': str(Omega_proj), 'rank2_Omega_mean': str(Omega_mean),
    }


def main():
    results = {
        'coordinate_counterexample': test_coordinate_counterexample(),
        'spherical_connection': test_spherical_connection(),
        'extrinsic_qutrit': test_extrinsic_qutrit(),
        'nonabelian_pair': test_nonabelian_pair(),
        'mixed_sld': test_mixed_sld(),
    }
    results['status'] = 'PASS'
    print(json.dumps(results, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
