# E11 — Geodesics, stationarity, conservation, and the Newtonian truncation

## Result and boundary

The principal artifact is `Geodesics.lean`, in namespace `EinsteinSteps.Geodesics`. It actually compiles with Lean **4.35.0** and proves:

1. the literal covariant residual in 1916 (20d) is equivalent to the contravariant geodesic residual in (22), given a symmetric metric and both inverse identities;
2. the sign conversion between the Christoffel form and Einstein's capital $\Gamma$ in (45)–(46);
3. metric compatibility and conservation of squared metric speed, first algebraically and then as a genuine `HasDerivAt` statement along a curve;
4. an actual integrated fixed-endpoint stationarity theorem for a **constant-metric quadratic action**, including its exact second-order term;
5. the exact algebraic residue of Einstein's weak-field/slow-motion/quasistatic truncation (67), plus a concrete four-dimensional $(-,-,-,+)$ example.

This is not a full formalization of GR, of the general $\delta\int ds$ variational argument, or of an error-controlled Newtonian limit. It does not independently formalize the 1907 equivalence principle or the 1913 Entwurf. Einstein's physical free-particle postulate is identified as an assumption, not silently proved from coordinate algebra.

Proof labels below: **[S]** source statement/physical hypothesis read in full text; **[D]** independently derived in this report; **[L]** proved in the Lean artifact; **[N]** exact independent SymPy example; **[M]** missing formal statement; **[A]** access limitation.

## Primary full texts actually used

All page anchors are journal pages of the **1916 article** unless explicitly marked as translation pages.

| Source | Edition and what was read | URL and local SHA-256 |
|---|---|---|
| German journal facsimile | A. Einstein, “Die Grundlage der allgemeinen Relativitätstheorie,” *Annalen der Physik*, IV. Folge 49 = 354(7), 1916, pp. 769–822, received 20 March 1916, DOI `10.1002/andp.19163540702`. Complete 54-page facsimile obtained. Directly read §4 pp. 777–779 for signature; §9 pp. 790–792; §13 pp. 801–802; §21 pp. 816–817. Not a claim that every line was audited. | <https://zenodo.org/records/7113388> (`J 1916 ... Relativitaetstheorie.pdf`). PDF `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`; local `pdftotext` reading aid `ff4074d1437ab5a6c12cc5fda8eec1d5046febb6c55b33e1654c4364d59bcc7e`. |
| Scholarly English edition | *Collected Papers of Albert Einstein*, vol. 6, Doc. 30, Princeton University Press, **1997**, pp. 146–200. Its first page is Alfred Engel’s translation; the balance is explicitly reprinted from W. Perrett and G. B. Jeffery’s 1923 Methuen translation. The 29-PDF-page reprint containing the complete Doc. 30 text was obtained; publication notes and §§4, 9, 13, 21 were read. | <https://archive.org/details/EinsteinGRelativity1916>. PDF `4eed2062fb0bd56bbaa0e333f5d6904454e1f6138b27be10267da912b079b395`; DjVu text `dc6b6445287faa94fb0c5d173f6ca2dbd680d547dfc44afc18d98bb3acf3e1ba`. |
| Independent English translation, for comparison | *The Principle of Relativity: Original Papers by A. Einstein and H. Minkowski*, M. N. Saha and S. N. Bose translators, University of Calcutta, **1920**, pp. 89–163. Full 266-PDF-page volume and full OCR obtained; title/translator pages and the relevant geodesic/§13/§21 passages were checked. | <https://archive.org/details/principleofrelat00eins>. PDF `ffe50aaf2c0082910f8ca251f2b9c554644675d1272c907097d18440f93e54d1`; OCR `ce69d9e05a6aca6f8f4870a10b4fd0c9ef855479f3e8560a4d4dbaced9ca5609`. |
| Corrected transcription aid, not an edition facsimile | Wikisource revision `15955600`, explicitly altering Bose's notation and correcting inaccuracies. Used to expose TeX and page anchors, not as unaltered Bose text. | <https://en.wikisource.org/w/index.php?title=The_Foundation_of_the_Generalised_Theory_of_Relativity&oldid=15955600>. Raw text `1f405b95442d1a21babd7413268ebd5feea232bc486c0a27a397d8b0e61205c1`. |
| Alternate German scan | Independently hosted copy of the same 1916 article, used as an alternate full facsimile check. | <https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1916_49_769-822.pdf>. PDF `6047abb32c5b0bc23d4e954415133cd92a8a415c5ab9347d6a2ef205f84a45a8`. |

