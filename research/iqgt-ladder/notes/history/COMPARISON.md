# IQGT and the ladder beside Einstein: a separated-carrier comparison

**Lane D6, 2026-12-18.** This is a source-anchored synthesis, not a priority claim,
a new theory of spacetime, or a claim that Einstein anticipated quantum geometry.
The controlling mathematical anchor is the corrected layered proposition (local
SHA-256 `b02e1b94…99abe0`). The legacy comparison memo is revised here where the
now-current Palomar report supersedes its then-pending status. Exact source paths,
hashes, access limits, and the dated revision ledger accompany this note.

## 0. Verdict and evidence vocabulary

The defensible renewal begins with four different data slots:

1. a base space $X$ of control parameters, possibly including a time coordinate;
2. a spectral Hamiltonian and a map $\gamma:X\to\operatorname{Gr}(k,\mathcal H)$;
3. the intrinsic quantum geometry on the Grassmannian; and
4. a separate physical evolution/open-system model.

Neither the ladder index nor the word “intrinsic” identifies these slots. The
historical comparison is useful only when it preserves that distinction.

Labels used here follow the requested standard:

- **PROVED-new:** derived from definitions in this lane, but elementary and with
  no assertion of worldwide mathematical novelty;
- **REUSED-known:** already established in the supplied corrected artifacts or
  checked literature, and deliberately not re-proved as a new result;
- **CONDITIONAL:** true only after stated domain/support/model hypotheses;
- **COUNTEREXAMPLE:** a concrete falsification of a proposed inference;
- **OPEN:** a residual mathematical, empirical, source, or priority question.

No new Lean development is claimed here. Formal Palomar statements below are
**source-reported by its current accepted report**, not independently rebuilt by
this lane. The exact script in this directory is symbolic falsification support,
not a formal proof.

## 1. The original separation is a mathematical design rule

Take an orthogonal projector $\Pi$ of rank $k$, put $R=1-\Pi$, and define
$$
Q_\Pi(A,B)=\operatorname{Tr}(\Pi A^\dagger B),\qquad S_A=RA\Pi .
$$
On real Grassmannian tangents,
$$
V=V^\dagger,\qquad \Pi V\Pi=RVR=0,
$$
and
$$
Q_\Pi(A,B)=\langle S_A,S_B\rangle_{\rm HS},\qquad
Q_\Pi=g_\Pi-\frac{i}{2}\Omega_\Pi,
$$
with
$$
g_\Pi(V,W)=\frac12\operatorname{Tr}(VW),\qquad
\Omega_\Pi(V,W)=i\operatorname{Tr}(\Pi[V,W])=-2\operatorname{Im}Q_\Pi(V,W).
$$
These conventions are **REUSED-known** from the corrected proposition. For
nonzero real $V$, a saturating partner is self-adjoint, of the form
$W=aV+bJ_\Pi V$ with $J_\Pi V=i[\Pi,V]$, not the non-Hermitian literal $iV$.
For $V=0$, the inequality is instead the trivial $0=0$ identity for every real
$W$, so $W$ need not have that form or vanish. Also $F_Q=4g_\Pi/k$ only in the
stated rank-$k$ normalization.

A pullback is a second step:
$$
\gamma:X\to\operatorname{Gr}(k,\mathcal H),\qquad
Q_X=\gamma^*Q_\Pi .
$$
The target object is independent of any chosen eigenframe or base coordinates.
This does **not** say $X=\operatorname{Gr}(k,\mathcal H)$, does not make a base
time direction into a Hilbert-space tangent, and does not supply a curve
$t\mapsto\gamma(t)$. The user's stated intention not to make space and time one
object therefore survives the move to an intrinsic carrier. It is a user-stated
design requirement, not a quotation we located in Einstein or IQGT v7.

The same separation is essential in general relativity: a metric on a manifold
is not a Grassmannian metric, a coordinate chart is not an eigenframe, and a
Lorentz boost is not a unitary change of spectral frame.

