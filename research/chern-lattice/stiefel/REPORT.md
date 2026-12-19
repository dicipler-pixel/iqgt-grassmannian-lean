# D4: an exact rank-two elliptic projector and the global-Stiefel obstruction

**Status: ordinary mathematical proof, with exact finite-matrix computational checks.**
This lane gives a rank-two, four-band extension of the Weierstrass candidate and proves A–D for it in the conventions below. It does not claim a Lean formalization, a finite-hopping microscopic model, numerical topological evidence, novelty, or independent referee acceptance. Gate E is not invoked. The argument does not use a folded map or assign geometry to a singular continuation wall.

## 1. Model, base, orientation, and conventions

Let
$$\Lambda=\mathbb Z+i\mathbb Z,\qquad \Sigma=\mathbb C/\Lambda,$$
and let $\wp=\wp_\Lambda$ be the Weierstrass function. The fundamental cell is $[0,1)+i[0,1)$, with $z\sim z+1$ and $z\sim z+i$. Use $z=x+iy$, orient $\Sigma$ by $dx\wedge dy$, and orient the target $w$-chart of $\mathbb{CP}^1$ by $d\operatorname{Re}w\wedge d\operatorname{Im}w$.

This is a genuine complex torus, not a sampled grid and not a sphere with renamed coordinates. The standard external inputs are the Weierstrass definition in NIST DLMF (Version 1.2.9, release 2026-12-15) [§23.2, Eq. 23.2.4](https://dlmf.nist.gov/23.2.E4), periodicity and half-period zeros in [Eqs. 23.2.9–10](https://dlmf.nist.gov/23.2.E9), and the discriminant/second-derivative formulas in [§23.3, Eqs. 23.3.4 and 23.3.12](https://dlmf.nist.gov/23.3.E12). The preimage count, QGT calculations, and rank-two obstruction below are local derivations rather than claims attributed to those references. If a Brillouin interpretation is wanted, set
$$k_x=2\pi x,\qquad k_y=2\pi y;$$
then the model is $2\pi$-periodic in each momentum coordinate. Nothing below claims a finite-range real-space Hamiltonian or extra microscopic physical realism.

For $w\in\mathbb C$, put
$$n(w)=\frac{(2\operatorname{Re}w,2\operatorname{Im}w,1-|w|^2)}{1+|w|^2},\qquad
P_s(w)=\frac{I_2+s\,n(w)\!\cdot\!\sigma}{2},\qquad s\in\{\pm1\}.$$
Notice that $P_s$ selects the $+s$ eigenvalue of $n\!\cdot\!\sigma$, not the $-s$ eigenvalue. We therefore use the Hamiltonian $-s\,n\!\cdot\!\sigma$ so that this selected line always has energy $-1$.

The rank-two model in $\mathbb C^4=\mathbb C^2\oplus\mathbb C\oplus\mathbb C$ is
$$\boxed{
K_s(z)=(-s\,n(\wp(z))\!\cdot\!\sigma)\oplus(-3)\oplus(+3),\qquad
\Pi_s(z)=P_s(\wp(z))\oplus1\oplus0.}
$$
Its complement is $I_4-\Pi_s=(I_2-P_s)\oplus0\oplus1$. The selected bundle is $\mathcal E_s=\mathcal L_s\oplus\underline{\mathbb C}$, where $\mathcal L_s=\operatorname{Ran}P_s(\wp)$ and the second summand is a constant line.

For the scalar QGT and the signed Chern density use exactly the convention of the preceding sphere evidence:
$$g_{\mu\nu}=\frac12\operatorname{Tr}_4(\partial_\mu\Pi_s\,\partial_\nu\Pi_s),\qquad
\Omega^s_{\mu\nu}=i\operatorname{Tr}_4\!\left(\Pi_s[\partial_\mu\Pi_s,\partial_\nu\Pi_s]\right),\qquad
C_s=\frac1{2\pi}\int_\Sigma\Omega^s_{xy}\,dx\,dy.$$
Reversing the Berry-sign convention reverses the displayed sign but not the nonzero integer or the orientation-preserving degree $+2$.

## 2. Gate A: two-periodicity and regularity through every pole and edge

Away from lattice points, $z\mapsto n(\wp(z))$ is smooth because $\wp$ is holomorphic and $1+|\wp|^2>0$. Its two periods are identities of the analytic function, so all derivatives also agree across $z\sim z+1$ and $z\sim z+i$. Matrix entries of $K_s$ and $\Pi_s$ are linear functions of $n$ and hence have the same regularity.

At the pole use an actual regular bundle chart, not the unnormalized value $\infty$. Put
$$q(z)=\frac1{\wp(z)},\qquad
n_\infty(q)=n(1/q)=\frac{(2\operatorname{Re}q,-2\operatorname{Im}q,|q|^2-1)}{1+|q|^2}.$$
Since $\wp(\zeta)=\zeta^{-2}+O(\zeta^2)$ at $\zeta=0$,
$$q(\zeta)=\zeta^2+O(\zeta^6),\qquad q'(\zeta)=2\zeta+O(\zeta^5). \tag{P}$$
Thus $q$ is holomorphic near the pole, $q(0)=0$, and $n_\infty(q)$ is a smooth real-analytic map regular at $q=0$, with $n_\infty(0)=(0,0,-1)$. On overlaps of finite and pole charts, $n_\infty(1/\wp)=n(\wp)$ exactly. Consequently $\Pi_s$ and $K_s$ extend smoothly through $[0]\in\Sigma$. There are no other poles modulo $\Lambda$.

The projector is Hermitian and idempotent in both charts and has trace two. Hence $\operatorname{Ran}\Pi_s$ is a smooth rank-two orthogonal subbundle of the trivial $\mathbb C^4$ bundle. This discharges polewise and edge-wise A regularity.

## 3. Gate B: exact selected spectral cross-gap

The qubit identities are
$$(n\!\cdot\!\sigma)P_s=sP_s,\qquad(n\!\cdot\!\sigma)(I_2-P_s)=-s(I_2-P_s).$$
Therefore
$$K_s\Pi_s=(-P_s)\oplus(-3)\oplus0,\qquad
K_s(I_4-\Pi_s)=(I_2-P_s)\oplus0\oplus(+3).$$
At **every** point, including all poles and critical points, the spectra in the two orthogonal subspaces are
$$\operatorname{spec}(K_s|_{\operatorname{Ran}\Pi_s})=\{-3,-1\},\qquad
\operatorname{spec}(K_s|_{\operatorname{Ran}(I_4-\Pi_s)})=\{+1,+3\}.$$
The selected-to-complement cross-gap is exactly
$$\Delta_{\rm cross}=1-(-1)=2>0.$$
The minimum absolute energy difference between any selected and unselected eigenvalue is also $2$. Unlike adding a constant level at $+1$ to $P_s$, which would close the cross-gap for $s=+1$, the sign-adjusted qubit Hamiltonian and occupied $-3$ level keep the gap positive for both signs.

## 4. Gate C: degree and signed closed-torus charge

### 4.1 Local-preimage degree of $\wp$

The map $\wp:\Sigma\to\mathbb{CP}^1$ is meromorphic and nonconstant. Its only pole is the double pole at $[0]$, so its degree is $2$. For a self-contained count, choose any finite regular value
$$w_*\notin\{e_1,e_2,e_3,\infty\},\qquad e_j=\wp(\omega_j),$$
where $\omega_1=1/2$, $\omega_2=i/2$, and $\omega_3=(1+i)/2$. For $h=\wp-w_*$, the argument principle around a translated fundamental parallelogram gives zero minus pole count $=0$; periodicity cancels the boundary integrals. Thus $h$ has two zeros counting multiplicity.

Oddness and periodicity of $\wp'$ give $\wp'(\omega_j)=0$ for all three nonzero half-periods. Its pole at $[0]$ has order three, so these are all its zeros, each simple. Since $w_*$ avoids their values, both zeros of $h$ are simple and distinct. Near either preimage $z_j$,
$$\wp(z)=w_*+c_j(z-z_j)+O((z-z_j)^2),\qquad c_j\ne0.$$
The real Jacobian of this holomorphic local diffeomorphism is $|c_j|^2>0$. Stereographic $n(w)$ is also orientation preserving in the stated coordinates. Hence each preimage has local degree $+1$, and
$$\deg(n\circ\wp)=+2.$$
This is a local-preimage proof, not finite-grid evidence.

### 4.2 Pullback curvature integral and sign

Direct differentiation of the $2\times2$ projector gives, for any holomorphic $w(z)$,
$$\Omega^s_{xy}=-2s\,\frac{|w'(z)|^2}{(1+|w(z)|^2)^2}. \tag{F}$$
The same formula in a pole chart is
$$\Omega^s_{xy}=-2s\,\frac{|q'(z)|^2}{(1+|q(z)|^2)^2},\qquad q=1/w,$$
so the two-form is regular at infinity. For one oriented stereographic sheet,
$$\frac1{2\pi}\int_{\mathbb R^2}\frac{-2s\,dX\,dY}{(1+X^2+Y^2)^2}
=-2s\int_0^\infty\frac{r\,dr}{(1+r^2)^2}=-s.$$
Pullback multiplies this oriented integral by $\deg(n\circ\wp)=2$. The direct-sum constant line has zero derivative and zero curvature, and the trace in the rank-two model reduces exactly to the line trace. Thus
$$\boxed{C_s(\operatorname{Ran}\Pi_s)=-2s.}$$
It is $+2$ for $s=-1$ and $-2$ for $s=+1$. No wall, jump, or charge exchange is invoked.

## 5. Gate D: actual non-immersion with the same positive gap

Because $\partial_\mu\Pi_s=\partial_\mu P_s(\wp)\oplus0\oplus0$, direct differentiation in the finite chart gives
$$g_{xx}=g_{yy}=\rho_\wp,\qquad g_{xy}=0,\qquad
\det g=\rho_\wp^2,\qquad \Omega^s_{xy}=-2s\rho_\wp,$$
where
$$\rho_\wp=\frac{|\wp'|^2}{(1+|\wp|^2)^2}.$$
In the inverse-pole chart the same intrinsic tensor is represented by
$$\rho_q=\frac{|q'|^2}{(1+|q|^2)^2},\qquad g=\rho_q(dx^2+dy^2),\qquad\det g=\rho_q^2.$$

At each of
$$z\in\left\{\frac12,\frac{i}2,\frac{1+i}2\right\},$$
we have $\wp'(z)=0$ and $\wp(z)$ finite. In fact $\wp''(z)=6\wp(z)^2-g_2/2\ne0$ because the three cubic roots are distinct, so $\wp'$ has a simple zero. Therefore both actual matrix tangents vanish:
$$\partial_x\Pi_s(z)=\partial_y\Pi_s(z)=0,\qquad g(z)=0,\qquad\det g(z)=0,\qquad\Omega^s_{xy}(z)=0.$$
At $z=0$, equation (P) gives $q'(0)=0$ in a regular chart and again both matrix tangents, the metric, and the curvature density vanish. Section 3 independently gives $\Delta_{\rm cross}=2$ at all four points.

These are genuine zeros of the smooth bundle differential, not coordinate artifacts: they occur in regular finite charts at half-periods, and the pole was separately evaluated in a regular inverse chart. **No independent retained tangent direction survives there; the differential has rank zero.** This unfolded model does not claim the stronger folded-map rank-one behavior, and it must not be described as having one. Gate D only requires a located singular pullback with retained spectral gap, which these rank-zero points supply.

## 6. Local Stiefel information and an exact global limitation

On any open set where $\mathcal L_s$ has a smooth unit section $u$, define
$$U=\bigl((u,0,0),\ e_3\bigr),\qquad U^\dagger U=I_2,\qquad \Pi_s=UU^\dagger.$$
This is a genuine local $4\times2$ Stiefel frame. With
$$\mathcal Q_{\mu\nu}=(\partial_\mu U)^\dagger(I_4-\Pi_s)(\partial_\nu U),$$
and $\mathcal A_\mu=U^\dagger\partial_\mu U$, the added constant line gives
$$\mathcal Q_{\mu\nu}=\operatorname{diag}(\mathcal Q^{\rm line}_{\mu\nu},0),\qquad
\mathcal A_\mu=\operatorname{diag}(u^\dagger\partial_\mu u,0),\qquad
\mathcal F_{xy}=\operatorname{diag}(F^{\rm line}_{xy},0).$$
In this frame $\mathcal Q$ has internal matrix rank at most one even though the selected orthogonal projector has rank two. Its internal trace is the line QGT, and $\operatorname{tr}\mathcal F$ carries the nonzero global charge. Frame mixing can change individual entries but not these invariant distinctions.

If a stronger example of matrix information is wanted, replacing the constant occupied and unoccupied levels by a second identical qubit gives selected $\Pi_s\oplus\Pi_s$, gap $2$, $C_s=-4s$, scalar metric $2g^{\rm line}$, and local $\mathcal Q=\mathcal Q^{\rm line}I_2$. This optional doubling is not needed for A–D.

### Obstruction to a global Stiefel normalization

There is **no continuous global selected-bundle frame** $U:\Sigma\to V_{2,4}$ with $\Pi_s=UU^\dagger$ in the main model. Such columns would trivialize $\mathcal E_s=\operatorname{Ran}\Pi_s$, forcing $c_1(\mathcal E_s)=0$, whereas Section 4 gives $-2s\ne0$. This obstruction applies precisely to a global two-vector unitary frame of the selected rank-two complex bundle. It does not prohibit local Stiefel frames, a global frame of an ambient trivial bundle, or other unrelated quaternionic constructions. Nonzero Chern rank-two models require transition functions, not a single global selected Stiefel frame.

## 7. Exact checks and reproducibility

`checks.py` uses SymPy symbolic arithmetic only; it samples no Brillouin grid and computes no approximate Chern number. It verifies both signs through $s^2=1$, finite and inverse-pole chart matrix identities, Hermiticity, idempotence, rank, selected/complement energies, holomorphic metric and Berry derivatives, pole-chart regularity formulas, critical zero tangents, and the signed one-sheet integral. The analytic periodicity, pole expansions, and degree count remain the ordinary proofs above rather than claims made by the script.

Run from this directory:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 checks.py > checks-output.json
```

The checked run exited `0` with `status = PASS` and **53 exact assertions**. See `checks-output.json` and `REPRODUCIBILITY.md` for source/output hashes and the exact command. No Lean process was run in D4; this is not a machine-formal certificate. D5 owns the separate narrow formalization task.

## 8. Gate ledger

| Gate | D4 result |
|---|---|
| A | **Proved ordinarily:** smooth rank-two orthogonal projector on $\mathbb C/\Lambda$, including explicit pole and edge charts. |
| B | **Proved ordinarily and checked exactly:** selected/complement spectra $\{-3,-1\}$ and $\{+1,+3\}$, cross-gap $2$ everywhere. |
| C | **Proved ordinarily:** oriented degree $+2$ by two regular preimages; $C_s=-2s$ by exact pullback integral. |
| D | **Proved ordinarily and checked exactly:** zero bundle tangent and $\det g=0$ at four elliptic critical points; gap remains $2$. No retained tangent is claimed. |
| E | **Not invoked:** there is no continuation wall or claimed jump. |
| F | **Mixed as stated:** ordinary analytic proof plus 53 exact algebraic assertions with reproducible receipt; no Lean or independent-referee claim. |

The result is a momentum/complex-torus continuum four-band model. It is not evidence about experiments, universal lattice phenomena, global priority, or finite-range realizability.
