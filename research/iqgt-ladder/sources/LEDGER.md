# IQGT ladder: bounded primary-source evidence ledger

**Lane D7, 2026-12-18.** This is a five-paper, full-text source check for the
hierarchy/layer/non-Abelian/normalization bridge. It is not an exhaustive
novelty search, a Yamagishi search, or a replacement for the mathematical
proofs in the other lanes.

## Reading and status rules

* **REUSED-known** means the statement is in the cited primary source. It is not
  new to this project.
* **PROVED-new (local reconciliation)** means elementary algebra checked here
  from the cited definitions and newly organized in these artifacts. It is not
  a global-priority claim.
* **CONDITIONAL extension / bridge** needs the stated identification of carriers,
  conventions, and hypotheses; it is not a source quotation.
* **COUNTEREXAMPLE / boundary** identifies a statement the sources do not
  license or a source model that falsifies an overextension.
* **OPEN** is residual evidence or mathematics, not a conjecture promoted to a
  theorem.

The five official arXiv bodies were freshly retrieved on 2026-12-18. Exact URLs
and SHA-256 values are in [source_manifest.json](source_manifest.json).
`checks.json` records a PASS for five body hashes, 20 HTML equation groups,
PDF version/formula markers, and an exact sign-control calculation. Relevant
sections were read in context; hashes alone are not treated as source
comprehension or mathematical proof. The earlier ST11 report was used as a
lead, not substituted for these papers.

## 1. Avdoshkin–Popov: three distinct higher-order statements