## 2. PROVED-new synthesis / COUNTEREXAMPLE: equal QGT, unequal ladder and time law

### 2.1 Energy scaling leaves the whole projector geometry fixed

For $c>0$ and real $q$, consider
$$
H_c(q)=\frac c2(q\sigma_x+\sigma_z),\qquad r(q)=\sqrt{q^2+1}.
$$
Its eigenvalues are $\pm cr/2$, so its selected-to-complement gap is
$$\Delta_c(q)=cr(q).$$
The lower spectral projector and its derivative are
$$
\Pi(q)=\frac12\left(I-\frac{q\sigma_x+\sigma_z}{r(q)}\right),
\qquad
V(q)=\partial_q\Pi(q)
=-\frac{\sigma_x-q\sigma_z}{2r(q)^3}.
$$
Both are independent of $c$. Consequently $Q_\Pi$, $g_\Pi$, $\Omega_\Pi$,
all their layer decompositions, all higher projector arrays, and every Chern
class computed from $\Pi$ are independent of $c$. At $q=1$,
$$
V(1)=-\frac{\sigma_x-\sigma_z}{4\sqrt2},\qquad
Q_\Pi(V,V)=g_\Pi(V,V)=\frac1{16},\qquad \Delta_c(1)=c\sqrt2 .
$$

Now use the existing definitions on finite support, with fixed real amplitudes
$a_i$ and positive gaps $\Delta_i>0$:
$$
\operatorname{pairSum}(p)=\sum_i a_i^2\Delta_i^p,
\qquad S(k)=2\operatorname{pairSum}(k+1).
$$
Scaling every gap by $c$ while holding the $a_i$ fixed gives, for every real $p$,
$$
\operatorname{pairSum}_c(p)=c^p\operatorname{pairSum}_1(p),
\qquad S_c(k)=c^{k+1}S_1(k).
$$
In particular,
$$S_c(-3)=2\operatorname{pairSum}_c(-2)
=c^{-2}S_1(-3).$$
The unitary transition frequency associated with the gap likewise changes by
$c$. Thus identical intrinsic QGT data coexist with different spectral moments
and different Hamiltonian phases at a fixed elapsed base time. Holding the
amplitudes fixed is an explicit model assumption; whether a particular atom or
instrument realizes that assumption is not inferred from the algebra.

This proves the non-implication
$$
\boxed{\text{projector QGT}\;\not\Rightarrow\;
\text{a unique spectral ladder, temporal phase, or chemical response law}.}
$$
It is a **COUNTEREXAMPLE** to any proposed universal completion of IQGT by its
spectral gaps alone, not a counterexample to the known spectral formulas for
eigenvector derivatives. The derivation is **PROVED-new** only in the modest
sense of being a new explicit witness assembled for this synthesis.

### 2.2 Time reparametrization is also outside the target object

Let $q=\lambda t$ with $\lambda>0$. The target $Q_\Pi$ is unchanged, while
$$
\partial_t\Pi=\lambda V,\qquad
(\gamma^*g_\Pi)_{tt}=\lambda^2(\gamma^*g_\Pi)_{qq}.
$$
At $q=1$ the last value is $\lambda^2/16$. The intrinsic target therefore does
not choose physical time, drive speed, or protocol duration. Those belong to the
base path and its physical interpretation.

Finally, if $\rho(t)=U(t)\rho_0U(t)^\dagger$ is unitary, its spectrum and von
Neumann entropy are constant. Moving an eigenprojector by itself supplies no
irreversible entropy production. This preserves the actual IQGT revision: the
broad v1/v2 implication was withdrawn in v3; v4–v7 use an explicit Gibbs target,
bath lag, populations, and leading slow-driving conditions. No intrinsic bath is
added here.

