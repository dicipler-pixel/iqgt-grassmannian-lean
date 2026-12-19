# E2 report — Einstein’s 1905 light quanta, Brownian motion, and mass–energy papers

## 1. Outcome and coverage boundary

This lane covers the three assigned papers, not Einstein’s complete corpus. I read the complete page-marked German text of all 32 journal pages (17 + 12 + 3) in a transcription made from first-edition scans, pinned two independent sets of complete facsimiles, checked every retained displayed formula against at least one independent transcription/OCR witness, and independently recomputed the algebraic/numerical results described below. The transcription was a reading aid, not evidence by itself: its own receipt says that it has had no human final review. The facsimiles and the 1965 Arons–Peppard translation are retained as witnesses.

**Lean result:** 13 independently compiled theorems in namespace `EinsteinSteps.E2`, using Lean 4.35.0, with no `sorry`, `native_decide`, `admit`, or custom axioms. Every `#print axioms` output is within `{propext, Classical.choice, Quot.sound}`. These are narrowly stated mathematical cores, not a claim that all physics in the three papers has been formalized.

The most consequential audit findings are:

1. Light-quanta §2 contains a factor-of-ten numerical inconsistency if the printed constants are used literally. See §7 below; I do not silently repair it.
2. The printed stopping-potential example on p. 146 has a false exponent, $\Pi 10^7=4.3$ V; the internally consistent result is $\Pi10^{-8}=4.3385$ V.
3. Brownian §3’s algebraic determination of $D$ needs a nondegenerate density gradient: at $K=\nu_x=0$, the two equilibrium equations hold for every $D$. The Lean theorem makes $\nu_x\ne0$ and $6\pi kP\ne0$ explicit.
4. The 1905 mass–energy paper does not print or prove unrestricted $E_0=mc^2$. It obtains an exact two-frame kinetic-energy difference, then drops fourth-and-higher-order terms and infers the low-speed mass loss $\Delta m=L/V^2$. The generalization to every energy-transfer mechanism and the conditional statement that radiation transfers inertia are further assertions, not new derivations in this paper.
5. The source’s $\lambda_x$ is a **one-coordinate RMS displacement**, not the three-dimensional RMS distance. The latter is $\sqrt3\lambda_x$ under the paper’s independent-coordinate argument.

Status tags below mean:

- **LEAN** — the stated mathematical core is proved in one of the two final Lean files.
- **CHECKED** — independently derived by written algebra/calculus or by `scripts/numeric_checks.py`; not necessarily Lean-formalized.
- **INPUT** — a premise Einstein takes from an earlier paper, a model assumption, or a phenomenological assertion; not misreported here as a theorem proved in this lane.
- **GAP** — not yet formally proved; the exact missing statement is given.
- **ERROR** — a printed relation fails a direct internal/numerical check or needs an explicit correction.

No IQGT/layered-QGT mapping or novelty claim is made. The modern pre-Brownian formalization is **Lean strengthening**, not evidence that Einstein used modern stochastic-process definitions. Primary-text restrictions and prior-art limitations are listed separately in §9.

## 2. Exact editions, identifiers, full-text witnesses, and hashes

### 2.1 Bibliographic identity

| Paper | Original first edition and DOI | Schilpp / CP identifiers | Printed dates |
|---|---|---|---|
| *Über einen die Erzeugung und Verwandlung des Lichtes betreffenden heuristischen Gesichtspunkt* | *Annalen der Physik*, series 4, **17** (whole series **322**), no. 6, 132–148 (1905), DOI `10.1002/andp.19053220607` | Schilpp **7**; CP **2**, Doc. **14**, German pp. 149–166; Anna Beck English supplement, Doc. 14, pp. 86–103 | Dated Bern, 17 March; received 18 March; published 9 June 1905 |
| *Über die von der molekularkinetischen Theorie der Wärme geforderte Bewegung von in ruhenden Flüssigkeiten suspendierten Teilchen* | *Annalen der Physik*, series 4, **17** (whole series **322**), no. 8, 549–560 (1905), DOI `10.1002/andp.19053220806` | Schilpp **8**; CP **2**, Doc. **16**, German pp. 224–236; Beck English supplement, Doc. 16, pp. 123–134 | Dated May; received 11 May; published 18 July 1905 |
| *Ist die Trägheit eines Körpers von seinem Energieinhalt abhängig?* | *Annalen der Physik*, series 4, **18** (whole series **323**), no. 13, 639–641 (1905), DOI `10.1002/andp.19053231314` | Schilpp **10**; CP **2**, Doc. **24**, German pp. 312–315; Beck English supplement, Doc. 24, pp. 172–174 | Dated September; received 27 September; published 21 November 1905 |

