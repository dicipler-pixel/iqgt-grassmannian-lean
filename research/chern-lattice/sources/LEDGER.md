# Weierstrass torus model: narrow source and proof ledger

**Scope.** This note supplies the standard torus/branching and degree facts needed by the announced candidate, with explicit pole charts and the project's Chern sign. It does not replace the independent projector, QGT, computation, or adversarial lanes. It makes no novelty, priority, physical-realism, or universal-wall claim.

## 1. Conventions

Let $\omega_1,\omega_3\in\mathbb C$ satisfy $\operatorname{Im}(\omega_3/\omega_1)>0$ and put

$$L=2\omega_1\mathbb Z+2\omega_3\mathbb Z,\qquad T=\mathbb C/L.$$

This is the DLMF period convention. Also set $\omega_2=-\omega_1-\omega_3$, so the non-lattice half-period classes are represented by $\omega_1,\omega_2,\omega_3$. The torus is oriented by $dx\wedge dy$, where $z=x+iy$; $\mathbb{CP}^1$ is oriented by $du\wedge dv$, where $w=u+iv$. The affine chart $w$ and the chart $\eta=1/w$ at infinity have the standard transition on $w\ne0$.

On the target sphere use

$$\mathbf n(w)=\frac{(2u,2v,1-|w|^2)}{1+|w|^2},\qquad
H=\mathbf n\cdot\boldsymbol\sigma,\qquad P_s=\frac{I+sH}{2},\quad s\in\{\pm1\}.$$

The Berry convention checked here is

$$\Omega^s_{uv}=i\operatorname{Tr}\!\left(P_s[\partial_uP_s,\partial_vP_s]\right),\qquad
C_s=\frac1{2\pi}\int\Omega^s.$$

## 2. Sources actually inspected

### S1. McMullen, *Riemann Surfaces*

C. McMullen, **Course Notes — Harvard University — Math 213b**, dated **28 April 2026**, 183-page author-hosted PDF:
<https://people.math.harvard.edu/~ctm/math213b/home/course/course.pdf>.

* Full PDF SHA-256: `1442374a6f3a389a426d966103adb689e5947e80efb4bcee34b6018383a30406`.
* `pdftotext -layout` output SHA-256: `a91bb883e205b86ac5b406939f1fce088ecb9208675ebf16746db406126608c8`.
* Exact statements read:
  * §3, item 9 on printed p. 18: for a nonconstant proper holomorphic map, $\sum_{f(p)=q}\operatorname{mult}(f,p)$ is independent of $q$ and is called the degree.
  * Theorem 3.1: proper holomorphic maps between Riemann surfaces are precisely finite branched coverings.
  * §3, example 9 on printed p. 20: the Weierstrass $\wp$ function gives a regular proper map $E\to\widehat{\mathbb C}$ of degree $2$ with four branch values.
  * §14, printed p. 121: the degree of a line bundle is the degree of the divisor of any meromorphic section; the same paragraph introduces its first Chern class. On pp. 121–122 the tautological bundle is shown to be $\tau\simeq\mathcal O(-1)$ and $\tau^*\simeq\mathcal O(1)$.

**Access:** full text read; no paywall or statement-level access hole. The overview statement about $\wp$ does not itself list the half-period coordinates or the target normalization, so §§3–5 below prove those details independently.

### S2. NIST Digital Library of Mathematical Functions, Chapter 23

**DLMF Version 1.2.9, release date 15 December 2026**, full HTML and equation-specific TeX endpoints:

* §23.2, <https://dlmf.nist.gov/23.2>: lattice convention (23.2.1), the defining series (23.2.4), periodicity (23.2.9), and $\wp'(\omega_j)=0$, $j=1,2,3$, (23.2.10). The prose in §23.2(ii) says $\wp$ is even and its poles are double with residue zero. Fetched HTML SHA-256: `c466ab70a28f0e9a1c9e7b6eafe8737774d75d878b87945af6c727b7fc6b86f1`.
* §23.3, <https://dlmf.nist.gov/23.3>: $e_j=\wp(\omega_j\mid L)$ (23.3.9) and the differential equation (23.3.10). Fetched HTML SHA-256: `c7bea64659520d9adb5689cd581b09dfb2721488b0fcda017fa1e5952ee264c4`.
* §23.9, <https://dlmf.nist.gov/23.9>: the Laurent series (23.9.2), valid on a punctured disc at the origin. Fetched HTML SHA-256: `0e0c6ead0e88872f9abfe7ce9251f560a0c8d22d44b68a9d96f9789950363656`.
* Homogeneity (23.10.17), <https://dlmf.nist.gov/23.10.E17.tex>: $\wp(cz\mid cL)=c^{-2}\wp(z\mid L)$. TeX SHA-256: `48e25c1625b50032afd0d2f08e138888336bb727a559ee1d87610ab13b278661`.

The equation-level TeX hashes for (23.2.4), (23.2.9), (23.2.10), (23.3.9), and (23.9.2) are pinned in `source_manifest.json`. The full HTML hashes identify the exact fetched bytes; a future page wrapper or release can change and must be re-read rather than silently accepted.

