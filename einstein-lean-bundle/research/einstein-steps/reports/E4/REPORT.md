# E4 — November 1915 and the 1916 *Foundation*

## Result and boundary

This lane audits Einstein's four November 1915 communications and his 1916 journal article, not Lawson's later popular translation.  It retains five works, gives exact page/section/equation anchors, and supplies three compiling Lean 4.35.0 artifacts.

Three concrete fidelity results are worth retaining across lanes.

1. **1916 (53) is not the modern trace-reversed display.**  It is the same trace-adjusted source equation as 25 November 1915 (6), under $\sqrt{-g}=1$.  My trace-reversal theorem is an independent modern consistency proof and is labelled as such.
2. **The 18 November 1915 intermediate integral has a missing factor $1/2$.**  The literal journal displays between (11) and (12) imply coefficient $5/4$, not the following printed $3/4$.  The cubic's root relation forces the $1/2$ and repairs the derivation of (12).  Janssen–Renn also flag this as a typo.
3. **The German 1916 statement on p. 784 that symmetric tensors of rank greater than four do not exist is false.**  A nonzero symmetric rank-five example and the correct antisymmetric vanishing theorem are proved in Lean.  The English CPAE text uses “antisymmetrical.”

Proof labels below: **[S]** source-reported, not independently proved here; **[D]** independently derived in this report; **[L]** proved by the cited Lean artifact; **[N]** independently numerically/symbolically checked; **[A]** access limitation.  A citation alone is never treated as a derivation.

There is **no claim of full GR formalization, full-corpus coverage, or a line-by-line diplomatic verification of every glyph**.  The precise missing formal statements are listed at the end.

## 1. Corpus and full-text evidence

### 1.1 Bibliographic identities

- **CPAE 6, Doc. 21; Schilpp 83 (first part):** A. Einstein, “Zur allgemeinen Relativitätstheorie,” *Sitzungsberichte der Königlich Preussischen Akademie der Wissenschaften zu Berlin*, 1915, pp. 778–786, meeting 4 November 1915.
- **CPAE 6, Doc. 22; Schilpp 83 (addendum):** “Zur allgemeinen Relativitätstheorie (Nachtrag),” ibid., pp. 799–801, meeting 11 November; printed issue notice 18 November.
- **CPAE 6, Doc. 24; Schilpp 84:** “Erklärung der Perihelbewegung des Merkur aus der allgemeinen Relativitätstheorie,” ibid., pp. 831–839, meeting 18 November 1915.
- **CPAE 6, Doc. 25; Schilpp 85:** “Die Feldgleichungen der Gravitation,” ibid., pp. 844–847, meeting 25 November; printed issue notice 2 December.
- **CPAE 6, Doc. 30; Schilpp 89:** “Die Grundlage der allgemeinen Relativitätstheorie,” *Annalen der Physik*, fourth series 49 = volume 354, issue 7 (1916), pp. 769–822, received 20 March 1916, DOI `10.1002/andp.19163540702`.

The CPAE document numbers were checked against the publisher-supplied Library of Congress table of contents: <https://catdir.loc.gov/catdir/toc/prin031/87160800.html>.

### 1.2 Full texts actually used

| Work | Full-text evidence and read status |
|---|---|
| 4 Nov. 1915 | ADS German facsimile pp. 778–785 was read.  Its eight-page article extraction omits p. 786.  The complete Internet Archive volume also jumps from p. 785 to an unnumbered cover leaf and then p. 787.  **[A]** Thus the German p. 786 facsimile remains an access hole.  The full 1997 CPAE English translation, Doc. 21, pp. 98–107, including original-page marker p. 786 and §4, was read and closes the content gap, not the facsimile gap. |
| 11 Nov. 1915 | Complete three-page German ADS facsimile read; CPAE Doc. 22, pp. 108–110 checked. |
| 18 Nov. 1915 | Complete nine-page German ADS facsimile page sequence checked.  Page 836 is image-only in that extraction, so its text was also read from the full-volume OCR.  The annotated English translation and notes in Janssen–Renn, pp. 58–70, were read through (14). |
| 25 Nov. 1915 | Complete four-page German ADS facsimile read; the independent five-file-page BBAW scan (cover plus article) was checked.  The proofread Wikisource page transcription, including all equations (1)–(10), was read. |
| 1916 *Foundation* | Complete 54-page German facsimile and the full CPAE English Doc. 30, pp. 146–200, were section-mapped.  Detailed checks are below; §§19–20 are source summaries, not independent fluid/Maxwell derivations.  The Bose/Wikisource raw transcription was used only to expose equation images and numbering, never as the original German edition. |

