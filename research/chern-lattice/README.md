# Gapped non-immersive Chern lattice

## Status and read-first order

**The A–D problem is solved in ordinary mathematics.** There are two independently checked explicit constructions: a simple trigonometric Brillouin-torus model and a doubly periodic Weierstrass model. Neither treats a metric-null point as a spectral or topological wall. No finite-grid sum is used to define topology.

**Final adjudication (2026-12-18):** all eight mathematical directions in `smxt45yqa` were read, independently checked, and accepted, and the swarm ended solved. The four visual directions in `smxt46qql` were also accepted and ended solved. Full decisions and source hashes are preserved in the member records; this directory contains the accepted project-facing versions.

1. **[The elementary torus proof](model/TRIGONOMETRIC_QWZ.md)** — the quickest route through A–D.
2. **[Full elliptic proof and status gate](proof.md)** — the degree-two construction and its stronger folded rank-one variant.
3. **[Candidate-connected Lean certificate](lean/REPORT.md)** — exact finite-matrix and finite-chart derivative identities, explicitly not a full elliptic-analysis or Chern-degree formalization.
4. **[Independent mathematical audit](audit/AUDIT.md)** and **[artifact audit](audit/ARTIFACT_REVIEW.md)** — cross-checks, counterexamples, preserved failures, and scope boundaries.
5. **[Sources](sources/LEDGER.md)**, **[exact/numerical certificate](computation/REPORT.md)**, and **[reproducibility ledger](checks/2-compute.md)**.

The base is a momentum/Brillouin quotient torus or an explicitly identified periodic complex torus. These are continuum two-band Hamiltonian/projector models. No microscopic real-space hopping range, experimental realization, physical time law, entropy law, gravity identification, or literature-priority claim is supplied. Existing mathematics is used to answer the previously open construction problem; it is not renamed as new topology.

The coordinator ledger's recordable main goal passed:

```
PROVED #2. The argument was checked by: model.
  model: PASS: Complete case-by-case reading of ordinary elliptic two-periodic regularity, pole and edge charts, exact spectrum, degree 2 and sign, all four metric-null critical points, scaled rank-one fold with retained angular tangent, and explicit non-physical/non-formal scope; no gap found.
  compute: PASS: Replayed the exact model script from stable project paths; output byte-matched the recorded JSON. Independent D8-derived exact harness passed assertions covering chart algebra, signs, fold rank and counterexamples. Analytic global facts remain ordinary proof, not numerical evidence.
```

See [the ledger](ledger.md) and [the independent reading](checks/2-read.md).

## The elementary construction

Let

$$T=(\mathbb R/2\pi\mathbb Z)^2,\qquad
 d(x,y)=(\sin x,\sin y,-1+\cos x+\cos y).$$

Put $r=|d|$, $n=d/r$, $H=d\cdot\sigma$, and

$$P_s=\frac12(I+s\,n\cdot\sigma),\qquad s\in\{\pm1\}.$$

This is the actual two-band Bloch Hamiltonian, not its unit-gap normalized companion $n\cdot\sigma$.

### A: genuine periodicity and regularity

The fundamental cell has opposite edges identified. The components of $d$ are trigonometric and all edge derivatives agree. Exact normalization gives

$$r^2=1+2(1-\cos x)(1-\cos y)\ge1.$$

There is no pole and no need for a spherical-coordinate presentation of the base. The projectors are Hermitian, idempotent, complementary, and rank one everywhere. They descend real-analytically to the quotient torus.

### B: the selected gap does not close

Since $H^2=r^2I$ and $\operatorname{tr}H=0$, its spectrum is $\{+r,-r\}$. The selected band has energy $sr$, the complementary one $-sr$, and their gap is exactly $2r$. Because the two cosine factors range from $0$ to $2$, $1\le r^2\le9$, hence

$$2\le 2r\le6.$$

Positivity is global and exact, not a grid minimum.

### C: nonzero signed Chern number

The normalized north pole has exactly one preimage, $(0,0)$. There $d=(0,0,1)$ is orthogonal to $\partial_xd=(1,0,0)$ and $\partial_yd=(0,1,0)$, so $Dn$ is the oriented identity. The ordinary regular-value degree theorem thus gives $\deg n=+1$. Under the project convention $Q=g-i\Omega/2$, the sign computation yields

$$C_s=-s\deg n=-s.$$

This proves an integer invariant of the actual smooth selected line, not an unsigned grid flux.

### D: actual metric degeneracy with a retained tangent

For any smooth $d$ away from zero, with $\Delta=d\cdot(d_x\times d_y)$, the normalized projector formula gives

$$\det g=\frac{\Delta^2}{16r^6},\qquad \Omega^s_{xy}=-\frac{s\Delta}{2r^3}.$$

In this particular model, with $u=1-\cos x$ and $v=1-\cos y$,

$$\Delta=1-uv,\qquad \det g=\frac{(1-uv)^2}{16(1+2uv)^3}.$$

The determinant-null locus is therefore exactly $uv=1$; along it the gap remains $2\sqrt3$. At $p_*=(\pi/2,\pi/2)$, direct matrix differentiation gives

$$g(p_*)=\frac1{18}\begin{pmatrix}1&1\\1&1\end{pmatrix}.$$

Its null vector is $\partial_x-\partial_y$. The independent retained vector $\partial_x+\partial_y$ has squared metric norm $2/9>0$. Hence the differential has rank exactly one there. The spectral gap at that same point is $2\sqrt3$; the hypothesis of a nonzero $r$ and the vanishing of $\Delta$ are independent.

No Chern jump or continuation-wall value is inferred from this point.

## The elliptic construction and its stronger fold