**Access and scope:** all cited formulas and their surrounding text were read; no paywall. DLMF is used for exact formulas, not as a citation for QGT or Chern naturality. The argument-principle count and covering-integral argument below are ordinary proofs supplied here.

## 3. Pole chart and complete ramification locus

**Lemma W1 (regular extension at every pole).** The function $\wp$ descends to a holomorphic map $T\to\mathbb{CP}^1$. At $[0]\in T$, its coordinate in the target chart $\eta=1/w$ is

$$\eta(z)=\frac1{\wp(z)}=z^2\bigl(1+O(z^4)\bigr)=z^2+O(z^6).$$

In particular the extension is holomorphic at the pole and has local multiplicity two there.

**Proof.** DLMF (23.9.2) gives

$$\wp(z)=z^{-2}+\sum_{n=2}^{\infty}c_nz^{2n-2}
=z^{-2}\left(1+c_2z^4+c_3z^6+\cdots\right).$$

Invert the nonzero analytic factor in a sufficiently small disc. Periodicity transports the conclusion to every lattice point. $\square$

For the normalized sphere map, the target infinity chart is exactly

$$\widetilde{\mathbf n}(\eta):=\mathbf n(1/\eta)
=\frac{(2\operatorname{Re}\eta,-2\operatorname{Im}\eta,|\eta|^2-1)}{1+|\eta|^2},
\qquad \widetilde{\mathbf n}(0)=(0,0,-1).$$

This is real analytic at $\eta=0$. Substitution of $\eta(z)$ therefore proves real-analytic regularity of $\mathbf n(\wp(z))$, $H(z)$, and both $P_s(z)$ at the base pole; it is not a coordinate-removable singularity assumed away by normalization.

**Lemma W2 (ramification).** The critical/ramification set of $\wp:T\to\mathbb{CP}^1$ is exactly

$$R=\{[0],[\omega_1],[\omega_2],[\omega_3]\}
=\{[0],[\omega_1],[\omega_3],[\omega_1+\omega_3]\},$$

with respective branch values $\infty,e_1,e_2,e_3$. Each local multiplicity is two. Away from $R$, $\wp$ is a local biholomorphism and, with the orientations in §1, is orientation preserving.

**Independent proof.** At a finite non-lattice point, criticality is $\wp'(z)=0$. The defining series gives $\wp'(z)=-2z^{-3}+O(z)$ near the pole, so $\wp'$ has one triple pole and no other pole on $T$. For every meromorphic $f$ on $T$, integrating $df/f$ around a translated fundamental parallelogram gives $\sum_{p\in T}\operatorname{ord}_p(f)=0$: the logarithmic derivative is periodic, opposite boundary integrals cancel, and the residue theorem applies. Thus $\wp'$ has exactly three zeros counted with multiplicity.

Since $\wp$ is even and $2\omega_j\in L$,

$$\wp'(\omega_j)=\wp'(\omega_j-2\omega_j)
=\wp'(-\omega_j)=-\wp'(\omega_j),$$

so all three distinct non-lattice half-periods are zeros. The zero count forces these zeros to be simple and excludes every other zero. Consequently, at $h=\omega_j$,

$$\wp(z)=e_j+\tfrac12\wp''(h)(z-h)^2+O((z-h)^3),\qquad \wp''(h)\ne0.$$

Together with Lemma W1, these are all four multiplicity-two points. At any other point the complex derivative in the appropriate chart is nonzero; a holomorphic local diffeomorphism has real Jacobian $|\partial f/\partial z|^2>0$. $\square$

DLMF (23.2.10) independently agrees with the three finite derivative zeros. McMullen's degree-two/four-branch-value statement independently agrees with the global count.

## 4. Degree two by a regular-value preimage count

**Lemma W3.** The smooth topological degree of $\wp:T\to\mathbb{CP}^1$ is $+2$ for the orientations in §1.

**Proof.** Choose $a\in\mathbb C\setminus\{e_1,e_2,e_3\}$. The function $\wp-a$ has only the double pole at $[0]$. The same parallelogram argument used above therefore gives exactly two zeros counted with multiplicity. None lies in $R$, so both are simple. Hence $a$ has two preimages; at each, $\wp$ is an orientation-preserving local diffeomorphism, hence has local degree $+1$. The regular-value formula for topological degree gives $\deg\wp=1+1=2$. Alternatively, the four fiber types are $\{a\}$ with two simple preimages and $\{\infty,e_1,e_2,e_3\}$ with one double preimage, agreeing with McMullen's definition of proper holomorphic degree. $\square$

This proof uses no finite-grid evidence and no identification of the torus with a relabelled sphere.

## 5. Pullback curvature and the signed integer

**Lemma C1 (degree integration on an oriented branched cover).** For every smooth $2$-form $\alpha$ on $\mathbb{CP}^1$,

$$\int_T\wp^*\alpha=2\int_{\mathbb{CP}^1}\alpha.$$