The full 1997 CPAE file is `sources/cpae6-full-1996.pdf`; its filename is a download-time naming error, but its title page explicitly says **English Translation of Selected Texts, Alfred Engel, copyright 1997**, ISBN 0-691-01734-4.  Do not confuse it with the 1996 documentary edition or with Lawson.

### 1.3 URLs and SHA-256

Primary article scans:

```text
https://articles.adsabs.harvard.edu/pdf/1915SPAW.......778E
  d7322a4a2f870741c7883bb21877159a2076752eafa53290bc274a20516eaf0a
https://articles.adsabs.harvard.edu/pdf/1915SPAW.......799E
  9ca5f700d693991469512f124fd5e3166fb2a810044de7a80a70bd595004068a
https://articles.adsabs.harvard.edu/pdf/1915SPAW.......831E
  63195c91fb4ef949b9684c88f8110b006447cb163dc6028b290046a67b77bd0e
https://articles.adsabs.harvard.edu/pdf/1915SPAW.......844E
  e0c0d9ea15607c960c4ad7371b6c1623ecb61d471fe3979ad0899feaa9c3620a
https://edoc.bbaw.de/opus4-bbaw/frontdoor/deliver/index/docId/5270/file/BBAW_SB_1915_TB2_S844_847.pdf
  6869b93aa40d096c20db9e6aea3c16865b8df3c0ddb0b74fdf77965dcc2a78b9
https://zenodo.org/records/7113388/files/J%201916%20-%20Einstein%20-%20Die%20Grundlage%20der%20allgemeinen%20Relativitaetstheorie.pdf
  a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d
```

Full-volume and translation evidence:

```text
https://archive.org/details/sitzungsberichte1915deut
  BW PDF a2a0df8a2a4a5bbadecd06d6acac5d17c98a0345e86db6c39695052448b9a44c
  OCR TXT 7b951d972dadb086cd32db17aac2602b7eeb67667fb6fed86981cd7b25412d8b
https://archive.org/details/the-collected-papers-of-albert-einstein-vol.-6-the-berlin-years-writings-1914-1917
  CPAE English PDF fa6802b9a1910ca74cca1fabce1a03247cad5e3d08460f62d72f52e8f961adad
  CPAE English TXT 2727edae59e782f64e191521758ad1dac382a9d47dbd585eb444c2b0901ed054
https://archive.org/details/EinsteinGRelativity1916
  Doc. 30 reprint PDF 4eed2062fb0bd56bbaa0e333f5d6904454e1f6138b27be10267da912b079b395
  Doc. 30 OCR TXT dc6b6445287faa94fb0c5d173f6ca2dbd680d547dfc44afc18d98bb3acf3e1ba
```

Secondary annotated source used only for comparison and the typo note:

```text
M. Janssen and J. Renn, “Einstein and the Perihelion Motion of Mercury,”
https://arxiv.org/pdf/2111.11238, especially pp. 58–70 and note 20.
  8916ce312ae59831da39155530ea5ba077711a7da3c3d02ab6a235b7e5432a6f
```

Access details: the old Princeton `vol6-trans/...` links redirected to a subscription landing page and were not counted as full text.  The newer `adsabs.harvard.edu/pdf/...` endpoint returned generic SciX HTML; the working files came from `articles.adsabs.harvard.edu`.  No CAPTCHA, paywall bypass, or authenticated access was used.  No 1920 Lawson/Gutenberg text was used.

## 2. Conventions fixed before auditing