**[A] Access record.** Wiley's DOI PDF endpoint returned a Cloudflare human check and was not retried or bypassed. Old Princeton `vol6-*` URLs redirected to the generic Einstein Database site rather than the paper and were not counted as full text. The guessed German Wikisource title returned a nonexistent-page 404 and was not used. The accessible full scans above close the retained source needs. Project Gutenberg **#30155**, Lawson's later popular *Relativity: The Special and General Theory*, was **not used** and is not conflated with this journal article or with Bose 1920.

## Conventions fixed before comparison

- In §4, p. 777, (1), Einstein has $ds^2=-dX_1^2-dX_2^2-dX_3^2+dX_4^2$; the footnote chooses time units making light speed one. On p. 778, (4), the ordinary background is $\operatorname{diag}(-1,-1,-1,+1)$. Positive $ds^2$ is called timelike.
- Greek source indices run $1,\dots,4$. Generic Lean indices are an arbitrary finite type `ι`; the concrete `Fin 4` example is zero-based, with source $x_4$ represented by index `3`.
- `g` is the covariant metric; `h` is a separately supplied inverse metric. The inverse hypotheses are exactly `g * h = 1` and `h * g = 1`. Neither `h` nor `D` is a weak-field perturbation variable.
- `D ρ μ ν` denotes $\partial_\rho g_{\mu\nu}$. The code deliberately supplies this array explicitly; differentiability is introduced only where analytic hypotheses are present.
- Einstein (21) and (23), pp. 791–792, are represented literally by

$$[\mu\nu,\sigma]=\frac12(D_\nu g_{\mu\sigma}+D_\mu g_{\nu\sigma}-D_\sigma g_{\mu\nu}),\qquad
\{\mu\nu,\tau\}=\sum_\alpha h^{\tau\alpha}[\mu\nu,\alpha].$$

- In §13, p. 802, (45), $\Gamma^\tau_{\mu\nu}=-\{\mu\nu,\tau\}$. This is why (46) has a positive capital-$\Gamma$ right side while the Christoffel residual has a plus sign on the left.

## Retained source steps and status

### §9, pp. 790–792: stationarity and the geodesic equation

| Anchor | Actual source step and audit status |
|---|---|
| (20), p. 790 | $\delta\{\int_{P_1}^{P_2}ds\}=0$. **[S]** Source-reported general variational principle; not claimed as the Lean `flatAction` theorem, which is a quadratic action in a special case. **[M]** The general non-null variation of $\int ds$ remains unformalized. |
| (20a)–(20c), pp. 790–791 | $w^2=g_{\mu\nu}x'^\mu x'^\nu$, variation of $w$, arbitrary fixed-endpoint variations, and partial integration lead to $\varkappa_\sigma=0$. **[S]** The full text was read. **[D]** The corresponding quadratic Euler–Lagrange calculation is derived below. **[M]** The entire source partial-integration chain with $w=(g_{\mu\nu}x'^\mu x'^\nu)^{1/2}$ is not inside Lean. |
| p. 791, non-null condition | The German says “Ist … nicht $ds=0$”; CPAE says “If $ds$ does not vanish.” Then arc length may be chosen and $w=1$. This condition is essential and is retained explicitly. |
| (20d), p. 791 | $g_{\alpha\sigma}\ddot x_\alpha+[\mu\nu,\sigma]\dot x_\mu\dot x_\nu=0$. **[L]** `sourceCovariantResidual` is this literal index orientation, and `sourceResidual_zero_iff_affineResidual_zero` proves its equivalence to (22), using metric symmetry and the inverse identities. |
| (21)–(23), pp. 791–792 | Definitions of the lower and raised Christoffel symbols and $\ddot x_\tau+\{\mu\nu,\tau\}\dot x_\mu\dot x_\nu=0$. **[L]** `lower`, `upper`, `affineResidual`, and the inverse-metric equivalence. |

The current Wikisource transcription says “since … we have $ds=0$,” which contradicts its own subsequent $w=1$ arc-length parametrization. Both the original German and CPAE have the **nonzero** condition. This is a **transcription defect**, not an error attributed to Einstein. The same transcription contains derivative-notation artifacts (for example `\partial\lambda` in places where Bose has total derivative notation); these were not silently used as source equations.

### §13, pp. 801–802: the physical geodesic-motion premise

Einstein first considers a region in which $K_0$ makes the metric constant and notes straight uniform motion. He then uses covariance of the geodesic equation in another coordinate system. Crucially, when no finite $K_0$ region exists, he writes “We now make the assumption” (CPAE) that the covariant system also determines free-particle motion. **[S]** This is a physical hypothesis motivated by covariance and first derivatives, not a theorem proved by the tensor identities. **[L]** `affineResidual_zero_iff_einstein_motion` proves only the algebraic conversion to (46). **[L]** `affineResidual_constant_metric` reduces the residual to acceleration in the constant-metric case.