**Artifact.** `check_separation.py` verifies the spectral equations,
idempotence/rank, the tangent identity $\Pi V+V\Pi=V$, $Q=g=1/16$ at $q=1$,
the moment scaling for $p=-3,-2,-1,0,1,2$, $S(-3)=2\operatorname{pairSum}(-2)$,
and the $\lambda^2$ time scaling using exact SymPy algebra. Its final run exited
0. This independently tests the displayed arithmetic; it does not prove the
historical or physical claims.

## 3. What the Einstein sources actually support

### 3.1 1905: operational coordinates and transformations, not yet Minkowski geometry

Einstein's *Zur Elektrodynamik bewegter Körper* was received 30 June 1905. In
§§1–5 it defines synchronization operationally, uses coordinates and clocks,
derives the Lorentz transformation, and checks a spherical light wave:
$$x^2+y^2+z^2=V^2t^2\quad\Longrightarrow\quad
\xi^2+\eta^2+\zeta^2=V^2\tau^2.$$
The original uses $V$ for light speed; the Fourmilab English edition changes it
to $c$ and documents other editorial corrections. The full bilinear Minkowski
invariant now compiled in E1 is a **modern strengthening**, not a verbatim 1905
source claim. This is **REUSED-known/source attribution**, not an assertion
that Einstein had no relativistic physics before Minkowski.

The accepted primary audit also preserves a concrete edition warning: original
facsimile p.906 has cosine in the outer denominator of the general speed formula;
the proofread Wikisource transcription has sine. The exact counterexample at
$v=w=V/2$, $\alpha=\pi/2$ distinguishes the formulas. No vector/fraction glyph
has been guessed from OCR here.

### 3.2 Minkowski 1908/1909: the explicit four-dimensional indefinite geometry

Minkowski's Cologne lecture was delivered in 1908; the checked source is the
1909 Teubner separate offprint. It introduces world points/world lines, the
indefinite expression
$$c^2t^2-x^2-y^2-z^2,$$
the group $G_c$ preserving it (including translations), proper time, and related
orthogonality relations. Minkowski explicitly credits Einstein with treating
$t$ and $t'$ on an equal footing. His opening also expressly declines the dogma
that space and time have independent meanings. The user's IQGT design requirement
is therefore not Minkowski's move repeated in new notation: it deliberately keeps
a projective carrier and time-bearing controls apart. It is historically wrong to
compress the sequence into “Einstein's 1905 paper already published Minkowski's
complete spacetime geometry.” This does not diminish Einstein's prior operational
and transformation results; it assigns the later mathematical carrier accurately.

### 3.3 1913–1916: tensor apparatus, revised hypotheses, and a new physical carrier

- **1913 Entwurf, REUSED-known/source attribution.** Grossmann presents the
  Riemann rank-four tensor and a rank-two candidate, but the work explicitly
  leaves the required generally covariant second-order gravitational problem
  unresolved. It is not the finished Einstein field equation.
- **November 1915, learned by revision.** The papers change coordinate and
  matter hypotheses. The 18 November intermediate perihelion expansion has a
  missing factor $1/2$: the literal displays imply $5/4$, while the corrected
  expansion gives the printed $3/4$. The 25 November source form no longer needs
  the prior trace-free-matter hypothesis. These corrections must not be rewritten
  as a linear march of certainty.
- **1916 Foundation, REUSED-known/source attribution.** Section 4 uses local
  $$ds^2=-dX_1^2-dX_2^2-dX_3^2+dX_4^2,$$
  obtains $ds^2=g_{\sigma\tau}dx_\sigma dx_\tau$, and treats ten symmetric
  functions $g_{\mu\nu}$ as describing both the gravitational field and the
  metrical properties of the four-dimensional domain. Einstein's introduction
  explicitly credits Minkowski with recognizing the formal equivalence of the
  spatial and time coordinates. Section 8 supplies an inverse through
  $g_{\mu\sigma}g^{\nu\sigma}=\delta_\mu^\nu$ and imposes finite negative $g$ in
  its domain. Equation (53) is source-normalized under $\sqrt{-g}=1$, not the
  modern trace-reversed display; exact 1916 (69) has
  $\varkappa=8\pi K/c^2$ in its units, not an automatic $8\pi G/c^4$ substitution.
  The German §6 statement that symmetric tensors of rank above four do not exist
  is false; the English comparison says antisymmetric. This is another reason
  not to treat a famous source as infallible or an OCR token as authoritative.