- **Signature and indices:** 1916 §4, (1), p. 777, uses $ds^2=-dX_1^2-dX_2^2-dX_3^2+dX_4^2$, with local time units chosen so light speed is one.  Thus $ds^2>0$ is timelike in Einstein's terminology.  Equation (4) is $\operatorname{diag}(-1,-1,-1,+1)$.  Coordinates run from 1 to 4; the Lean matrices use zero-based `Fin 4` solely as an implementation detail.
- **Metric versus inverse:** $g_{\mu\nu}$ is the covariant metric.  In 1916 (16), $g_{\mu\sigma}g^{\nu\sigma}=\delta_\mu^\nu$, where the upper-index object is the cofactor divided by $g$.  My Lean name `h` means a separately supplied inverse metric with `h * g = 1`; it is not the metric and not Einstein's Hamiltonian $H$.
- **Determinant and coordinates:** 1916 §8 assumes finite negative $g$, so $\sqrt{-g}$ is real.  The invariant volume is $\sqrt{-g}\,d\tau$.  Unimodular coordinates mean $\sqrt{-g}=1$; permitted residual substitutions have determinant one.  Einstein explicitly says this specialization follows formulation of generally covariant laws and is not an abandonment of general covariance (§8, pp. 789–790; end of §20, pp. 815–816).
- **Christoffel versus $\Gamma$:** braces denote the Christoffel symbol.  Einstein's 1916 (45) is $\Gamma^\tau_{\mu\nu}=-\{\mu\nu,\tau\}$.  Consequently his (46) has a positive $\Gamma$ term in $\ddot x_\tau=\Gamma^\tau_{\mu\nu}\dot x_\mu\dot x_\nu$, equivalent to the usual $\ddot x_\tau+\{\mu\nu,\tau\}\dot x_\mu\dot x_\nu=0$.  This sign is essential in the Newtonian limit.
- **Curvature names:** 1915 (1) has $G_{im}=R_{im}+S_{im}$; 1916 (44) uses $B_{\mu\nu}=R_{\mu\nu}+S_{\mu\nu}$.  These are not the modern Einstein tensor $B_{\mu\nu}-\tfrac12g_{\mu\nu}B$.  I use $T=\mathcal C_h(T)$ for the matter scalar and $b=\mathcal C_h(B)$ for the contracted curvature scalar in the independent algebra, avoiding collision with $T_{\mu\nu}$.
- **Coupling:** in the weak-field units of 1916 (69), $\varkappa=8\pi K/c^2$.  No modern $8\pi G/c^4$ formula is silently substituted into Einstein's units.

## 3. The November sequence

### 3.1 Four November: determinant-one covariance and its coordinate obstruction

| Anchor | Actual step and status |
|---|---|
| p. 778 | Einstein retracts the claimed 1914 necessity proof: Hamilton's principle does not determine $H$, and the earlier reasoning was an error. **[S]** This is a correction of the earlier theory, not a completed uniqueness theorem. |
| p. 779, (2)–(3) | Postulate: covariance under substitutions of determinant one; $d\tau'=d\tau$ and $\sqrt{-g'}=\sqrt{-g}$. **[D]** These follow immediately from unit Jacobian and the general invariant $\sqrt{-g}\,d\tau$. |
| pp. 780–782, (4)–(13) | Simplified divergence rules and $G_{im}=R_{im}+S_{im}$. **[S]** Tensor and curvature derivations were not formalized in this lane. |
| pp. 782–783, (14)–(15) | Revised matter conservation, Christoffel field components, and geodesic motion. **[D]** Only the $\Gamma=-\{\}$ sign rewriting was independently checked. |
| pp. 783–785, (16)–(22a) | Field equations $R_{im}=-\varkappa T_{im}$, Hamiltonian form, total-energy equation, and the additional coordinate condition (22a). **[S]** The variational and pseudotensor calculations are retained as source steps, not Lean proofs.  Einstein notes that his gravitational “energy tensor” has tensor character only under linear transformations. |
| p. 785, (21a) | Einstein concludes that $\sqrt{-g}=1$ is impossible without the matter scalar vanishing. **[S]** This is the obstruction addressed by the addendum. |
| p. 786, §4, (22), (16b) | First approximation to (22a), a Laplace/Poisson limiting equation, and rotations/translations within the determinant-one group. **[S]** Read in the full CPAE translation because the German scan hole is documented above.  The apparatus is not yet arbitrary-coordinate covariance. |