### §21, pp. 816–817, (67): three separate approximation steps

The source uses (i) small metric deviations and discards second and higher orders, with Minkowski boundary values at spatial infinity; (ii) slow motion, treating the three spatial $dx_i/ds$ as small while $dx_4/ds=1$ through second order and retaining only $\mu=\nu=4$ at lowest order; and (iii) a quasistatic field, neglecting time derivatives on the right. The resulting spatial law is

$$\ddot x_\tau=-\frac12\partial_\tau g_{44},\qquad \tau=1,2,3,\tag{67}$$

so $g_{44}/2$ is the identified potential.

Under the exact retained truncation, the calculation is

$$[44,\alpha]=-\frac12\partial_\alpha g_{44},\qquad
\{44,\tau\}=(-1)\left(-\frac12\partial_\tau g_{44}\right)
=\frac12\partial_\tau g_{44},$$

and hence $\Gamma^\tau_{44}=-\{44,\tau\}=-\tfrac12\partial_\tau g_{44}$. **[D,L]** `quadratic_single` makes the retained velocity exactly `Pi.single time 1`; `einsteinConnection_quasistatic_spatial` supplies the sign/factor calculation; `newtonian_truncated_motion` packages the implication.

**[M]** This is not an asymptotic limit theorem and supplies no bound on discarded terms. Replacing small spatial speeds by exact zero components and taking $dx_4/ds$ exactly one are explicit idealizations in the Lean statement. No general $ds=dx_4=dt$ reparametrization proof is included.

## Independent mathematical derivations behind the Lean proofs

### Inverse-metric equivalence

Put $q_\sigma=\sum_{\mu\nu}[\mu\nu,\sigma]v_\mu v_\nu$, $A=g\cdot a+q$, and $R=a+h\cdot q$. By `quadratic_upper`, the raised quadratic is $h\cdot q$. Matrix multiplication then gives **[D,L]**

$$hA=(hg)\cdot a+h\cdot q=R,\qquad gR=g\cdot a+(gh)\cdot q=A.$$

Thus $A=0\iff R=0$. For the literal source orientation, `sourceCovariantResidual` instead uses $\sum_\alpha g_{\alpha\sigma}a_\alpha$; the separate symmetry hypothesis $g_{\mu\nu}=g_{\nu\mu}$ identifies it with $A$. The source may use this symmetry from §8 without repeating it; the Lean theorem does not hide it.

### Squared-speed conservation

Metric symmetry in the derivative array gives **[D,L]**

$$D_\rho g_{\mu\nu}=[\rho\mu,\nu]+[\rho\nu,\mu].$$

Contraction with $v_\rho v_\mu v_\nu$ and finite index permutations show that the metric part of the speed derivative is twice the lower-Christoffel contraction. With symmetric $g$, the two acceleration terms are also equal, yielding

$$\dot Q=2\,v\cdot A,\qquad Q=\sum_{\mu\nu}g_{\mu\nu}v_\mu v_\nu.$$

Therefore $A=0$ implies $\dot Q=0$; the inverse equivalence turns this into a theorem for an affine geodesic. This is `speedDerivative_eq_two_covariantEL` and `speedDerivative_zero_of_affineResidual`.

`hasDerivAt_squaredSpeed` goes beyond an uninterpreted symbol `D`: it assumes component-wise `HasDerivAt` for the velocity, together with the actual path chain rule

$$\frac{d}{dt}G(t)_{\mu\nu}=\sum_\rho DG_{\rho\mu\nu}v(t)_\rho,$$

and differentiates the finite product sum. `hasDerivAt_squaredSpeed_zero_of_affineResidual` concludes a genuine derivative-zero statement. **[L]** No geodesic existence or global smoothness theorem is claimed.

### Exact integrated stationarity in the constant-metric case

For constant $g$ and base velocity $c$, define

$$\mathcal A(\varepsilon)=\int_l^r Q(c+\varepsilon w(t))\,dt.$$

The proof keeps the second-order term:

$$\mathcal A(\varepsilon)=B+\varepsilon C+\varepsilon^2Q_2.$$

Consequently $d\mathcal A/d\varepsilon|_0=C$; this is a derivative of the **integrated** action, not differentiation under an integral left unjustified. If $w=\dot\eta$ and $\eta(l)=\eta(r)=0$, then