The real historical comparison to IQGT is consequently about **changing the
carrier and then repairing the hypotheses**. It is not “Berry curvature equals
Riemann curvature,” “Chern class equals Einstein tensor,” or “IQGT replaces GR.”

## 4. Precise structural comparison—and where each bridge stops

| Issue | IQGT/ladder side | Einstein/Palomar side | Legitimate comparison and stopping point |
|---|---|---|---|
| Intrinsic carrier | $Q_\Pi$ on $\operatorname{Gr}(k,\mathcal H)$, with real off-diagonal tangent blocks and positive HS form on the orthogonal real tangent. | A nondegenerate Lorentzian metric on a four-dimensional manifold; Palomar handles finite/local component data, not a completed smooth-manifold GR formalization. | Object before basis/chart is a reusable discipline. The carriers, signatures, and tangent spaces are different. |
| Coordinates and scale | $\gamma^*Q_\Pi$ is a pullback; rank loss can be only an immersion failure. Gap units enter spectral moments separately. | E1's normalized boosts use $(+---)$, while the 1916/GR fixtures use $(-,-,-,+)$ with time fourth in the source, zero-based index 3 in Lean. | Signed conventions and units must be declared. Similar notation cannot identify $(+---)$ with $(-,-,-,+)$ or QGT's imaginary sign with Lorentz signature. |
| Higher derivatives | Ordinary second derivatives of $P$ need affine coordinates or a base-connection correction to be diffeomorphism covariant. | Covariant extension uses connection/inverse data; E8 makes metric, inverse, symmetry and derivative hypotheses explicit. | Both warn that “has indices” is not a transformation proof. Their connections and physical meanings are not identified. |
| Conservation | On a closed oriented surface, for a smooth finite-rank orthogonal projector bundle, $C=(2\pi)^{-1}\int\Omega=c_1(\operatorname{Ran}\Pi)$ is constant inside smooth continuation. | The modern target $\nabla^\mu(R_{\mu\nu}-\tfrac12Rg_{\mu\nu})=0$ is a local differential identity. Current E10 supplies differential-Bianchi/inverse inputs and proves conditional component conservation. | A global integer and a local divergence identity are different. No Chern–Bianchi equivalence and no entropy consequence follows. |
| Continuation walls | Gap loss can terminate Riesz smoothness but need not force a Chern jump. $\det g=0$ can be only Gram/immersion degeneracy. Layer Chern charges can exchange while their sum stays fixed. | Metric/inverse and differentiability domains are explicit; source/finite fixtures do not prove global singularity or geodesic completeness assertions. | Test the actual failed hypothesis. Neither Gram degeneracy nor determinant language supplies a universal topological wall force. |
| Inverse/domain hypotheses | A uniform selected gap is sufficient, not necessary, for smooth spectral continuation. Oblique projectors need a repaired inner product or orthogonal range geometry. | Inverse $g,h$, symmetry, derivative data, $\det g\ne0$ and, in the 1916 source, finite negative determinant have separate roles. | Nondegeneracy is not positivity. Obliquity is not a Chern wall; an indefinite signature is not automatically singular. |
| Information retained | The scalar QGT sees $\operatorname{tr}F$, not the traceless non-Abelian frame curvature. Spectral gaps and base time carry additional data. | Contractions and component models retain only the information supplied to them; the current architecture does not generate full smooth geometry by integration. | “Intrinsic” never means “complete.” Lost frame, energy, and global analytic data must be restored independently. |
| Time and irreversibility | Unitary projector motion is a base protocol. Entropy statements require the repaired explicit bath and slow-driving conditions. | Geodesic time/reparametrization, field equations, and matter models have their own assumptions; Bianchi is not an entropy law. | No QGT geodesic=spacetime geodesic identification and no Fisher/Bianchi-to-entropy implication. |