The document/page identifiers above are corroborated by the source receipts. Schilpp numbers are corroborated by a bibliographic publication index, but I did **not** inspect Schilpp’s printed bibliography directly; they are therefore not counted as independently primary-verified IDs.

### 2.2 First-edition facsimiles actually downloaded

All three Augsburg URLs returned complete PDFs: respectively 17, 12, and 3 pages. They have image-only text layers, so `pdftotext` cannot substitute for reading them.

| Paper | Source URL | SHA-256 |
|---|---|---|
| Light quanta | `https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_17_132-148.pdf` | `821713e37cf853772c2119267bf3ea763742abd24f88c7f597ebc9f852c78c9d` |
| Brownian motion | `https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_17_549-560.pdf` | `d16864c312d1e40974de766b05dac15f08b2a5e3bcf27febedaf86406d679f02` |
| Mass–energy | `https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_18_639-641.pdf` | `f89d9e95ceda0f2e574f631a176336abf54b426cd6e3a4910eab5e9637bba143` |

Independent Bell & Howell/UMI/Internet Archive scan derivatives were also downloaded. Their digests equal the independently published receipt values:

| Paper | Mirror URL and IA item | SHA-256 |
|---|---|---|
| Light quanta | `https://annus-mirabilis.com/papers/pdfs/ap-17-132.pdf`; IA `sim_annalen-der-physik_1905_17_1` | `494f074dcb7e7def98f16c0196cd01f096b63a924704d53d46ef4f718b54f79e` |
| Brownian motion | `https://annus-mirabilis.com/papers/pdfs/ap-17-549.pdf`; IA `sim_annalen-der-physik_1905_17_3` | `0192ff57013a2adc564d98f9e4256e65d1595634c1e0b30ae38313c415dd3507` |
| Mass–energy | `https://annus-mirabilis.com/papers/pdfs/ap-18-639.pdf`; IA `sim_annalen-der-physik_1905_18_3` | `c4770702edca3047c324a92cc0a008e27355c236b3e5e0a87d75eea630ab5f19` |

The page-marked German and English witness files and their SHA-256 values are in `sources/VIEW_SHA256SUMS`; source-receipt hashes are in `sources/RECEIPT_SHA256SUMS`. The full 1965 English translation by A. B. Arons and M. B. Peppard, *American Journal of Physics* 33 (1965), 367–374, was fetched from `https://www.informationphilosopher.com/solutions/scientists/einstein/AJP_1905_photon.pdf`; its SHA-256 is `d940e92c801ac29034c892fee439f16d5e345fd6dc06e5f0b11c4c4e662e0a5e`. It is a later translation witness, not the 1905 original.

## 3. Notation and normalization review

- In the light paper, $N$ is the number of molecules in one gram-equivalent, $R$ the molar gas constant, and $\beta$ the spectral/temperature constant—not a velocity ratio. The per-electron quantum is $(R/N)\beta\nu$. For the Lean algebra only, I abbreviate $h=(R/N)\beta$. The gram-equivalent equations instead use $R\beta\nu$, $E$ for the charge of a gram-equivalent of a univalent ion, and $P'$ for the corresponding work term. One must not insert an extra $N$ into $j=L/(R\beta\nu)$ or $\Pi E=R\beta\nu-P'$.
- $\Pi$ is the **positive stopping-potential magnitude**, and $\varepsilon$ is the electron’s charge in Einstein’s phrase “electric mass.” $\Pi\varepsilon=\frac RN\beta\nu-P$ is the per-electron equation. $\Pi E=R\beta\nu-P'$ is the gram-equivalent equation. These two normalizations must not be conflated.
- In Brownian motion, $P$ is a particle **radius**, $k$ is dynamic viscosity, and $\nu$ is number density. These symbols have different meanings from those in the light paper. Einstein’s $\overline{x^2}$ is one dimensional. The three-dimensional result uses $\lambda_x\sqrt3$.
- In the mass–energy paper, $V$ is light speed, $v$ the signed relative observer speed, $\varphi$ the propagation angle in the body’s rest frame, and $E_i,H_i$ are energies in the rest and moving descriptions. I use the dimensionless ratio $\beta=v/V$ only in the mass–energy Lean section; this is unrelated to the light-paper spectral $\beta$.
- Einstein’s `lg` is used as a natural logarithm in these thermodynamic formulas; treating it as base 10 would break $dS=dE/T$ and the entropy differential relations.
- There is no metric, inverse metric, Christoffel symbol, or GR signature convention in this lane. No GR claim is smuggled into these artifacts.

## 4. Light quanta: complete section and derivation map

### Opening, pp. 132–133 — **INPUT**

Einstein explicitly offers a heuristic picture: light energy can be treated as finitely many localized quanta, indivisible in propagation and emitted/absorbed as wholes. He expressly preserves the success of continuous wave theory for diffraction, reflection, refraction, and dispersion. This is not a deduction that wave theory is false, nor a claim that every optical observation requires particle-like light.