The CPAE translator notes that equation numbers (13), (15), and (22) are duplicated in the 4 November paper.  Exact page plus local number is therefore safer than equation number alone.

### 3.2 Eleven November: the explicit trace-free-matter hypothesis

- On p. 799 Einstein notes that electromagnetic energy is trace-free but a pressure-free material continuum gives a nonzero scalar in his normalization.  He then introduces the **additional physical hypothesis** $\sum T_\sigma^\sigma=0$, motivated by a speculative completed electrodynamics.  **[S]** It is not derived from covariance, and the matter model is not established.
- On p. 800, (16b), he writes the generally covariant $G_{im}=-\varkappa T_{im}$.  With $\sqrt{-g}=1$, $S_{im}=0$ and this reduces to (16), $R_{im}=-\varkappa T_{im}$. **[D]** That reduction is immediate from (13).
- On p. 801 he concludes that (16b) is consistent with the preceding scalar coordinate equation only if the matter scalar vanishes. **[S]** The hypothesis is therefore doing real logical work, not merely simplifying notation.
- The later Mercury paper, p. 831 footnote 1, already says this hypothesis will be shown dispensable and that the calculation depends only on being able to choose $|g_{\mu\nu}|=-1$. **[S]**

### 3.3 Eighteen November: Mercury and the intermediate typo

The approximation order matters.  Einstein uses the Minkowski values as zeroth order, small metric deviations as first order, static spatial symmetry, $g_{\rho4}=g_{4\rho}=0$, and Minkowski boundary values at infinity (pp. 832–833, (4a)–(4b)).  The field and orbit calculations through (10) are **[S]** here; the key integral and the conversion to the observed precession are independently checked below.

Equation (11), p. 838, is

$$\left(\frac{dx}{d\varphi}\right)^2
 =\frac{2A}{B^2}+\frac{\alpha}{B^2}x-x^2+\alpha x^3.$$

Let $\alpha_1,\alpha_2$ be the two roots near the Newtonian turning points and $\alpha_3$ the large third root.  Factoring the cubic and comparing the $x^2$ coefficients gives

$$\alpha(\alpha_1+\alpha_2+\alpha_3)=1.$$

Set $S=\alpha_1+\alpha_2$.  Between the two small roots, the exact third-root factor is

$$\alpha(\alpha_3-x)=1-\alpha(S+x)
 =(1-\alpha S)\left(1-\frac{\alpha x}{1-\alpha S}\right).$$

Consequently, to first order,

$$\frac{1}{\sqrt{1-\alpha(S+x)}}
 =\left(1+\frac{\alpha S}{2}\right)
   \left(1+\frac{\alpha x}{2}\right)+O(\alpha^2).$$

This **forces** the prefactor $1+\alpha S/2$, not $1+\alpha S$.

With $Q(x)=-(x-\alpha_1)(x-\alpha_2)$, the elementary integrals are

$$\int_{\alpha_1}^{\alpha_2}\frac{dx}{\sqrt{Q(x)}}=\pi,
 \qquad
 \int_{\alpha_1}^{\alpha_2}\frac{x\,dx}{\sqrt{Q(x)}}
 =\frac{\pi S}{2}.$$

They follow from $x=S/2+(\alpha_2-\alpha_1)\sin\theta/2$.  Hence

$$\varphi
 =\left(1+\frac{\alpha S}{2}\right)
   \left(\pi+\frac{\alpha}{2}\frac{\pi S}{2}\right)+O(\alpha^2)
 =\pi\left(1+\frac34\alpha S\right)+O(\alpha^2),$$

which is (12).  The literal journal intermediate $1+\alpha S$ instead yields