## 5. What the earlier tensor hunts actually contribute

### 5.1 Higher-order geometry: a real continuation, but not a blank prior-art space

**REUSED-known.** Avdoshkin–Popov 2205.15353v1 §V/Eq.32 already gives the
ordinary rank-three array
$$Q^{(2)}_{\alpha\beta\gamma}
=\operatorname{Tr}[P(\partial_\alpha P)
(\partial_\beta\partial_\gamma P)].$$
Mitscherling–Avdoshkin–Moore 2412.03637v2, Eq. (15), for a single nondegenerate
band, gives the hierarchy
$$Q_{\alpha;\beta_1\cdots\beta_n}
=\operatorname{Tr}[P(\partial_\alpha P)
(\partial_{\beta_1}\cdots\partial_{\beta_n}P)],$$
with rank-two QGT in Eqs. (16)–(17), rank three in Eq. (27), and derivative
relations in Eqs. (29)–(30). Its Eq.31 is a two-state construction containing
both a second derivative and a product of three first derivatives, **not** the
base-coordinate Hessian repair below. The source expressly does not present the
raw hierarchy as a completed general multi-state description.

Avdoshkin–Popov Eq.36 is a different fully symmetric-$T$ parametrization of the
symplectic/extrinsic geometry; it is not a second citation for the raw array.
The inverse/symplectic-connection reading requires nondegenerate $\omega$, while
using Eq.36 to define $T$ does not itself impose that inverse. None of this is a
new invention of the renewal.

**COUNTEREXAMPLE (reused, not newly claimed).** For
$$P(x)=\frac1{1+x^2}\begin{pmatrix}1&x\\x&x^2\end{pmatrix},
\qquad C=\operatorname{Tr}(PP_{(1)}P_{(2)}),$$
$C=0$ at $x=0$, but under $x=y+ay^2$ it becomes $2a$ at $y=0$ even though the
first Jacobian is 1. Ordinary second derivatives therefore do not produce a
general covariant rank-three tensor. Affine coordinates restrict the allowable
changes; alternatively,
$$
C^\nabla_{\alpha;\beta\gamma}
=\operatorname{Tr}\!\left[P(\partial_\alpha P)
(\partial_\beta P_\gamma-\Gamma^\delta_{\beta\gamma}P_\delta)\right]
$$
uses a chosen base connection and transforms as a $(0,3)$ tensor. This is the
most concrete bridge to 1916's tensor discipline, but it is a bridge of method,
not an identification of $\Gamma$ with Berry or Einstein curvature.

### 5.2 Non-Abelian and mixed-state extensions: information and support boundaries

**REUSED-known / COUNTEREXAMPLE.** The frame matrix
$$Q^{\rm cov}_{xy}=U_x^\dagger(I-P)U_y$$
contains information absent from its scalar trace. The checked local
$\mathbb C^4$ example in ST11 has $\operatorname{tr}F_{xy}=0$ but
$F_{xy}\ne0$, with $\operatorname{tr}(F_{xy}^2)=2$. Hence trace zero cannot be
read as non-Abelian flatness. D7's full-text check of MAM Eqs.42–46 sharpens the
boundary: the source separately defines matrix $F$ and symmetric matrix $G$, and
says the full connection $A_\alpha$ generally cannot be recovered from $F$ for
rank $m>1$. The missing information is therefore not adequately described by the
slogan “only traceless curvature”: matrix metric/frame data and possibly $A$ must
also be specified. The proper Stiefel/frame lift remains an OPEN part of the
program, not something solved by adding layer identities.