$$C=\int_l^r\sum_{\mu\nu}g_{\mu\nu}(\dot\eta_\mu c_\nu+c_\mu\dot\eta_\nu)\,dt
=F(r)-F(l)=0,$$

where $F=\sum_{\mu\nu}g_{\mu\nu}(\eta_\mu c_\nu+c_\mu\eta_\nu)$. **[D,L]** `flatAction_polynomial`, `hasDerivAt_flatAction`, `integral_actionCross_zero_of_fixedEndpoints`, and `hasDerivAt_flatAction_zero_of_fixedEndpoints` prove this under explicit interval-integrability hypotheses for the base, cross, and quadratic terms.

This is a rigorous flat quadratic-energy companion to §9/§13. It is **not** a proof that every non-null geodesic is stationary for the general $\int ds$ functional.

## Verification and artifacts

The final verification command, executed in the member directory, was

```text
lean --version
sha256sum Geodesics.lean
lean -j 1 Geodesics.lean
```

Compiler: Lean 4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`). Result: exit 0, elapsed 10.94 s in the final run. The log retains non-fatal style-linter warnings. Every printed theorem has only `propext`, `Classical.choice`, and `Quot.sound`. A literal search found no `sorry`, `native_decide`, custom `axiom`, `admit`, or `unsafe`. The file has 13 theorems and 22 lemmas.

- `Geodesics.lean`: `c983293fc688ba5f854bf6749b8139595066aa0efaf6d7d76397ad06eb201f1f`.
- `logs/final-lean.log`: `eab359bf8eebddbfabe841bb9685d7a67a94028729a8c0ee238eb85dac84d19d`.
- `checks/geodesic_examples.py`: `bf2951289ec7963592a86a767977838a7962c5e01f3f29b4264436eaa2b475db`.
- `checks/geodesic_examples.log`: `82fab6286ad121fd7b9f4c3f5ccb3fbc1801ecd507ea5e952e9e13958210d29c`.

**[N] Independent checks.** The script was actually run with `python3 checks/geodesic_examples.py`. For $g=\operatorname{diag}(1,r^2)$ it directly recomputes $\{01,1\}=\{10,1\}=1/r$, $\{11,0\}=-r$, both covariant geodesic residuals, and $d(v_r^2+r^2v_\theta^2)/ds=0$. For a static diagonal four-dimensional metric with $g_{44}=1+2\Phi$ and its exact inverse, it computes $\Gamma^\tau_{44}=-\partial_\tau\Phi$. It printed `ALL EXACT COMPONENT CHECKS PASSED`. This is supporting evidence, not a replacement for Lean proof.

The additional Lean example `weakInverse4_mul` proves the four-dimensional inverse identity, and `newtonian_four_dimensional_example` obtains capital $\Gamma^0_{33}=-q/2$. Here `weakDerivative4` is an explicitly supplied metric-jet array at the same point; it is not silently claimed to be the derivative of the displayed constant matrix globally.

## Exact remaining gaps

1. **[M] General source variation:** a theorem deriving (20b)–(20d) from the actual varied integral $\int w\,d\lambda$, with $w^2=g_{\mu\nu}\dot x_\mu\dot x_\nu$, an admissible branch with $w\ne0$, endpoint variations, and regularity hypotheses.
2. **[M] Full coordinate ODE interpretation:** the algebra accepts arbitrary `a,v`; a further theorem fixing $v_\mu=\dot x_\mu$ and $a_\mu=\ddot x_\mu$ and proving existence/uniqueness of geodesics is outside this lane artifact.
3. **[M] Newtonian error analysis:** bounds or convergence as metric perturbations and velocities tend to zero, the time-reparametrization estimate, and a proof that the omitted terms are higher order.
4. **[M] Null geodesics:** Einstein's $w=1$ simplification is explicitly conditional; no arc-length argument for $ds=0$ is imported.
5. **[M] Equivalence-principle corpus:** no independent 1907/1913 postulate-sequence proof. Only the constant-metric/local inertial motion consequence and §13's clearly marked general-motion assumption are covered here.
6. No curvature, field-equation, Bianchi, general covariance, or full-corpus coverage claim is made.

## Works-used split

- **Lean/proof strengthening:** 1916 (20d)–(23), (45)–(46), and the algebraic content of (67); independent metric compatibility, squared-speed conservation, exact flat integrated variation, and finite four-dimensional inverse/sign examples.
- **Prior-art/source narrowing:** the non-null $ds\ne0$ condition before arc-length parametrization; the explicit capital-$\Gamma$ sign; the three separate §21 approximations; and §13's explicit status of the general free-particle law as an assumption. Christoffel's earlier role is named by Einstein in the source, but this lane makes no broader novelty claim.