$$(1+\alpha S)\left(\pi+\frac{\alpha\pi S}{4}\right)
 =\pi\left(1+\frac54\alpha S\right)+O(\alpha^2).$$

**[D,L,N]** Thus the journal's intermediate displays are missing $1/2$; they are not a valid route to its correct printed (12).  Lean retains the exact second-order remainders, and `checks/perihelion.py` tends to $0.75$ for the repaired and $1.25$ for the literal coefficient.

Since $\alpha_1=1/[a(1+e)]$ and $\alpha_2=1/[a(1-e)]$,

$$S=\frac{2}{a(1-e^2)},\qquad
 \epsilon=2(\varphi-\pi)=\frac{3\pi\alpha}{a(1-e^2)},$$

which is (13).  Kepler's law $T^2=4\pi^2a^3/(GM)$ and $\alpha=2GM/c^2$ imply

$$\alpha T^2c^2=8\pi^2a^3,$$

and therefore (14),

$$\epsilon=24\pi^3\frac{a^2}{T^2c^2(1-e^2)}.$$

**[D,L,N]** The Lean theorem includes $a,T,c,1-e^2\ne0$ explicitly.  Modern rounded Mercury inputs give $42.9834$ arcseconds/century from either formula; this is only a consistency check, not Einstein's historical dataset.  The paper prints 43 against an astronomical residual $45\pm5$ arcseconds/century **[S]**.

### 3.4 Twenty-five November: trace-adjusted source, no trace-free hypothesis

- p. 844, (1)–(1b): $G_{im}=R_{im}+S_{im}$, with the same connection/curvature convention used above. **[S]**
- p. 845, (2a):

$$G_{im}=-\varkappa\left(T_{im}-\frac12g_{im}T\right),
 \qquad T=g^{\rho\sigma}T_{\rho\sigma}.$$

In unimodular coordinates, (6) replaces $G_{im}$ by $R_{im}$ with the same right side. **[D]** $S_{im}=0$ because derivatives of $\log\sqrt{-g}$ vanish.
- p. 845, (7)–(7a): matter conservation is an explicit input. **[S]**
- p. 846, (8)–(10): Einstein derives total matter-plus-gravitational-energy conservation and argues that (10) adds no condition beyond (9). **[S]** Only the limited observation that differentiating a scalar identity gives zero is independently clear; the differential conservation derivation is not promoted to a Lean Bianchi theorem.
- p. 847: Einstein retracts his recent claim that general covariance would constrain other physical theories' admissibility. **[S]**

The independent algebraic content is as follows.  Let $\mathcal C_h(A)=\operatorname{tr}(hA)$ and $hg=I_4$.  Then $\mathcal C_h(g)=4$.  If $B=-\kappa(T-\tfrac12gT)$ and $b=\mathcal C_h(B)$, contraction gives

$$b=-\kappa(T-2T)=\kappa T.$$

Therefore

$$B-\frac12gb=-\kappa T.$$

Conversely, contracting $B-\tfrac12gb=-\kappa T$ gives $-b=-\kappa T$, and adding $\tfrac12gb$ back recovers $B=-\kappa(T-\tfrac12gT)$.  **[D,L]** This uses exactly four dimensions and no trace-free-matter hypothesis.

## 4. The 1916 article: section-and-derivation map