**Proof.** Let $B=\{\infty,e_1,e_2,e_3\}$ and $Y=\mathbb{CP}^1\setminus B$. By Lemmas W2–W3, $\wp:\wp^{-1}(Y)\to Y$ is a two-sheeted covering whose sheets are orientation-preserving local diffeomorphisms. A target partition of unity reduces the integral identity to evenly covered neighbourhoods; there it is the sum of two equal chart integrals. The deleted branch values and their finitely many preimages have two-dimensional measure zero, so deleting them changes neither integral. $\square$

The target eigenline is literally pulled back: $\operatorname{Ran}P_s\circ\wp=\wp^*(\operatorname{Ran}P_s)$, and Berry curvature commutes with this pullback in any smooth local frame. It remains to fix the target sign. Direct exact differentiation gives

$$\Omega^s_{uv}=-\frac{2s^3}{(1+|w|^2)^2}
=-\frac{2s}{(1+|w|^2)^2}\qquad(s=\pm1).$$

Therefore

$$\frac1{2\pi}\int_{\mathbb{CP}^1}\Omega^s
=-\frac{s}{\pi}\int_0^{2\pi}\!\!\int_0^\infty
\frac{r\,dr\,d\phi}{(1+r^2)^2}
=-s,$$

because $\int_0^\infty r(1+r^2)^{-2}dr=1/2$. Lemma C1 yields the exact signed result

$$\boxed{C_s[\wp]=-2s,\qquad s\in\{\pm1\}.}$$

This also agrees with S1's bundle sign: $H(1,w)=(1,w)$ identifies the $s=+1$ eigenline with the tautological line $\tau\simeq\mathcal O(-1)$; the complementary $s=-1$ eigenline has the opposite degree.

For the previous smooth degree-one sphere map $\gamma$,

$$\int_T(\gamma\circ\wp)^*\Omega^s
=\int_T\wp^*(\gamma^*\Omega^s)
=2\int_{\mathbb{CP}^1}\gamma^*\Omega^s
=-4\pi s,$$

so $C_s[\gamma\circ\wp]=-2s$ as well. No sign is inherited merely from the phrase “degree two”.

## 6. Exact scope at the singular locus and for the fold

At every point of $R$, $d\wp=0$ in regular source and target charts. Thus the unfolded map $\mathbf n\circ\wp$ has differential **rank zero** at all four ramification points. Its pullback metric is the zero bilinear form there; no independent retained tangent direction exists, and none should be claimed. This is nevertheless a genuine metric degeneration because the bundle formulas are regular through the same charts and $H^2=I$ gives eigenvalues $-1,+1$ and cross-gap $2$ everywhere.

On $|\wp|=1$, away from $R$, the previous radial sphere calculation gives for the folded map

$$g_{\gamma\circ\wp}=\frac{576}{5329}
\left(\operatorname{Im}\frac{d\wp}{\wp}\right)^2.$$

This has rank one: along a nonzero tangent to the smooth level curve $|\wp|=1$, $\operatorname{Im}(d\wp/\wp)\ne0$, while the radial direction is killed. At any intersection with $R$, the rank is instead zero. If a model requires the entire fold locus to avoid ramification, homogeneity gives

$$\wp_{aL}(az)=a^{-2}\wp_L(z).$$

Choose $a>\max\{1,\sqrt{\max_j|e_j|}\}$. Then every finite critical value of $\wp_{aL}$ has modulus $|e_j|/a^2<1$, so the unit-modulus fold locus avoids all finite ramification points (and it never meets the pole value $\infty$). This only specifies the rank on the stated loci; it does not classify the topology of the level curves.

## 7. Boundaries

* **Sourced standard results:** S1's proper-degree and $\mathcal O(-1)$ statements; S2's Weierstrass formulas.
* **Ordinary proofs here:** the pole and ramification charts, exact zero count, regular-value degree, covering integration, signed charge, and scaling consequence.
* **Exact computation only:** `verify_sources.py` checks finite/rational matrix identities, the target pole substitution, the signed target curvature and radial integral, plus all reviewed source hashes. It does **not** prove transcendental periodicity by sampling.
* **Not supplied by this lane:** the complete independent QGT derivation, adversarial edge-by-edge audit, or Lean formalization of $\wp$. Those remain with their dedicated lanes.
* The base here is a complex parameter torus $\mathbb C/L$. Calling it a Brillouin or spatial torus requires a separate physical interpretation of the Hamiltonian; the mathematics alone does not supply microscopic tight-binding realism.
* No wall, gap closing, Chern jump, or charge exchange is invoked by this static model.

## 8. Reproduction

From the member root `.ultramath/smxt45yqa/m7/`:

```bash
# Rebuild the reviewed cache if needed (network and pdftotext required).
bash research/chern-lattice/sources/fetch_sources.sh

# Verify the exact reviewed bytes and exact finite/rational identities.
PYTHONDONTWRITEBYTECODE=1 python3 \
  research/chern-lattice/sources/verify_sources.py \
  --source-dir .scratch/sources \
  --output research/chern-lattice/sources/verification.json
```

The checked run used Python 3.12.14 and SymPy 1.14.0, exited 0, and passed **58 assertions**. See `verification.json` and `REPRODUCIBILITY.md` for hashes and the exact status. No Lean process was run for this source lane.