### §1, pp. 133–136: classical equilibrium and the divergent spectrum — **CHECKED**

The dynamical-equilibrium inputs are (i) mean resonator energy $\bar E=(R/N)T$ and (ii) Planck’s resonator/radiation relation $\bar E_\nu=(L^3/(8\pi\nu^2))\rho_\nu$. Eliminating $\bar E_\nu$ gives

$$\rho_\nu=\frac RN\frac{8\pi\nu^2}{L^3}T.$$

Consequently, for fixed positive $R,N,T,L$,

$$\int_0^\infty\rho_\nu\,d\nu=\frac RN\frac{8\pi}{L^3}T\int_0^\infty\nu^2d\nu=\infty.$$

The divergence is immediate from $\int_0^a\nu^2d\nu=a^3/3\to\infty$. The two equilibrium relations are **INPUT**, not rederived from Maxwell/electron theory here. A finite frequency window would evade this global integral only by changing the premise that resonators of all relevant frequencies are present.

### §2, pp. 136–137: Planck formula and low-frequency limit — **CHECKED + ERROR**

Starting with the supplied Planck law $\rho_\nu=\alpha\nu^3/(e^{\beta\nu/T}-1)$, put $x=\beta\nu/T$. For $x\to0$, $e^x-1=x+O(x^2)$, hence

$$\rho_\nu=\frac{\alpha\nu^3}{x(1+O(x))}=\frac\alpha\beta\nu^2T(1+O(x)),$$

which reproduces the displayed low-frequency/high-temperature form. Comparing with §1 gives

$$\frac RN\frac{8\pi}{L^3}=\frac\alpha\beta,
\qquad N=\frac\beta\alpha\frac{8\pi R}{L^3}.$$

The algebra is correct. The displayed numerical evaluation is not consistent with the other cgs examples in these papers. With $R=8.31\times10^7$ erg mol$^{-1}$K$^{-1}$, $L=3\times10^{10}$ cm/s, $\alpha=6.10\times10^{-56}$, and $\beta=4.866\times10^{-11}$,

$$N=6.17048625006\times10^{22},\qquad 1/N=1.62061782406\times10^{-23}\ \mathrm g,$$

not Einstein’s $6.17\times10^{23}$ and $1.62\times10^{-24}$ g. Using $\alpha=6.10\times10^{-57}$ instead gives exactly the printed pair. Both the page-marked transcription and the independent 1965 scan read $10^{-56}$. I therefore retain an **ERROR: factor-ten exponent/numerical inconsistency**, with $10^{-57}$ identified only as an explicit candidate correction. This finding does not alter the symbolic coefficient comparison or the later light-quantum relation $(R/N)\beta\nu$.

### §3, pp. 137–139: entropy from the blackbody law — **CHECKED**

The variational conditions $\delta\int\varphi\,d\nu=0$ and $\delta\int\rho\,d\nu=0$ yield, via one frequency-independent multiplier $\lambda$,

$$\int_0^\infty(\partial_\rho\varphi-\lambda)\delta\rho\,d\nu=0
\quad\Longrightarrow\quad \partial_\rho\varphi=\lambda.$$

For $v=1$ and reversible heating, $dS=\partial_\rho\varphi\,dE=dE/T$, so $\partial_\rho\varphi=1/T$. The converse integration needs the stated boundary condition $\varphi(0,\nu)=0$. The Euler–Lagrange step assumes the standard regularity needed to pass from arbitrary $\delta\rho$ to pointwise equality; this is a **GAP** if a fully variational Lean proof is demanded, not a counterexample.

### §4, p. 139: Wien-regime entropy and volume dependence — **CHECKED**

Wien’s law $\rho=\alpha\nu^3e^{-\beta\nu/T}$ gives

$$\frac1T=-\frac1{\beta\nu}\ln\frac\rho{\alpha\nu^3}.$$

Integrating $\partial_\rho\varphi=1/T$ and using $\varphi(0,\nu)=0$ gives

$$\varphi=-\frac\rho{\beta\nu}\left(\ln\frac\rho{\alpha\nu^3}-1\right).$$

Direct differentiation verifies the integral:

$$\partial_\rho\varphi=-\frac1{\beta\nu}\ln\frac\rho{\alpha\nu^3}=\frac1T.$$

With $E=v\rho\,d\nu$ and $S=v\varphi\,d\nu$, subtraction at volumes $v,v_0$ cancels every $\nu$-dependent constant:

$$S-S_0=\frac E{\beta\nu}\ln(v/v_0).$$

The restriction to sufficiently low density/high $\nu/T$ is essential; Einstein explicitly says Wien’s law is not exact generally.