For general $\Lambda=\mathbb Z+i\beta\mathbb Z$, $\beta>0$, take the ordinary Weierstrass $\wp:\mathbb C/\Lambda\to\mathbb{CP}^1$ and normalize stereographically into the usual two-band projector. Explicit finite and inverse charts prove regularity at each pole and across each quotient edge. Exact $H^2=I$ gives gap $2$ everywhere. Elliptic zero/pole counting gives ordinary degree $2$, so $C_s=-2s$ with the $dx\wedge dy$ orientation. The three finite half-period classes and the pole class have rank-zero QGT.

For the stronger rank-one statement, compose with the previously proved globally smooth degree-one radial map

$$\gamma(z)=z\bigl(5-\tfrac{10}{3}|z|^2+|z|^4\bigr).$$

Its inverse chart at infinity explicitly proves that the composed bundle remains smooth through poles. Positive scaling of the lattice displaces all finite critical values strictly inside the unit disk, while the pole stays at infinity. Consequently the nonempty fold $|\wp|=1$ avoids every ramification point. There

$$g=\frac{576}{5329}\bigl(\operatorname{Im}d\wp/\wp\bigr)^2$$

is precisely rank one, with an independent nonzero angular tangent. The exact gap remains $2$ and $\deg(\gamma\circ\wp)=2$ retains $C_s=-2s$. No surviving tangent is claimed at the separate four rank-zero points of the unfolded model.

**Regularity caution:** the raw finite-chart Dirac numerator does not extend through a pole. Normalization provides the regular projectors, not an extension of the unnormalized finite Hamiltonian. A single normalized global eigenframe also cannot exist on a nonzero-Chern line; the pole-chart frame and its transitions are the correct replacement.

## Rank-two and line-bundle companion results

- [CP¹ line formulation](dirac-alternative/REPORT.md): $(1,w)$ and $(p,1)$ span the same line under $w=1/p$. It gives 69 exact assertions and an explicit pole-frame obstruction.
- [Rank-two direct sum](stiefel/REPORT.md): in $\mathbb C^4$, the selected bundle is the nontrivial line plus a constant line. The chosen Hamiltonian has selected spectrum $\{-3,-1\}$, complementary spectrum $\{+1,+3\}$, exact cross-gap $2$, and $C_s=-2s$. A global two-column selected Stiefel frame cannot exist because it would trivialize a bundle of nonzero first Chern class. The local matrix information nevertheless keeps a zero constant-line block; this is not an irreducible non-Abelian construction. Exact checks: 53 assertions.

The separate mass-plus-one version in the independent audit has opposite degree and $C_s=+s$. That sign difference is deliberate and is not a contradiction with the degree-minus-one mass-minus-one construction preferred above.

## What Lean actually certifies

Lean 4.35.0, command `bash verify.sh` from [the lean directory](lean/), yields:

- 16 core axiom reports and 7 derivative axiom reports, all using only `propext`, `Classical.choice`, `Quot.sound`;
- homogeneous and affine projector/chart equalities, nonzero denominator positivity, complement/eigenband relations, $H^2=I$, and explicit pole matrices;
- nonzero homogeneous scaling invariance;
- real-coordinate entrywise differentiation of the actual affine Bloch Hamiltonian and both projectors along curves having zero complex-derivative coordinates;
- an actual zero derivative of the selected projector and zero pulled-back metric row.

Source identities:

```
98623b38a6dc45af6fde00e437876f6079ffc710af0cf4f8ac80f5387f3f3546  ChernProjector.lean
60a54a970725e9d73e8b97d4b04901a178830b1a62e25bce5b694b39aee84bd5  Ramification.lean
13006a5fe481e2436da8f4208e32e58f3b931cefee9ad919fb0cec3da366a309  verify.sh
```

Lean **does not** prove $\wp$ itself, global two-periodicity, bundle topology, degree, $c_1$, or the folded retained tangent. Those remain ordinary mathematics with separately verified sources. The [scope table](lean/REPORT.md#4-formal-versus-ordinary-status) is authoritative.

## Reproduction and preserved failures

Run from the project root, with existing Python 3/SymPy/mpmath and the configured Lean path:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/model/check_qwz.py
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/model/checks.py
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/dirac-alternative/exact_checks.py
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/stiefel/checks.py
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/computation/checks.py
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/sources/verify_sources.py \
  --source-dir research/chern-lattice/sources/cache
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/checks/elliptic_crosscheck.py
(cd research/chern-lattice/lean && bash verify.sh)
```

Most scripts write a receipt beside themselves. The computational and source receipt paths are documented in their respective README/reproduction files; comparison must account for explicitly variable paths or timestamps, not simply whatever log filename an earlier member used.

Checked assertion families include 57 elementary-model identities, 69 line/chart identities, 53 rank-two identities, 85 exact elliptic identities with 19 high-precision point tests, and 58 primary-source/matrix identities. These are overlapping falsification checks, not a single count of independent theorems.

The numerical $80^2$ folded-integral residual of about $3.479\times10^{-8}$ is retained only as numerical corroboration. Coarser grids failed much more noticeably. The topological number is instead established by regular preimages, degree, and exact pullback/integral arguments.

Failed or partial alternatives are retained:

- the spherical-coordinate suspension of $S^2$ over a torus is smooth and gapped but has degree zero; it does not satisfy gate C;
- no global nonzero-Chern eigenframe or selected higher-rank Stiefel normalization exists;
- finite grid integration and incorrect free-$s$ assumptions were rejected as proofs;
- derivative-source and import-path drafts were not accepted until stable cold rebuilds passed;
- no surviving vector is claimed at a rank-zero point.

The [computation failure log](computation/FAILURES.md) and [independent artifact audit](audit/ARTIFACT_REVIEW.md) preserve these boundaries. No numerical approximation, script assertion, or formal finite-matrix certificate is silently substituted for the complete ordinary topological proof.