**Source.** A. Avdoshkin and F. K. Popov, *Beyond the Berry Phase: Extrinsic
Geometry of Quantum States*, [arXiv:2205.15353v1](https://arxiv.org/html/2205.15353v1),
30 May 2022. Read: abstract and §V in full, with the projector setup.

### 1.1 The raw local hierarchy and the rank-three array — REUSED-known

For a parameterized **pure**, nondegenerate state \(P=|\psi\rangle\langle\psi|\),
§V Eq. (30) writes local objects

\[
c_{\alpha_1\dots\alpha_n;\beta_1\dots\beta_m}
 =\operatorname{tr}\!\left[P\,
 (\partial_{\alpha_1}\dots\partial_{\alpha_n}P)\,
 (\partial_{\beta_1}\dots\partial_{\beta_m}P)\right].
\]

Eq. (32) specializes to

\[
Q^{(2)}_{\alpha\beta\gamma}
 =\operatorname{tr}\!\left[P(\partial_\alpha P)
 (\partial_\beta\partial_\gamma P)\right].
\tag{AP-32}
\]

Thus the raw rank-three projector array was already explicit before the current
IQGT construction. Mitscherling–Avdoshkin–Moore later use the same array in
Eq. (27) below. Neither source makes it a new IQGT result.

**Citation repair.** If the intended object is (AP-32), cite **Eq. (32)**, not
 merely Eq. (36). Eq. (36) is the symmetric-\(T\) parametrization below.

### 1.2 Christoffel, symplectic, and symmetric-\(T\) readings — REUSED-known

Eq. (33) decomposes

\[
Q^{(2)}_{\alpha\beta\gamma}
 =\Gamma_{\alpha,\beta\gamma}-\frac{i}{2}\widetilde\Gamma_{\alpha,\beta\gamma}.
\tag{AP-33}
\]

The source identifies the real part with lower-index Christoffel symbols and
says the imaginary part is sensitive to extrinsic geometry. For
**nondegenerate** \(\omega\), it introduces the inverse \(\omega^{\alpha\tau}\),
defines \(\widetilde\Gamma^\alpha_{\beta\gamma}\), and obtains the
symplectic-connection statement Eq. (35). Eq. (36) then parametrizes

\[
\widetilde\Gamma_{\gamma,\alpha\beta}
 =\frac13(\partial_\beta\omega_{\gamma\alpha}
                    +\partial_\alpha\omega_{\gamma\beta})
 +T_{\alpha\beta\gamma},
\tag{AP-36}
\]

with \(T\) fully symmetric. The text explicitly notes that defining \(T\) via
Eq. (36) does **not** itself require nondegenerate \(\omega\); the inverse and
symplectic-connection reading above does.

The same section says \(\widetilde\Gamma\) is generally not determined by
\(g,\omega\), gives an extrinsic example where \(g\) is flat and \(\omega=0\)
while \(T\) varies, and warns that even \(g,\omega,T\) generally do not fix the
map completely. A higher rung therefore adds information; it does not
automatically complete global quantum geometry.

### 1.3 What this does not establish — COUNTEREXAMPLE boundary / CONDITIONAL extension

* \(T\), \(\widetilde\Gamma\), and raw \(Q^{(2)}\) are related but not
  interchangeable labels for one “third tensor.”
* Gauge invariance of a projector trace is not general base-diffeomorphism
  covariance. Eqs. (30)–(32) contain ordinary partial derivatives. The exact
  nonlinear reparametrization counterexample in D4 is therefore a scope test,
  not a contradiction of gauge invariance.
* The source’s Christoffel interpretation does not turn the raw Christoffel-like
  array into a tensor. D4’s correction
  \(Q^{\nabla}_{\alpha;\beta\gamma}
  =Q_{\alpha;\beta\gamma}-\Gamma^\delta_{\beta\gamma}Q_{\alpha\delta}\)
  is a separate tensorial construction and must declare its base connection.
* These §V claims concern a pure-state map to \(\mathbb CP^n\), not a complete
  rank-\(k\) or multi-projector hierarchy.

## 2. Mitscherling–Avdoshkin–Moore: exact calculus and its limits

**Source.** J. Mitscherling, A. Avdoshkin, and J. E. Moore, *Gauge-invariant
projector calculus for quantum state geometry and applications to observables
in crystals*, [arXiv:2412.03637v2](https://arxiv.org/html/2412.03637v2),
22 May 2025. Read §§II.1–II.7 in context.

### 2.1 Raw derivative hierarchy — REUSED-known

Eq. (8) defines an ordinary crystal-momentum derivative. Eq. (15), in the
section on a **single non-degenerate band**, gives

\[
Q_{\alpha;\beta_1\dots\beta_n}
=\operatorname{tr}\!\left[P(\partial_\alpha P)
 (\partial_{\beta_1}\dots\partial_{\beta_n}P)\right],
\tag{MAM-15}
\]

and states reduction of its local invariants to this series in that setting.
The same section explicitly says that degenerate and multi-state structures
are more elaborate and that a comprehensive multi-state description is still
missing. Do not export (MAM-15) as a completed non-Abelian hierarchy.

Eqs. (16)–(19) fix exactly the present IQGT sign convention:

\[
Q_{\alpha\beta}=\operatorname{tr}[P(\partial_\alpha P)(\partial_\beta P)]
=g_{\alpha\beta}-\frac{i}{2}\Omega_{\alpha\beta},
\]

\[
\Omega_{\alpha\beta}
=i\operatorname{tr}\!\left(P[\partial_\alpha P,\partial_\beta P]\right).
\]

Eqs. (27)–(30) give the raw rank-three array and the signed identities

\[
\partial_\alpha g_{\beta\gamma}
=\operatorname{Re}(Q_{\beta;\alpha\gamma}+Q_{\gamma;\alpha\beta}),
\]

\[
\partial_\alpha\Omega_{\beta\gamma}
=-2\operatorname{Im}(Q_{\beta;\alpha\gamma}-Q_{\gamma;\alpha\beta}).
\]

These are **REUSED-known derivative identities**, not new metric- or
curvature-dipole laws. Their use of ordinary derivatives is also why an affine
or connection-corrected coordinate scope is necessary.

### 2.2 Eq. (31) is two-state geometry, not the coordinate repair — COUNTEREXAMPLE to the bridge

Eq. (31) defines

\[
C^{mn}_{\alpha;\beta\gamma}
=\operatorname{tr}\!\left[P_n(\partial_\beta P_m)
 \left((\partial_\alpha\partial_\gamma P_n)
 +(\partial_\alpha P_m)(\partial_\gamma P_n)\right)\right].
\tag{MAM-31}
\]

It has a second derivative **and** a product of three first derivatives. The
following projected “covariant derivative” in Eq. (32) is a band/frame
construction. Neither is the base-Hessian correction
\(\partial_\beta P_\gamma-\Gamma^\delta_{\beta\gamma}P_\delta\). Citing
Eq. (31) as proof of diffeomorphism covariance would change its meaning.

### 2.3 The non-Abelian loss is larger than a traceless-curvature slogan

For rank \(m\), Eq. (42) defines the frame matrix \(\mathcal Q^{ab}\), with

\[
Q_{\alpha\beta}=\operatorname{tr}\mathcal Q_{\alpha\beta}.
\]

Eqs. (43)–(45) separately define

\[
F_{\alpha\beta}=i(\mathcal Q_{\alpha\beta}-\mathcal Q_{\beta\alpha}),
\qquad
G_{\alpha\beta}=\frac12(\mathcal Q_{\alpha\beta}+\mathcal Q_{\beta\alpha}).
\]

The text explicitly states that for \(m>1\), \(A_\alpha\) cannot be recovered
from \(F_{\alpha\beta}\), and cites \(A_\alpha\) together with the matrix \(G\)
as a full characterization of the intrinsic geometry of a **single rank-\(m\)**
projector. Eq. (46) then forms traced products of \(G\), including new scalar
invariants beyond \(g^{(1)}=g\). The commutator sign in its Eq. (44) belongs to
that paper’s connection convention and should not be silently replaced.

Consequences for the present synthesis:

* **REUSED-known:** scalar \(Q\) retains the trace, not the full frame matrix.
* **REUSED-known, previously under-emphasized:** the missing data include the
  symmetric matrix sector \(G\) and other components of \(\mathcal Q\), not
  merely \(\operatorname{tr}F\)-versus-traceless-\(F\). Curvature itself does
  not supply the full frame connection according to the source.
* **CONDITIONAL extension boundary:** the source’s statement about a complete single-rank-\(m\)
  intrinsic description does not contradict its separate warning that general
  multi-state observables are not comprehensively classified. Those are
  different carriers.
* **CONDITIONAL extension:** any IQGT “Stiefel lift” must specify which of
  \(\mathcal Q,F,G,A\) it retains and under which frame convention. Calling the
  whole omission “traceless curvature” is insufficient.

D4’s current independent exact patches already compare \(G_{xy}\) and \(Q_{yy}\)
as well as \(F\); the source check and the computation therefore agree.

## 3. Mera–Mitscherling: moving layers have a signed metric cross term

**Source.** B. Mera and J. Mitscherling, *Nontrivial quantum geometry of
degenerate flat bands*, [arXiv:2205.07900v2](https://arxiv.org/pdf/2205.07900v2),
8 November 2022. Read main Eqs. (1)–(12) and Supplement Appendix D.1–D.2.

### 3.1 Exact statement — REUSED-known

For smooth mutually orthogonal \(P_1,P_2\) and \(P_n=P_1+P_2\), with
\(g=\frac12\operatorname{Tr}(dP\,dP)\) (Eq. (6)), Eqs. (10)–(11) give

\[
g_n=g_1+g_2+\operatorname{Tr}(dP_1\,dP_2).
\tag{MM-11}
\]

Eq. (12) identifies the sign and carrier of the mixed term:

\[
\operatorname{Tr}(dP_1\,dP_2)
=-2\sum_{s,l}\left|\langle u_{2l}|d|u_{1s}\rangle\right|^2.
\tag{MM-12}
\]

It is therefore not a positive “extra layer” to be added to a budget. The
source says the **Abelian** Berry curvature is additive. It does not there claim
that every full non-Abelian curvature matrix is additive.

A sign conversion is mandatory when quoting this beside IQGT. Components of
its \(F^{MM}=\operatorname{Tr}(P\,dP\wedge dP)\) obey

\[
F^{MM}_{xy}=\operatorname{Tr}(P[\partial_xP,\partial_yP]),
\qquad
\Omega^{IQGT}_{xy}=iF^{MM}_{xy}.
\tag{PROVED-new local reconciliation}
\]

Thus its Abelian additivity implies \(\Omega_n=\Omega_1+\Omega_2\) after one
consistent convention is applied; it is not a second curvature definition to
be mixed unsigned with Roy or MAM.

### 3.2 COUNTEREXAMPLE: collapse, and the CONDITIONAL induced-tangent bridge

Supplement D.1 takes \(p=(1+\mathbf n\cdot\boldsymbol\sigma)/2\), \(q=1-p\), so
\(p+q=1\). It finds

\[
g_p=g_q=\frac14d\mathbf n\cdot d\mathbf n,
\qquad g_{p+q}=0.
\]

This is a **COUNTEREXAMPLE / boundary** to own-layer metric additivity and a
clean source model for independent internal flag motion. It does not replace
the IQGT decomposition into induced tangents
\(L_\alpha(A)=P_\alpha AR+RAP_\alpha\). In MM, \(dP_1,dP_2\) genuinely move
with their layers; in the fixed-total induced decomposition, the input tangent
and the induced layer tangents are constructed differently. Identifying the two
without a calculation would be circular.

D2 now supplies the required general separation in its Theorem M:
\(Q_\Pi(V,W)=\sum_\alpha Q_{P_\alpha}(V_\alpha,W_\alpha)-\mathcal I(V,W)\),
where \(\mathcal I\) is the summed internal contribution and
\(\operatorname{Im}\mathcal I=0\). Thus the two-layer MM formula is the known
special case, while induced-row additivity is a different exact identity.
D5’s independent moving-layer control returns \(g_1=g_2=1/4\), mixed trace
\(-1/2\), and total \(0\), with precisely this warning. These are a new D2
proof and exact reproductions of source normalization, not a new claim by this
source lane.

Finally, a constant total projector is sufficient for a constant (hence
topologically trivial) range bundle and zero metric. The converse “trivial
bundle implies constant embedding or zero metric” is false and is not needed
from the source. Bundle triviality, embedding rigidity, and metric degeneracy
remain separate.

## 4. Mera–Ozawa: saturation, immersion, and topology are distinct

**Source.** B. Mera and T. Ozawa, *Kähler geometry and Chern insulators:
Relations between topology and the quantum metric*,
[arXiv:2103.11583v3](https://arxiv.org/pdf/2103.11583v3), 5 July 2021.
Read §II, §III, and Appendix A Propositions 2–3 and their proofs.

### 4.1 Exact pointwise statement — REUSED-known

Appendix A Proposition 3 states, for a two-dimensional base and general rank
in the Grassmannian setting,

\[
\sqrt{\det(g_{ij})}\geq\frac{|\Omega_{12}|}{2},
\]

and characterizes equality at a point by vanishing of one relevant projected
block or complex proportionality of the two blocks. This is the source
counterpart of complex-linear dependence of the HS blocks in the present sharp
saturation proof. Its \(\Omega\) convention agrees with the IQGT convention
\(\Omega=i\operatorname{Tr}(P[\partial_xP,\partial_yP])\).

The proof explicitly separates the non-immersion case, where
\(\det(g_{ij})=\Omega_{12}=0\), from the two-dimensional image case. Hence
zero Gram determinant can give trivial \(0=0\) saturation; saturation alone
does not prove nondegeneracy.

### 4.2 Global/Kähler and two-band statements — REUSED-known

Theorem 1 assumes an **immersion** to convert the appropriate global saturated
case into a Kähler statement. Proposition 1 says that in two-dimensional
two-band models the pointwise inequality is automatically saturated, because
the complement has rank one. Theorem 3 says such a model must have a point with
\(\det g=0\): the map from the two-torus to \(\mathbb CP^1\) cannot be an
immersion.

These are decisive source guards against two shortcuts:

* automatic saturation is not a Kähler/immersion theorem;
* \(\det g=0\) is a differential/immersion statement, not by itself an energy
  gap closing, a divergent spectrum, or a Chern jump.

**COUNTEREXAMPLE now supplied by D2:** its smooth radial map
\(\gamma(z)=z(5-\tfrac{10}{3}|z|^2+|z|^4)\) has eigenvalue gap \(2\),
\(\det g=0\) on the entire interior circle \(|z|=1\), and nonzero Chern
integral \(C_s=-s\). This makes the source-level distinction concrete. The
remaining audit task is independent replay of D2’s degree, smoothness, gap,
and Chern calculations, not construction of another example.

## 5. Roy: the determinant bound is earlier, and its sign is blind

**Source.** R. Roy, *Band geometry of fractional topological insulators*,
[arXiv:1208.2055v1](https://arxiv.org/pdf/1208.2055v1), 9 August 2012.
Read Eqs. (1)–(15) and their hypotheses.

For a **single band** \(\alpha\) in two momentum dimensions, Eq. (12) states

\[
\det(g^\alpha)\geq \frac{|B^\alpha|^2}{4}.
\tag{Roy-12}
\]

Roy obtains this after transformations with \(\det t=1\), and separately uses
uniformity/constant-curvature assumptions for the later \(W_\infty\) algebra.
Neither the later algebra nor those uniformity assumptions is a consequence of
the pointwise determinant inequality alone. Mera–Ozawa’s Proposition 3 is the
more general and more precise saturation reference.

Roy’s Eq. (1) uses \(B=-i(A-A^*)\), with
\(A=\langle\partial_xu|\partial_yu\rangle\). For normalized rank-one states,
\(A-Q\) is real, so **PROVED-new local reconciliation** gives

\[
B^{Roy}=2\operatorname{Im}Q=-\Omega^{IQGT}.
\]

Therefore Roy-12 is exactly \(\det g\geq\Omega^2/4\) in magnitude, but it does
not calibrate orientation. The exact runnable control uses
\(u=(1,x+iy)/\sqrt{1+x^2+y^2}\) at the origin and obtains

\[
Q_{xy}=i,\qquad \Omega^{IQGT}_{xy}=-2,\qquad B^{Roy}=2,
\qquad \det g=1=B^2/4.
\]

This is a **COUNTEREXAMPLE to unsigned citation matching**, not a new physical
model. The source-specific sign must be restored before comparing Chern maps.

## 6. What the five geometry papers do not supply for the moment ladder

A bounded text scan found no `pairSum`, `oscillator strength`, or
`spectral moment` notation in these five bodies. This is not a literature-wide
absence claim: equivalent moment formulas can exist under other names, and
atomic sum rules are outside the subject of these papers. It only means that
**these are not the citations for the present \(S(k)\) convention**.

After reading D3’s current artifacts, the compatible and properly sourced
moment statement is

\[
f_m=2\Delta_m|\langle m|D|0\rangle|^2,
\qquad S(k)=\sum_mf_m\Delta_m^k,
\qquad M(p)=\sum_m|a_m|^2\Delta_m^p,
\]

\[
S(k)=2M(k+1),\qquad S(-3)=2M(-2),
\]

for a nondegenerate selected state, positive active gaps, matched polarization,
and complete finite/integrable excited resolution. D3 supplies the primary
atomic reference and source ledger in [../moments/SOURCES.md](../moments/SOURCES.md)
and the proof/countertests in [../moments/LADDER.md](../moments/LADDER.md).
This lane did not independently re-read that atomic review and labels its
contents **D3-source-reported**, not a second D7 verification. D8 has separately
checked the original PDF locators and warns that the newer arXiv HTML uses
different automatic equation numbers; the PDF and HTML numbers must not be
mixed.

There is no citation path from Roy/Mera–Ozawa/Kähler saturation to an
oscillator-moment identity, no path from negative spectral moments to a base
time coordinate, and no source-supported entropy claim in this lane.

## 7. Claim-level synthesis for the integrated paper

| Claim | Status after source check |
|---|---|
| Raw second-derivative rank-three array and derivative identities | **REUSED-known:** AP-32; MAM-15,27–30 |
| Fully symmetric extrinsic \(T\) / symplectic connection | **REUSED-known:** AP-33–36, with nondegenerate-\(\omega\) scope for the inverse construction |
| Raw rank-three array is generally diffeomorphism covariant | **COUNTEREXAMPLE / false without repair:** D4’s exact coordinate test; sources do not remove the Hessian term |
| MAM Eq. 31 supplies that coordinate repair | **COUNTEREXAMPLE to the citation bridge:** it is two-state geometry with a three-first-derivative term |
| Own-layer metric is additive | **COUNTEREXAMPLE:** MM-11–12 and Supplement D.1 |
| Abelian traced curvature is additive for the same orthogonal split | **REUSED-known:** MM, with \(\Omega=iF^{MM}\) normalization |
| Scalar Q contains complete rank-\(m\) geometry | **COUNTEREXAMPLE / source denial:** MAM-42–46; retain matrix \(G,F\), and possibly \(A\), not just traceless \(F\) |
| Saturation implies immersion/Kähler structure | **COUNTEREXAMPLE to the implication:** immersion is separate in Mera–Ozawa Theorem 1 |
| Every 2D two-band model is pointwise saturated | **REUSED-known:** Mera–Ozawa Proposition 1 |
| Gram degeneracy is automatically a gap closing or Chern jump | **COUNTEREXAMPLE to a universal rule:** Mera–Ozawa Theorem 3 makes the categories explicitly different |
| Roy’s \(B\) has the same sign as IQGT \(\Omega\) | **COUNTEREXAMPLE to unsigned identification:** \(B=-\Omega\) in the matched rank-one convention |
| \(S(k)=2M(k+1)\), including \(k=-3\) | **REUSED-known / algebraically proved in D3**, not supplied by the five geometry papers |

The genuine source-lane delta is therefore **citation precision plus missing
scope**, not a new hierarchy: Eq. 32 versus Eq. 36 in Avdoshkin–Popov; Eq. 31
versus base-Hessian correction in MAM; the matrix \(G,A\) warning in the
non-Abelian sector; the signed MM cross term; and Roy’s opposite signed
curvature convention.

## 8. Decisive next tests and remaining holes

1. **Higher order (D4/D8).** D4 now has PASS controls for the raw Hessian
   term, connection correction, and unequal matrix-data patches. Independently
   replay those equations and \(\mathcal Q,F,G,Q_{yy}\). A complete non-Abelian
   flag hierarchy remains OPEN; MAM-31 is not its coordinate repair.
2. **Layers/walls (D2/D5).** Independently replay D2 Theorem M’s block pairing
   and its radial map: check \(f'(1)=0\), gap \(2\), degree one, and \(C_s=-s\)
   on the non-immersion circle. D2/D5 already supply these constructions; the
   remaining test is independent reconciliation, and the non-Abelian flag
   connection lift remains OPEN.
3. **Signs (D1/D6/D8).** Use one calibrated rank-one path and assert
   \(B^{Roy}+\Omega^{IQGT}=0\) and \(\Omega^{IQGT}-iF^{MM}=0\). Absolute-value
   tests cannot catch either sign error.
4. **Moments (D3/D8).** Test the index shift with a two-gap exact spectrum,
   independently check the primary atomic normalization, and require an
   integrability/gap-floor statement for every negative moment. Do not infer
   curvature from scalar \(S(k)\), as D3’s exact blind-pair control shows.
5. **Evidence holes.** This lane did not perform an exhaustive first-inventor
   search, did not newly verify mixed Bures/Uhlmann literature, and did not
   independently rebuild any archived Lean snapshot. It has no Lean theorem,
   no bath/entropy theorem, and no claim of whole-GR or chemical/time scope.

## Reproduction

From the project root, with the fetched bodies in the member cache:

```bash
python3 research/iqgt-ladder/sources/verify_sources.py \
  --source-dir .ultramath/smxt2jomq/m7/.scratch/sources \
  > research/iqgt-ladder/sources/checks.json
```

Observed status: exit 0; `checks.json` has `"status": "PASS"`. Environment:
Python 3.12.14, BeautifulSoup 4.15.0, SymPy 1.14.0. Body retrieval used
read-only `curl -L --fail` against the exact URLs in the manifest, followed by
`pdftotext -layout` for the three PDFs. The cached primary texts are scratch
inputs, not newly claimed project publications; the manifest hashes pin the
exact versions used here.