### §5, pp. 140–142: Boltzmann probability and independent points — **INPUT + CHECKED**

For noninteracting systems, entropy additivity and multiplicative probabilities give a common logarithmic form, hence $S-S_0=(R/N)\ln W$. A full functional-equation proof requires regularity Einstein does not state. For $n$ independent, homogeneous points, $W=(v/v_0)^n$, hence

$$S-S_0=R(n/N)\ln(v/v_0).$$

The printed footnote differential misses a factor $T$: $-d(E-TS)=p\,dv=T\,dS=R(n/N)\,dv/v$ should have $R(n/N)T\,dv/v$, as follows from the ideal-gas/osmotic relation and the preceding entropy equation. See §7.

### §6, pp. 142–144: effective independent energy elements — **CHECKED**

Rewrite the §4 result as

$$S-S_0=\frac RN\ln\left[(v/v_0)^{NE/(R\beta\nu)}\right],$$

so Boltzmann comparison gives $W=(v/v_0)^{NE/(R\beta\nu)}$. The exponent has precisely the form of the number $E/((R/N)\beta\nu)$ of energy elements of size $(R/N)\beta\nu$. This supports Einstein’s limited conclusion “as if” in thermal respects within Wien’s regime; it does not by itself prove local particle trajectories or a universal photon dynamics.

The average-energy ratio can be evaluated exactly. Set $a=\beta/T$. Then $\int_0^\infty\nu^3e^{-a\nu}d\nu=6/a^4$ and $\int_0^\infty\nu^2e^{-a\nu}d\nu=2/a^3$. Therefore

$$\frac{\int\alpha\nu^3e^{-a\nu}d\nu}
{\int(N/(R\beta\nu))\alpha\nu^3e^{-a\nu}d\nu}
=\frac{6\alpha a^{-4}}{(N\alpha/(R\beta))\,2a^{-3}}=3\frac{R}{N}T.$$

My original reading check confirms the resulting $3(R/N)T=3RT/N$. This is twice the preceding molecular translational value $(3/2)(R/N)T$, not the same value.

### §7, p. 144: Stokes’s rule — **LEAN**

Under one absorbed quantum per elementary process and no continuous energy source,

$$\frac RN\beta\nu_2\le\frac RN\beta\nu_1
\quad\Longrightarrow\quad\nu_2\le\nu_1,$$

since $(R/N)\beta>0$. Lean: `stokes_frequency_le`. Einstein himself allows departures when multiple input quanta feed one output quantum or the radiation is outside the energetic regime described by Wien’s law. Proportionality of weak emitted intensity and absence of a lower intensity threshold are consequences of the independent-elementary-process model, not consequences of the inequality alone.

### §8, pp. 145–147: photoelectric equation and its limits — **LEAN + CHECKED + ERROR**

The ideal model assumes full transfer of one quantum to one electron, excitation immediately at the surface in the normal direction, no interior kinetic loss, and work $P$ to escape. Its maximum kinetic energy is

$$\frac RN\beta\nu-P.$$

At the just-stopping positive potential,

$$\Pi\varepsilon=\frac RN\beta\nu-P
\qquad\text{or}\qquad \Pi E=R\beta\nu-P'.$$

With $h=(R/N)\beta$ and per-electron $W=P$, `stoppingEnergy_sub` proves

$$S(\nu_1)-S(\nu_2)=h(\nu_1-\nu_2),$$

so changing the substance changes the intercept but not the slope. `frequency_eq_work_div_of_stoppingEnergy_eq_zero` gives the ideal threshold $\nu_0=W/h$, and `stoppingEnergy_pos_iff` proves $S>0\iff\nu>W/h$. These threshold statements are algebraic corollaries, not new quotations attributed to Einstein, and say nothing about yield below/above threshold.

The independent numerical check at $P'=0$, $\nu=1.03\times10^{15}$, $E=9.6\times10^3$ gives

$$\Pi=4.3384951875\times10^8,\qquad \Pi10^{-8}=4.3384951875\ \mathrm V.$$

The printed $\Pi10^7=4.3$ V is therefore an **ERROR**; it also conflicts with the preceding sentence’s $\Pi10^{-8}$ conversion. The corrected relation reproduces his order-of-magnitude statement.

Einstein next says velocity distribution is intensity-independent and electron number proportional to intensity **if each quantum acts independently**. These are not proved by the linear stopping equation. If full one-quantum transfer is relaxed, the displayed relation becomes $\Pi E+P'\le R\beta\nu$; for inverse cathodoluminescence he writes $\Pi E+P'\ge R\beta\nu$. The latter sentence’s printed $PE$ should be $\Pi E$ (§7).

### §9, pp. 147–148: gas ionization — **CHECKED**