| Section, original pages | What is actually in the text; status here |
|---|---|
| §1, p. 770 | Special relativity principle and local light-speed premise. **[S]** |
| §2, pp. 771–773 | Mach's rotating bodies and uniformly accelerated frames motivate extension; universal free-fall is an empirical premise. **[S]** |
| §3, pp. 773–777 | Rotating-disk/clock discussion and space-time coincidences motivate general covariance. **[S]** Not a metric uniqueness proof. |
| §4, pp. 777–780 | Local SR is assumed; (1)–(4) give local $-+++$, $dX_\nu=\alpha_{\nu\sigma}dx_\sigma$, and $ds^2=g_{\sigma\tau}dx_\sigma dx_\tau$. **[D]** Substitution derives (3); (4) is the special Minkowski case. |
| §5, pp. 780–782 | Contravariant/covariant transformation laws and summation convention. **[D]** Direct Jacobian checks only. |
| §6, pp. 782–784 | Rank, mixed tensors, symmetry and antisymmetry. **[D,L]** The final German “symmetric rank >4” assertion is false; see §6 below. |
| §7, pp. 784–787 | Outer/inner multiplication, contraction, quotient tests. **[D]** Algebraic definitions inspected, not a manifold formalization. |
| §8, pp. 787–790 | Inverse metric (16), determinant (17), invariant volume (18)–(19), and coordinate specialization. **[D]** Cofactor/inverse and Jacobian identities are reproduced directly. |
| §9, pp. 790–792 | Geodesic stationarity and differential equation. **[S]** Not proved in this lane. |
| §10, pp. 792–796 | Covariant “extension” by differentiation. **[S]** Christoffel/covariant derivative calculations are left to the tensor lanes. |
| §11, pp. 796–799 | Divergence and special tensor cases. **[S]** |
| §12, pp. 799–801 | Commutator (42), curvature (43), Ricci decomposition (44); necessity of vanishing curvature for constant metric; sufficiency cited to mathematicians. **[S]** No Bianchi proof is claimed. |
| §13, pp. 801–802 | Geodesic law (46). **[D]** Sign checked.  Extending it to regions with no finite local SR frame is explicitly called an assumption. **[S]** |
| §14, pp. 802–804 | Vacuum equations (47), with a limited second-derivative uniqueness claim and a footnote caveat. **[S]** No modern Lovelock theorem is retroactively supplied. |
| §15, pp. 804–807 | Hamiltonian formulation and gravitational pseudotensor/coordinate conservation. **[S]** |
| §16, pp. 807–808 | Mixed (52) and covariant (53) matter coupling.  Einstein expressly says relativity alone does not justify the coupling; equal gravitating action of energy and conservation motivate it. **[S]** See exact normalization below. |
| §17, pp. 808–809 | (52a), identity (55), total conservation (56). **[S]** These are coordinate-form steps, not a Lean contracted-Bianchi proof. |
| §18, pp. 809–810 | Matter exchange equations (57), (57a), and four material conditions. **[S]** |
| §19, pp. 811–812 | Euler fluid and equation counting. **[S]** Not independently derived. |
| §20, pp. 812–815 | Maxwell generalization and the final warning that unimodular specialization follows covariance. **[S]** Not independently derived. |
| §21, pp. 816–818 | Newtonian limit (67)–(69). **[D,N]** Derived below with weak-field, slow-motion, quasistatic, isolated-source hypotheses. |
| §22, pp. 818–822 | Approximate mass-point field (70), rods (71), clocks (72), light (73)–(74), precession (75). **[D,N]** Light integral and precession conversion are reproduced below; the complete higher-order field calculation is not. |

### 4.1 Exact (52)/(53) normalization

Equation (52), pp. 807–808, is the **mixed** equation

$$\partial_\alpha(g^{\sigma\beta}\Gamma^\alpha_{\mu\beta})
 =-\varkappa\left[(t_\mu^\sigma+T_\mu^\sigma)
 -\frac12\delta_\mu^\sigma(t+T)\right],
 \qquad \sqrt{-g}=1.$$

Equation (53), p. 808, is

$$\partial_\alpha\Gamma^\alpha_{\mu\nu}
 +\Gamma^\alpha_{\mu\beta}\Gamma^\beta_{\nu\alpha}
 =-\varkappa\left(T_{\mu\nu}-\frac12g_{\mu\nu}T\right),
 \qquad \sqrt{-g}=1.$$

Thus (53) repeats November 25 (6)'s source normalization.  The modern identity $B_{\mu\nu}-\tfrac12g_{\mu\nu}B=-\varkappa T_{\mu\nu}$ is algebraically equivalent under the inverse-metric contraction but is **not the printed (53)**.  My Lean artifact is explicitly titled `november25_iff_modernTraceReversed` to prevent this misattribution.

### 4.2 Weak-field Newtonian limit reproduced