**CONDITIONAL / REUSED-known.** Full-rank SLD/Bures formulas require the SLD
equation, eigenvalue support and allowed-tangent restrictions. Hou 2305.07597v4
Eq.41—not Eq.42—is the Bures pair sum. The mean-Uhlmann curvature in the SLD
imaginary part is distinct from Hou's separately defined Uhlmann form (Eq.77 in
the cited scope). A constant-rank formula cannot be pushed silently across rank
changes. This literature is not made retroactively present in the earlier UPG
file by calling it an extension now.

### 5.3 Layers and moments: do not confuse decomposition with addition of all metrics

The corrected layer identity uses **induced** tangents
$$L_\alpha(A)=P_\alpha AR+RAP_\alpha,$$
not the identically vanishing compressed tangents $P_\alpha AP_\alpha$.
Additivity of the total $Q$ across these induced tangents is **REUSED-known**.
For moving own-layer projectors, however, Mera–Mitscherling v2 Eqs.10–12 has
$$g_n=g_1+g_2+\operatorname{Tr}(dP_1dP_2),$$
with the mixed term explicitly negative,
$$\operatorname{Tr}(dP_1dP_2)
=-2\sum_{s,l}|\langle u_{2l}|du_{1s}\rangle|^2,$$
and additive **Abelian** traced curvature after a consistent sign convention. It
is not a positive extra metric budget or an assertion of arbitrary non-Abelian
additivity. Total/layer Chern additivity belongs to the actual bundle and its
continuation class; per-layer slack is not automatically total slack. A current
audit witness makes the last point exact: two induced layers separately saturate
with aligned signs $(2,2)$ and $(4,4)$, but unequal $J$-ratios give total
$(g_{VV},g_{WW},g_{VW},\Omega,\det G)=(2,5,0,6,10)$, hence
$6<2\sqrt{10}$. The residual is Minkowski deficit, not curvature cancellation.
This is a recomputed **COUNTEREXAMPLE**, not a new layer-addition theorem.

After reading D2's full proof, a further distinction is required for actual moving
layers. Each layer jet splits as $V_\alpha=E_\alpha+I_\alpha$ into an external
induced part and an internal flag part, with $\sum I_\alpha=0$. Then
$$Q_\Pi=\sum_\alpha Q_{P_\alpha}^{\rm own}-\mathcal I,
\qquad \operatorname{Im}\mathcal I=0.$$
Internal motion therefore has metric cost but its total signed Berry curvature
cancels. D2's exact examples give both $0=B_\Pi<B_{\rm own}=1$ and
$0=B_{\rm own}<B_\Pi=4$, so there is no universal ordering of total and actual
own-layer scalar bounds (**PROVED-new/defect theorem and COUNTEREXAMPLES there**).
This is separate from the induced-row bound and from D8's unequal-$J$ example.