One absorbed effective quantum per ionized molecule implies $J\le R\beta\nu$ per gram-equivalent. With maximum effective air wavelength $1.9\times10^{-5}$ cm, $\nu=L/\lambda$ gives

$$R\beta\nu=6.38470421053\times10^{12}\ \mathrm{erg/gram\text{-}equivalent},$$

matching $6.4\times10^{12}$. Stark’s approximately 10 V bound corresponds to the separately stated $9.6\times10^{12}$; these are consistent only as order-of-magnitude bounds, not an exact equality.

Under unit ionization yield and negligible absorption not accompanied by ionization,

$$j=\frac{L}{R\beta\nu}.$$

The formula says nothing about a material with significant non-ionizing absorption or sub-unit yield; the source expressly restricts its applicability.

## 5. Brownian motion: complete section and derivation map

### §1, pp. 549–551: suspended-particle osmotic pressure — **INPUT**

At great dilution and with suspension volume small compared with $V^*$, Einstein assigns suspended particles osmotic pressure just like dissolved molecules. He cautions that his argument presupposes the molecular theory of heat and that he is not claiming every suspension behaves identically beyond these hypotheses.

### §2, pp. 551–554: configuration integral and free energy — **CHECKED + INPUT**

The configuration assumptions are: a homogeneous liquid, no external forces, sufficiently independent particle motions, great dilution, and equal probabilities for equal-sized allowed configuration regions. If $J$ is position/volume independent,

$$B=\int J\,dx_1\ldots dz_n=JV^{*n},$$

so $F=-(RT/N)(\ln J+n\ln V^*)$ and

$$p=-\frac{\partial F}{\partial V^*}=\frac{RT}{V^*}\frac nN=\frac{RT}{N}\nu.$$

The chain rule/differentiation is directly checked. The earlier-paper probabilistic free-energy formula is **INPUT**, as Einstein himself notes; no claim is made here that that foundation has been reproved.

### §3, pp. 554–556: Stokes drag and diffusion coefficient — **LEAN**

Thermodynamic equilibrium gives

$$K\nu=\frac{RT}{N}\nu_x,$$

while balancing Stokes drift against diffusion gives

$$\frac{\nu K}{6\pi kP}=D\nu_x.$$

Substitute the first into the second:

$$\frac{RT}{N}\frac{\nu_x}{6\pi kP}=D\nu_x.$$

For $\nu_x\ne0$ and $6\pi kP\ne0$ this yields

$$D=\frac{RT}{N}\frac1{6\pi kP}.$$

Lean: `diffusionCoefficient_of_equilibria`. The nonzero-gradient hypothesis is logically relevant: $K=0,\nu_x=0$ satisfies both equilibrium equations for **every** $D$. The reported coefficient is therefore the nondegenerate physical case, not an identity obtainable for all equilibrium states without qualification.

### §4, pp. 556–559: fluctuations, diffusion, and mean-square displacement — **CHECKED + LEAN + GAP**

Einstein assumes distinct particles independent, successive displacements in intervals $\tau$ independent provided the intervals are not chosen too small, a normalized symmetric jump density $\varphi(\Delta)=\varphi(-\Delta)$ concentrated at small $|\Delta|$, and small-time/small-displacement Taylor truncation. His balance is

$$f(x,t+\tau)=\int f(x+\Delta,t)\varphi(\Delta)\,d\Delta.$$

Expanding and dropping the terms he identifies as small, the odd terms vanish by symmetry and

$$\frac{\partial f}{\partial t}=D\frac{\partial^2f}{\partial x^2},
\qquad D=\frac1\tau\int_{-\infty}^{\infty}\frac{\Delta^2}{2}\varphi(\Delta)d\Delta.$$

These are approximation hypotheses, not an exact claim that an arbitrary jump kernel obeys the PDE with all Taylor terms discarded. A fully measure-theoretic Chapman–Kolmogorov and remainder estimate remains a **GAP**:

> For precisely stated moment, localization, temporal-scale, and differentiability hypotheses on $f,\varphi$, bound the difference between the jump balance and the displayed diffusion approximation by the neglected Taylor/short-time remainder.

Einstein then gives the point-source solution

$$f(x,t)=\frac{n}{\sqrt{4\pi D}}\frac{e^{-x^2/(4Dt)}}{\sqrt t}
=\frac{n}{\sqrt{4\pi Dt}}e^{-x^2/(4Dt)}$$

for $D>0,t>0$, with initial point concentration and $\int f(x,t)\,dx=n$. Since $\sqrt{4\pi D}\sqrt t=\sqrt{4\pi Dt}$ and, with $a=1/(4Dt)$,

$$\int_{-\infty}^{\infty}e^{-x^2/(4Dt)}dx
=\int_{-\infty}^{\infty}e^{-ax^2}dx=\sqrt{\pi/a}=\sqrt{4\pi Dt},$$