Assume small metric perturbations, slow motion $dx_i/ds$ small and $dx_4/ds\approx1$, a quasistatic field, and isolated matter with Minkowski boundary values (§21).  For a spatial index $i$ and static field, the Christoffel symbol is

$$\{44,i\}=\frac12\partial_i g_{44},$$

so Einstein's $\Gamma^i_{44}=-\{44,i\}$ turns (46) into

$$\ddot x_i=-\frac12\partial_i g_{44},$$

which is (67).  With $T_{44}=T=\varrho$ and $g_{44}\approx1$, the source in (53) is $-\varkappa\varrho/2$, while its leading left side is $-\tfrac12\Delta g_{44}$.  Hence

$$\Delta g_{44}=\varkappa\varrho,$$

which is (68).  Setting $\phi=g_{44}/2$ gives $\Delta\phi=\varkappa\varrho/2$, and $\Delta(1/r)=-4\pi\delta$ yields

$$\phi=-\frac{\varkappa}{8\pi}\int\frac{\varrho\,d\tau}{r},$$

namely (68a).  Comparison with $-K/c^2\int\varrho\,d\tau/r$ gives (69), $\varkappa=8\pi K/c^2$.  **[D]**

For the rod and clock formulas, direct binomial expansion gives

$$dx=(1+\alpha/r)^{-1/2}=1-\frac{\alpha}{2r}+O((\alpha/r)^2)$$

and

$$dx_4=(1-\alpha/r)^{-1/2}=1+\frac{\alpha}{2r}+O((\alpha/r)^2),$$

which are the leading content of (71) and (72).  **[D]**

For light, (73)–(74) uses

$$\gamma=1+\frac{\alpha}{2r}\left(1+\frac{x_2^2}{r^2}\right),
 \qquad r=\sqrt{\Delta^2+x_2^2}.$$

At fixed $x_1=\Delta$,

$$\frac{\partial\gamma}{\partial x_1}
 =-\frac{\alpha\Delta}{2}\left(\frac1{r^3}+\frac{3x_2^2}{r^5}\right).$$

The required integrals are

$$\int_{-\infty}^{\infty}\frac{dx_2}{r^3}=\frac{2}{\Delta^2},
 \qquad
 \int_{-\infty}^{\infty}\frac{3x_2^2}{r^5}\,dx_2=\frac{2}{\Delta^2},$$

so the deflection magnitude is $2\alpha/\Delta=\varkappa M/(4\pi\Delta)$, exactly (74).  **[D,N]** Modern rounded constants give $1.751''$ at the solar limb and $0.0163''$ at Jupiter's limb; the paper prints $1.7''$ and $0.02''$.  Equation (75) is exactly the already-derived Mercury (14).  **[D,L]**

## 5. Corrections and counterexamples

### 5.1 German §6, p. 784: symmetric versus antisymmetric

The original says that **symmetric** tensors of rank higher than four do not exist.  Counterexample: for $V=(1,0,0,0)$, define

$$A_{i_1i_2i_3i_4i_5}=V_{i_1}V_{i_2}V_{i_3}V_{i_4}V_{i_5}.$$

It is permutation symmetric and $A_{00000}=1$.  **[D,L]** In contrast, an alternating rank-five component in four dimensions always has a repeated index and vanishes by antisymmetry.  Lean proves the general repeated-index lemma and `alternating_rankFive_dimensionFour`.  The CPAE English uses the corrected word “antisymmetrical”; the German error and the translation repair are distinct.

### 5.2 Mercury intermediate factor

See §3.3.  The missing $1/2$ is a real printed gap between (11) and (12), not a counterexample to general relativity.  Replacing it changes the spurious coefficient $5/4$ to the printed $3/4$.  **[D,L,N]**

### 5.3 Modern trace reversal

See §4.1.  Treating 1916 (53) as the modern Einstein-tensor display is an equation-anchor error even though the algebra is equivalent.  **[D,L]**

## 6. Lean and numerical artifacts

All Lean files use namespace `EinsteinSteps.E4`.  No `sorry`, `native_decide`, or custom axioms occur.  Each final log explicitly prints only `[propext, Classical.choice, Quot.sound]` for every retained theorem.