D2 also supplies the clean wall countertest missing from the older memo. On the
sphere take $f(r)=r^5-10r^3/3+5r$, whose derivative $5(r^2-1)^2$ vanishes only at
$r=1$. The associated degree-one projector map has fixed eigenvalue gap 2,
$$g_{rr}=\frac{f'^2}{(1+f^2)^2},\qquad
\Omega^s_{r\phi}=-\frac{2sff'}{(1+f^2)^2}.$$
At $r=1$, $g=\operatorname{diag}(0,576/5329)$ and $\Omega^s_{r\phi}=0$, yet
$C_s=-s$ by direct integration. So an entire interior Gram-null circle with zero
local curvature density is not a bundle wall and does not erase the global charge.
The contrasting translated-monopole chambers, where selected smooth projectors
actually fail at the gap closing, remain the correct topological-wall example.

The pairSum identities and
$$\operatorname{pairSum}(p)^2\le
\operatorname{pairSum}(p-1)\operatorname{pairSum}(p+1)$$
are existing material to reuse. D3's current fixed-polarization atomic-unit
convention is $f_m=2\Delta_m|a_m|^2$ and $S(k)=\sum_mf_m\Delta_m^k$, so
$S(k)=2\operatorname{pairSum}(k+1)$ exactly when $a_m$ is the same dipole matrix
element; degenerate angular averaging needs its own normalization. The full PDF
Mitroy–Safronova–Clark review already gives $S(-q)$, the subgap even expansion
and $\beta_0=S(-3)/2$ (original PDF Eqs.26,27,33), so the ladder and the $S(-3)$
specialization are not new theorems. Current automatically generated arXiv HTML
renumbers these formulas; its numbers must not be mixed with the original PDF's.

The earlier Lean/library snapshot remains reported-only until independently
rebuilt. After reading D3, two further distinctions are compatible with §2 here:
its effective-gap staircase $\rho_k=S(k+1)/S(k)$ has variance increments and
extreme-gap limits (**PROVED-new organization there**, not time dynamics), and its
three-level blind pair has identical scalar moments for every polarization but
$\Omega=-4$ in one model and $0$ in the other. Complete scalar moment data thus
do not determine curvature or its sign. D7's calibrated rank-one path likewise
gives $B^{\rm Roy}=-\Omega^{\rm IQGT}$ (numerically $2$ versus $-2$), another
signed check that absolute values miss.

No all-$\chi$ response bound or universal chemistry/time law is inferred.
Section 2 shows why gaps add physical information beyond QGT; D3 shows why even
that whole scalar ladder still does not determine holonomy/curvature. These are
complementary, not competing, separations.

### 5.4 Yamagishi: retain the method baseline, stop the repeated search

The completed corpus integration supplies two B-method algebraic anchors and two
method checklists. It supplies no IQGT/ladder monograph and no global
no-prior-art certificate; 44 records remain unread with documented access limits.
Repeating that campaign would not resolve the remaining non-Abelian,
moment-domain, empirical, or analytic-GR questions.

## 6. Current Palomar status replaces the old memo's pending status

The current accepted `research/palomar-einstein/REPORT.md` records 78 fresh
explicit Lean roots, 546 covered registered axiom-print declarations, 16 passing
mathematical Python controls, and an artifact-free cold gate with exit 0. The
permitted axioms are only `{propext, Classical.choice, Quot.sound}`. The
coordinator-supplied history for this task also records 13 accepted member
submissions plus coordinator recovery; E10's own report carefully says that the
original member did not submit and that recovery is not a fabricated acceptance
of that member. These are integration receipts, not a count of new physical
theorems.

The same report and lane reports impose the decisive limits:

- no complete smooth-metric $C^2/C^3$ atlas, general covariant differentiation,
  global curvature extraction, normal-coordinate existence, or analytic second
  Bianchi theorem;
- E10 consumes explicit differential-Bianchi/inverse/Leibniz data, does not derive
  source (55), and needs $\kappa\ne0$ for conditional matter conservation;
- E11's conserved squared speed has explicit derivative, inverse, symmetry and
  affine-residual hypotheses, not general $\int ds$ stationarity, non-null/null
  branch theory, weak-field asymptotics, or a physical free-particle proof;
- E8 supplies finite/genuine local-calculus coefficient results, not a Lean smooth
  manifold API; its 1916 flat convention is $(-,-,-,+)$, distinct from E1 $(+---)$;
- the 1915 German p.786 facsimile, PG #5001 first-print equivalence, and PG #30155
  omitted Appendix V remain explicit access holes.

Thus the new comparison no longer says “Einstein integration pending,” but it
also does not say “GR completed.” The build status and the historical/analytic
coverage are separate evidence layers.

## 7. Claim-level outcome and decisive next tests

### What is formally proved

- **By this lane:** no Lean theorem. Section 2 gives an exact elementary algebraic
  proof and a passing symbolic check of a new separation counterexample.
- **Source-reported existing formal work:** the current Palomar finite/local
  modules and their cold receipts summarized above. Their declaration/hashes are
  not treated as proof of physical scope or source fidelity; this lane did not
  rerun the cold gate or earlier pairSum Lean artifacts. Separately, D1's
  `Residual.lean` proves the abstract real-inner-product residual identity and
  all-case bound/equality criteria; D8 independently cold-copied and elaborated
  its hash `4332ab20…dacad6` with Lean 4.35.0 and only the three permitted axioms.
  The matrix/Frobenius/$J_\Pi$ bridge, trace/layer identities, Fisher
  normalization and Chern theory are explicitly **not** formalized by that file.

### What is established/source-reported literature

- QGT/layer/wall conventions and counterexamples in the corrected proposition;
- the 1905/Minkowski/1913/1915/1916 source attributions in §3, with the edition
  limitations recorded in `SOURCES.md`;
- the higher-order hierarchy, matrix/non-Abelian and Bures/Uhlmann comparators,
  induced-layer formulas, pairSum identities, and Yamagishi's bounded B-method
  baseline summarized in §5.

### What remains conjecture or speculation

- any chemical interpretation of the ladder beyond stated spectral support,
  normalization, and independent data;
- a universal time, entropy, or topological-wall law from the intrinsic tensor;
- a completed non-Abelian/Stiefel extension, an intrinsic bath, an unrestricted
  all-$\chi$ bound, and the full analytic/corpus remainder listed by Palomar;
- any global novelty/priority verdict. Section 2 is only an elementary new
  synthesis witness, not evidence that no one previously used energy scaling.

### Exact next tests

1. **Definition reconciliation.** This lane has now read D1's core report/Lean
   scope, D2's full layer/wall proof, D3's moment proof/source files, D4's
   computation receipt, D5's exact-model report, D7's primary ledger, and D8's
   independent counterexamples before making the compatibility statements above.
   Their definitions match §2 where stated. D4's final prose remains to be read;
   D8's final independent claim-level adjudication remains the controlling audit.
2. **Independent separation check.** From the project root run
   `python3 research/iqgt-ladder/notes/history/check_separation.py` and compare
   with `separation-check.json`. A decisive failure would be any residual in the
   spectral equations, $Q\ne1/16$, a moment ratio other than $c^p$, or a time
   component other than $\lambda^2/16$.
3. **Physical realization test.** To claim experimental meaning for the scaling
   family, independently derive whether the candidate system's $a_i$ remain fixed
   under the proposed control. If they vary, replace the simple $c^p$ conclusion
   by the actual amplitude-weighted computation rather than rescaling by hand.
4. **Covariance countertest.** Independently recompute the ST11 affine/covariant
   example and verify the corrected expression under $x=y+ay^2$. Do not accept a
   rank-three label from index count or source prose alone.
5. **Conservation interface.** Any Chern/Bianchi comparison must list hypotheses
   side by side and instantiate a small common finite model only as an analogy.
   Missing inverse, differential-Bianchi, closed-surface, smooth-rank, or $\kappa$
   hypotheses is a stop condition, not a detail for later prose.
6. **Palomar replay boundary.** D8, not this note's declaration count, must decide
   the actual hash/cold-copy/axiom audit and semantic reconciliation. Preserve the
   source access holes and E10 conditional status even if every build is green.
7. **Empirical opening.** Test a chemical or temporal interpretation on held-out
   data with a predeclared kill criterion and independent amplitudes/gaps. Exact
   moment identities alone cannot satisfy this test.

The durable conclusion is deliberately narrower than a slogan: an intrinsic
carrier removes unnecessary dependence on presentation, while spectra, time,
frames, connections, physical conservation laws, and dissipative mechanisms retain
their own definitions and hypotheses. The missed distinctions are the content of
the renewal.