direct integration gives $\int f\,dx=n\sqrt{4\pi Dt}/\sqrt{4\pi Dt}=n$. That conservation calculation is therefore **CHECKED**, but it is not a separately compiled theorem. Direct PDE verification is likewise outside the compiled build; the precise remaining Lean statement is

> `deriv (fun t => n / √(4πD) * (exp (-x²/(4Dt)) / √t)) t = D * iteratedDeriv 2 (fun x => n / √(4πD) * (exp (-x²/(4Dt)) / √t)) x`, for `D>0,t>0`, together with `∫ x, f x t = n`.

For the moment, the final Lean file uses a modern pre-Brownian process $B_t$ with centered Gaussian law and $\operatorname{Var}(B_t)=t$. Setting $X_t=\sqrt{2D}B_t$ for $D\ge0$ gives, by `preBrownian_variance` and `meanSquare_displacement`,

$$\mathbb E[X_t]=0,\qquad \mathbb E[X_t^2]=2Dt.$$

This proves the exact one-coordinate moment in the modern Gaussian model; it is not a claim to have Lean-verified Einstein’s entire jump-kernel approximation. For independent centered coordinates, variances add, so $\mathbb E[X^2+Y^2+Z^2]=6Dt$, whose square root is $\sqrt3\sqrt{2Dt}$. This coordinate-independence step is **CHECKED**, not a separately named Lean theorem.

### §5, pp. 559–560: measurable RMS formula and Avogadro inversion — **LEAN + CHECKED**

From $\lambda_x=\sqrt{2Dt}$ and the §3 coefficient,

$$\lambda_x^2=2\frac{RT}{N}\frac1{6\pi kP}t
=t\frac{RT}{N}\frac1{3\pi kP},$$

so for $t\ge0$, `rms_displacement_elimination` proves

$$\lambda_x=\sqrt t\sqrt{\frac{RT}{N}\frac1{3\pi kP}}.$$

For $\lambda_x\ne0$, rearranging the squared equation gives

$$N=\frac{t}{\lambda_x^2}\frac{RT}{3\pi kP}.$$

The numerical example uses **diameter** $0.001$ mm, hence $P=5\times10^{-5}$ cm (not $10^{-4}$ cm), $T=290.15$ K, $k=1.35\times10^{-2}$, $N=6\times10^{23}$. Independently:

$$\lambda_x(1\,\mathrm s)=0.7947833\ \mu\mathrm m,\qquad
\lambda_x(60\,\mathrm s)=6.1563648\ \mu\mathrm m,$$

reproducing Einstein’s rounded $0.8\,\mu$m and approximately $6\,\mu$m.

## 6. Mass–energy: the actual three-page argument

### Imported transformation law, p. 639 — **INPUT**

From his earlier electrodynamics paper §8 Einstein imports, without rederiving here, the energy of one plane-light pulse:

$$l^*=l\frac{1-\beta\cos\varphi}{\sqrt{1-\beta^2}},
\qquad \beta=v/V,\quad |\beta|<1.$$

The light-speed principle and relativity principle are also inputs. The earlier paper’s $\phi$ convention is retained: the second pulse is oppositely directed, so its cosine changes sign.

### Exact two-frame subtraction, pp. 640–641 — **LEAN**

The two emitted pulses have rest-frame energies $L/2$ each. Energy conservation gives

$$E_0=E_1+L,$$

and, after summing the two transformed energies,

$$H_0=H_1+\frac{L}{\sqrt{1-\beta^2}}.$$

Thus the angle drops out (`opposite_pulse_transformedEnergy`) and exact algebra gives

$$(H_0-E_0)-(H_1-E_1)
=L\left(\frac1{\sqrt{1-\beta^2}}-1\right),$$

proved by `emission_energy_difference`. If the same arbitrary additive offset $C$ applies before and after, $H_i-E_i=K_i+C$, then

$$K_0-K_1=L(\gamma-1),\qquad\gamma=(1-\beta^2)^{-1/2},$$

proved by `kineticEnergy_drop_of_same_offset`. The statement that $C$ does not change during emission is an **INPUT**; it is not derived merely from renaming the energy zero.

### Low-speed truncation — **LEAN**

Set $s=\sqrt{1-\beta^2}$. For $|\beta|<1$, `lorentzFactor_sub_second_order` proves the exact residual identity

$$\gamma-1-\frac{\beta^2}{2}
=\beta^4\frac{2+s}{2s(1+s)^2}.$$

Near $\beta=0$, $s\to1$, so the bracketed coefficient tends to $3/8$; this explains “neglect fourth and higher orders” and prevents mistaking $L\beta^2/2$ for the exact kinetic drop. For example, at $\beta=1/2$, the exact coefficient is $\gamma-1=0.1547005384$, whereas the truncated coefficient is $0.125$; the residual is $0.0297005384$, matching the displayed $\beta^4$ formula.