| Artifact | Proved content | Command and log | SHA-256 |
|---|---|---|---|
| `Lean/November1915.lean` | Inverse-metric contraction in four dimensions; source form iff modern trace reversal. | `lean -j 1 Lean/November1915.lean`; `logs/November1915.compile.log` | file `806fc4ef3ca78cbe5c510b5326dfcdd33e03e0370d5d14c2981d44dae5c77999`; log `37310a0ebcf0100e8226961d178febd30e708c43e80e2f419ad23b692e7f2b99` |
| `Lean/PerihelionAlgebra.lean` | Exact first-order remainders for repaired/literal prefactors; (13) iff (14) from Kepler with nonzero denominators. | `lean -j 1 Lean/PerihelionAlgebra.lean`; `logs/PerihelionAlgebra.compile.log` | file `baeda39b57ad7a7250ccb2c3d28c9095362d25306f4f14faa20cbba8ea170184`; log `0aa61a3dde917ea90136c39f66496105b45d09ca11f4dff3ad27dc1f77c08b8d` |
| `Lean/FoundationTextCorrections.lean` | Nonzero symmetric rank-five counterexample and general alternating rank-five vanishing in dimension four. | `lean -j 1 Lean/FoundationTextCorrections.lean`; `logs/FoundationTextCorrections.compile.log` | file `31bbdf65d8eb56e748f433828a08e8d1a905a31d8316a210ee30d0986269b77b`; log `f8f680c795d773b9afe71cef9996b0bba877c294a0fd4ea356bf5c1efdbebebc` |

Toolchain used by all three logs: `Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)`.  Earlier resource/deprecation/proof-attempt failures were rerun to completion and are not being counted as successful compilations.

Independent checks:

| Check | Result | SHA-256 |
|---|---|---|
| `python3 checks/perihelion.py` | Coefficients tend to $0.75$ repaired and $1.25$ literal; (13)/(14) both give $42.983391927''$/century with Kepler enforced. | script `6a746c74814407a0c5f5473758afe042f0e135ba53008296f1a1eb3f36e7fdf4`; log `c8864dd89d8c029f88ad9290d68489d400f2d3b612ddb14707acdd4526bad24f` |
| `python3 checks/foundation.py` | Symbolic integrals give deflection $-2\alpha/\Delta$ signed; $\kappa$ and light-deflection magnitudes checked. | script `9b86de39506429b802e11f0ac15b5cb504803687674071473d6ca1a40053d301`; log `b71a6a4c4fe8da4ca56f3192cb871976bca734c7a47e3e6c9543df2795ec9687` |

Numerical checks are not substitutes for the displayed derivations or Lean proofs.

## 7. Exact unproved remainder

1. **Differential curvature and conservation.**  For smooth $C^3$ symmetric Lorentzian $g$, with finite $g<0$ and inverse $h$, still to be formalized are Einstein's (42)–(44), then (52a) $\Rightarrow$ (56) using (55), and (53) $\Rightarrow$ (57)/(57a) in unimodular coordinates.  This report does not call its algebraic trace theorem a proof of Bianchi or conservation.
2. **General covariance and variational steps.**  Transformation proofs for the full November tensor apparatus, the Hamiltonian equivalence (17)–(19), and the geodesic stationarity of §9 remain unformalized here.
3. **Mercury analytic asymptotics.**  Still to be done is a uniform first-order estimate for the elliptic integral as $\alpha\to0_+$, including root perturbation, positivity between the turning points, and the original metric/geodesic derivation of (11).  Lean currently verifies only the exact algebra after expansion, not the integral or the physical approximation order.
4. **Full Newtonian/post-Newtonian calculations.**  The approximate metric (4b)/(70) satisfies the field equations at the stated order and the higher-order orbit calculation are source-reported here, not rederived as full PDE arguments.
5. **Primary facsimile access.**  German p. 786 of Doc. 21 remains unverified in the two academy scans described above; its content is covered by the complete CPAE English text.  The full corpus was not inventoried in this lane.