Einstein then sets $K_0-K_1=Lv^2/(2V^2)$. Independently, using $K_i=m_iv^2/2$ at the same $v\ne0$,

$$(m_0-m_1)\frac{v^2}{2}=\frac{L}{V^2}\frac{v^2}{2}
\quad\Longrightarrow\quad m_0-m_1=\frac{L}{V^2}.$$

`mass_loss_of_truncated_drop` proves precisely this conditional algebraic step, including $v\ne0$. It does not assert exact equality with $L(\gamma-1)$ after truncation.

### What follows and what does not, p. 641 — **INPUT**

Einstein’s literal derived conclusion is that a body emitting energy $L$ as radiation loses mass $L/V^2$ **to the stated approximation**. He then says it is “obviously inessential” that the energy was removed specifically as radiation and generalizes to other energy changes; this is an additional physical assertion, not another equation derived by the two-pulse calculation.

He writes that mass is a measure of energy content and, with $V=3\times10^{10}$ cm/s, the same-direction change is $L/(9\times10^{20})$ g when $L$ is in erg. Algebraically $V^2=9\times10^{20}$ cm²/s² agrees. He closes with a possible radium-salt test and the conditional assertion that, if the theory agrees with facts, radiation transfers inertia between emitting and absorbing bodies. None of these closes is a proof of the modern rest-energy equation $E_0=mc^2$ for an arbitrary body, of relativistic total energy at all speeds, or of nuclear-reaction data. Attributing those stronger statements to the three printed pages would be anachronistic strengthening.

## 7. Corrections and discrepancies ledger

The source receipt’s proposed corrections were independently checked against the surrounding algebra. “Proposed” means not silently inserted into quotations.

| Location | Printed | Checked correction/status |
|---|---|---|
| Light §2, p. 136/137 | $\alpha=6.10\times10^{-56}$ followed by $N=6.17\times10^{23}$ | **New independent numerical discrepancy:** displayed inputs give $6.170486\times10^{22}$ with the same cgs $R,L$ that reproduce the later examples. $\alpha=6.10\times10^{-57}$ would repair both $N$ and $1/N$. Original exponent is retained in the text. |
| Light §3 footnote/notation, p. 135 | $A$ resp. $x$ | Proposed $A$ resp. $\alpha$; this matches the notation used in the Fourier discussion. |
| Light §5 thermodynamic footnote, p. 142 | $R(n/N)\,dv/v$ | Must be $R(n/N)T\,dv/v$ to match $T\,dS$ and ideal-gas/osmotic dimensions. |
| Light §7, p. 144 | “Bezeichnung” | Proposed “Beziehung”; linguistic only, no equation change. |
| Light §8, p. 146 | $\Pi10^7=4.3$ V | Must be $\Pi10^{-8}\approx4.3385$ V; independently recomputed. |
| Light §8, p. 147 | $PE$ much greater than $R\beta\nu$ | Proposed $\Pi E$; required by the immediately preceding cathodoluminescence inequality. |
| Light §1, p. 133 | “Raumes” | Proposed “Raume”; grammatical, no mathematical effect. |
| Light §5, p. 142 | “nachdem” | Proposed “nach dem”; linguistic only. |
| Brownian §2, p. 552 | first differential has $dz'_2$ | Must be $dz'_1$ to describe the first particle’s primed region. |
| Brownian §4, p. 557 | $\varphi(x)=\varphi(-x)$ | The jump variable is $\Delta$, so $\varphi(\Delta)=\varphi(-\Delta)$; this is the symmetry used to kill odd terms. |
| Brownian §4, p. 558 | “X-Koordinaten … gewachsen ist” | Proposed singular “X-Koordinate”; grammatical. |
| Mass–energy | — | No mathematical misprint identified. Approximation versus exactness must nevertheless be marked. |

## 8. Lean artifacts, exact commands, logs, and axiom checks

Final artifacts use namespace `EinsteinSteps.E2`.

### 8.1 `Lean/Algebra.lean`

SHA-256: `874266691eb64147fd23ec73008f4b144c0a9809bc141c816f9f4128c5865533`

- `stokes_frequency_le` (lines 24–32): cancels positive quantum scale.
- `stoppingEnergy_sub` (35–38): universal stopping-line slope.
- `frequency_eq_work_div_of_stoppingEnergy_eq_zero` (40–46): ideal threshold.
- `stoppingEnergy_pos_iff` (48–52): positive stopping energy above threshold.
- `lorentzFactor_sub_second_order` (57–75): exact $\beta^4$ residual with $|\beta|<1$.
- `opposite_pulse_transformedEnergy` (77–84): angle cancellation.
- `emission_energy_difference` (86–95): exact frame subtraction.
- `kineticEnergy_drop_of_same_offset` (97–107): exact kinetic drop with common $C$.
- `mass_loss_of_truncated_drop` (109–121): mass loss from the explicitly truncated energy and $v\ne0$.

Command actually run:

```sh
lean --version && time lean -j 1 Lean/Algebra.lean
```

Result: Lean 4.35.0, exit 0, no warnings. Log `logs/algebra-build.log`, SHA-256 `094e93f921b8be6dfd8eb4d2f158506c81148e5117e2136d0afbc6d141b90d15`.

### 8.2 `Lean/Brownian.lean`

SHA-256: `e6a211485766300b5687e7786d2555da9c25ae3676481e97fc78bf052c469338`

- `preBrownian_variance` (11–14): modern pre-Brownian $\operatorname{Var}(B_t)=t$.
- `meanSquare_displacement` (16–29): $\mathbb E[X_t^2]=2Dt$ for $D\ge0$.
- `diffusionCoefficient_of_equilibria` (31–42): $D=RT/(6\pi kPN)$ with $\nu_x\ne0$, $6\pi kP\ne0$.
- `rms_displacement_elimination` (44–52): Einstein’s final one-coordinate $\lambda_x$ formula for $t\ge0$.

Command actually run:

```sh
lean --version && time lean -j 1 Lean/Brownian.lean
```

Result: Lean 4.35.0, exit 0, no warnings. Log `logs/brownian-build.log`, SHA-256 `6c3e72a4dbb7ce587da350863d17815cb6075fcb17e8da948bf345000fd905f1`.

A source scan for `sorry`, `native_decide`, `admit`, and custom `axiom` declarations returned no matches. All 13 axiom reports in the two logs list only `propext`, `Classical.choice`, and `Quot.sound`. Numeric checks are reproducible with `python3 scripts/numeric_checks.py`; script SHA-256 `ed20c9b0e760f337b5ae16cd5e251d651ce8fc57554f086fec831f15aac152cf`, output SHA-256 `6b0509e57b1bad1cf0794a441fac6e91cc13e9837e705d0586a9465b7329be6f`.

## 9. Access holes and evidence limits

- The old Princeton CP deep links, e.g. `https://einsteinpapers.press.princeton.edu/vol2-doc/185`, now redirect to `https://einsteinpapers.press.princeton.edu/einstein-database/`, a generic product/database page. The old full-text pages were therefore not used as directly fetched CP evidence. This is a **redirect/access change**, not a fabricated CAPTCHA or a claim that the new application has no access route. CP page/ID data are sourced from the scan receipts instead.
- The complete Annalen facsimiles were accessible from Augsburg and the IA derivative mirror. No CAPTCHA, 403, 429, or paywall was encountered on those downloads.
- The light and Brownian Wikisource page guesses did not provide transcriptions (the light URL returned a 404/no-text page). The mass receipt identifies a Wikisource transcription, but it was not needed as a primary witness.
- No direct scan of Schilpp’s printed bibliography was obtained; Schilpp IDs are marked bibliographically corroborated rather than primary-verified. No direct full CP book file was hashed.
- The 1965 AJP translation is a complete later translation, not mistaken for the 1905 German original or for the Beck 1989 translation. The 1920 Lawson/Gutenberg #30155 text is outside these three papers and was not used.
- Mathematical steps still not Lean-formalized are stated explicitly: the arbitrary-jump-kernel remainder leading to the diffusion approximation; direct verification and normalization of Einstein’s point-source Gaussian; the variational regularity behind §3; the foundational free-energy result imported into Brownian §2; and the electrodynamics energy-transformation law imported into the mass–energy paper. They are not covered by the 13 successful theorem names.

## 10. Lean strengthening versus historical/prior-art narrowing

**Lean strengthening:** precise algebraic cancellation, positivity/threshold equivalences, exact low-speed residual, exact mass–energy frame subtraction, modern Gaussian moment, nondegenerate Stokes–Einstein coefficient elimination, and RMS dimensional normalization. Every such theorem is labelled by its actual assumptions.

**Prior-art narrowing / fidelity:** Einstein’s heuristic conclusion is not upgraded to a universal particle ontology; thermodynamic equilibrium and Stokes drag are not claimed to be rederived; the Brownian approximations are not treated as exact for arbitrary kernels; same-$C$ energy bookkeeping is an explicit premise; low-speed $L/V^2$ is not upgraded to $E_0=mc^2$; and the printed numerical/exponent discrepancies are retained rather than silently normalized away. No assertion of novelty over Einstein, Planck, Smoluchowski, or later Brownian/quantum formalisms is made.
