# E7 — Later unified-field/generalization papers

## Outcome and scope

This lane produced (i) a checked 35-row working inventory of Einstein's later unified-field/generalization publications and one additional edition note, (ii) five full-text mathematical audits (four through a complete translation and one original English article), and (iii) ten independently compiled Lean theorems in namespace `EinsteinSteps.LaterUnified`.

This is **not** a complete-corpus claim. Of the 35 bibliographic rows, 28 have Schilpp identifiers checked directly in the public Schilpp scan, seven carry an unresolved edition-numbering conflict, eight have a CPAE document crosswalk checked in secondary/CPAE material, five have full mathematical text read, and three have Lean strengthening. The other 30 inventory rows are metadata only, not “covered.” Their exact status is in [INVENTORY.tsv](INVENTORY.tsv). No post-1930 CPAE document ID is inferred merely because a publication exists.

The actual formal results are deliberately finite-dimensional, real, algebraic counterparts of named steps. They do not constitute a full unified-field theory, a variational field-equation derivation, a generalized-curvature formalization, or a physical validation.

## Sources actually used

### Full mathematical texts read

1. **Albert Einstein, “Einheitliche Feldtheorie von Gravitation und Elektrizität,” SPAW 1925, pp. 414–419; Schilpp 196; CPAE Vol. 15 Doc. 17.** Read in full in Alexander Unzicker and Timothy Case, *Translation of Einstein's Attempt of a Unified Field Theory with Teleparallelism*, arXiv:physics/0503046v1 (2005), an **unofficial translation**, not an original Academy offprint or an authorized CPAE translation. The complete 23-page collection and its TeX source were checked.
   - Translation PDF: <https://arxiv.org/pdf/physics/0503046>; SHA-256 `189a784f2d4f3e96bf12e1ad3e4f86af2e2227cab5918f1e1158d7e0f4cd12d5`.
   - TeX source archive content, `UFTall.tex`; SHA-256 `d009e715d8ca3011a8c189aa38346efbe1bacf07ca8749182374c871ed8c68e7`.
   - Text-layer extraction; SHA-256 `cbe91c8e9d7e198a9ed30266a72d7d209c6c2da82ef36997d5c9a8b7b1af32ee`.

2. **Albert Einstein, “Riemanngeometrie mit Aufrechterhaltung des Begriffes des Fern-Parallelismus,” SPAW 1928, pp. 217–221; Schilpp 217; CPAE Vol. 16 Doc. 256.** Read in full in the same unofficial translation (source and hashes above).

3. **Albert Einstein, “Neue Möglichkeit für eine einheitliche Feldtheorie von Gravitation und Elektrizität,” SPAW 1928, pp. 224–227; Schilpp 218; CPAE Vol. 16 Doc. 259.** Read in full in the same translation. No exact unified-field/Maxwell completion is claimed from it.

4. **Albert Einstein, “Auf die Riemann-Metrik und den Fern-Parallelismus gegründete einheitliche Feldtheorie,” Mathematische Annalen 102 (1930), pp. 685–697; Schilpp 236.** Read in full in the same unofficial translation and obtained as an original-German facsimile from Göttingen State and University Library, `PPN235181684_0102`, `LOG_0039`: <https://gdz.sub.uni-goettingen.de/download/pdf/PPN235181684_0102/LOG_0039.pdf>. The 14-page PDF (catalogue cover plus article pages) is unencrypted. SHA-256 `c459f94dcd384aedc6d2658e7a8655d1aab21087dde4acf528cf3a2154331d1e`. The GDZ text layer contains catalogue terms, not OCR of the article; the complete mathematical reading therefore used the translation alongside the original facsimile. The CP17 document number was not guessed.

5. **Albert Einstein, “The Bianchi Identities in the Generalized Theory of Gravitation,” Canadian Journal of Mathematics 2 (1950), pp. 120–128, DOI 10.4153/CJM-1950-011-4.** Read cover to cover as the complete nine-page Cambridge original, including §§1–5 and the variational comparison. <https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00025694>. SHA-256 `a06e8f756f3fe68f5a4f3053bb7feda1613d324b138306d2d1ea13bbfb7c96fa`; text layer SHA-256 `ed8e1beb8a922a4c9f01cf2e996fb5ac2ff42febaa01dcb11841cdb7568d1ed3`. It says “Received March 12, 1949,” distinct from its 1950 publication.

### Bibliography and historical checks

- Margaret C. Shields, “Bibliography of the Writings of Albert Einstein to May 1951,” in Paul Arthur Schilpp (ed.), *Albert Einstein: Philosopher-Scientist*, public MJF/Open Court scan carrying copyrights 1949, 1951, 1969, 1970 and ISBN 1-56731-432-5. This is **not silently treated as a 1949 first-edition scan**. Internet Archive item: <https://archive.org/details/albert-einstein-philosopher-scientist>. OCR SHA-256 `902245b4c9e36855d0cb2ea41cb775ce41f75418830c28e03e88f1e964dbd390`; 800-page text PDF SHA-256 `aa6e4df6692fb6f2b254cbf9d0114d9b6a8f707f832885e34d80414410b787d0`. Entries 172–309 relevant here were checked directly. PDF pp. 729–730 were separately extracted to verify the numbering conflict.
- Kormos Buchwald et al., *Introduction to Volume 15 of The Collected Papers of Albert Einstein*, arXiv:1803.10662, which directly identifies Einstein 1925t as Doc. 17 and discusses the metric–affine transition. SHA-256 `8ebc8635444e4b30d13993a66e31e133deb7e91f8de60a0cc3f22120236d28c7`.
- Tilman Sauer, *Field equations in teleparallel spacetime: Einstein’s Fernparallelismus approach towards unified field theory*, arXiv:physics/0405142v1 (2004). Used only for historical/prior-art leads and publication history, not as a substitute for Einstein’s text. SHA-256 `e1b38c3c8df244cf668a21284c5e5e4f22e99dab610657f5521ae7ac5fd9a5cb`.
- A secondary 35-row publication inventory derived from the encyclopedia publication list was used to choose candidates and then cross-checked against Shields. It is not cited as mathematical full text or as authority for mathematical assertions. Saved HTML SHA-256 `b0726dbbfad88504b1fa3b70a41f0df14eefde3c858c1b81ce5b3262528c32e2`.
- CPAE crosswalks additionally checked for Schilpp 190 (CP14 Doc. 282), 217 (Doc. 256), 218 (Doc. 259), 225 (Doc. 387), 226 (Doc. 525), 173 (Doc. 123), and 175 (Doc. 52). A crosswalk is not a claim that I read those CPAE pages.

## Exact source-step and formal-derivation map

### 1925 §§1–3: metric–affine variation, nil torsion, first-order connection

Einstein first assumes a four-dimensional affine connection with no initial symmetry in its lower indices and varies an independently introduced contravariant tensor density and the connection. The text itself notes that setting the auxiliary vector $\varphi_\tau$ to zero yields 84 equations for 80 field variables, so this is an added restriction, not a variational consequence.

In §2, symmetry of $g_{\mu\nu}$ makes (7) automatic. Subtraction in (10a) yields (11) and its rewritten first-pair symmetry (11a). If $D_{\mu\nu\alpha}$ is antisymmetric in its last two indices while symmetric in the first two, then, over $\mathbb R$, repeated permutation gives $D_{\mu\nu\alpha}=-D_{\mu\nu\alpha}$, hence $D_{\mu\nu\alpha}=0$. My Lean proof uses the equivalent explicit chain

$$D_{\mu\nu\alpha}=D_{\nu\mu\alpha}=-D_{\nu\alpha\mu}=-D_{\alpha\nu\mu}=D_{\alpha\mu\nu}=D_{\mu\alpha\nu}=-D_{\mu\nu\alpha}.$$

Consequently $\Gamma_{\mu\nu\alpha}=\Gamma_{\mu\alpha\nu}$. This is `eq_zero_of_symmFirstTwo_skewLast` and `connection_symm_last_of_nil_torsion`. The proof uses no factor $\tfrac12$ in `LastSkewPart`, so normalization cannot silently change the conclusion. Characteristic two is essential to exclude: over $\mathbb F_2$, the constant array $D=1$ is both symmetric and antisymmetric because $-1=1$, yet is nonzero. The real scalar hypothesis is therefore not decorative.

For the first-order step §3, write $G_{\alpha\mu\nu}$ for the all-lower representative of $\Gamma^\alpha{}_{\mu\nu}$ and $dg_{\mu\nu\alpha}$ for $\partial_\alpha g_{\mu\nu}$. The hypothesis encoded from (10b) is

$$dg_{\mu\nu\alpha}+G_{\nu\mu\alpha}+G_{\mu\alpha\nu}=0.$$

Adding its $(\alpha,\nu,\mu)$ and $(\mu,\alpha,\nu)$ instances and subtracting its $(\nu,\mu,\alpha)$ instance gives immediately

$$G_{\alpha\mu\nu}=-\frac{dg_{\alpha\nu\mu}+dg_{\mu\alpha\nu}-dg_{\nu\mu\alpha}}2,$$

which is (14), including its sign and factor $\tfrac12$. `connection_of_linearized_metric_compatibility` proves this by `linear_combination`. The statement needs neither metric invertibility nor symmetry of $g$, because it formalizes only this first-order algebraic step, not a global metric-connection theorem.

The paper then discusses only first approximation. In particular, it says the cyclic electromagnetic expression itself need not vanish, while its divergence vanishes. Thus “(17) and (19) are substantially identical to empty-space Maxwell” must not be strengthened to an exact vacuum-Maxwell theorem. The translator additionally marks a first-term squaring misprint; this remains a **translation/source discrepancy**, not evidence of a completed exact electrodynamics proof. The arXiv abstract says July 9, the translated header says July 25, while the CPAE record says presented 9 July and published 4 September. I retain the CPAE dates and flag the header discrepancy rather than normalizing it silently.

### 1928 §§1–2: frames, inverse metric, constant-rotation invariance

The local infinitesimal sets are Euclidean. I use the following exact finite-dimensional matrix convention, with Greek coordinate rows and Latin frame columns:

- $H_{\nu a}=h_a{}^{\nu}$ and $J_{\mu a}=h_{\mu a}$;
- $g^{\mu\nu}=(HH^{\mathsf T})_{\mu\nu}$ and $g_{\mu\nu}=(JJ^{\mathsf T})_{\mu\nu}$;
- the two inverse relations are $JH^{\mathsf T}=I_\mu$ (equation 4) and $J^{\mathsf T}H=I_a$ (equation 5);
- $(K_\sigma)_{\mu a}=\partial_\sigma J_{\mu a}$ and $\Delta^\nu{}_{\mu\sigma}=(HK_\sigma^{\mathsf T})_{\nu\mu}$ is the Weitzenböck connection of (7a);
- the constant rotation $D$ satisfies $D^{\mathsf T}D=DD^{\mathsf T}=I$.

For $H'=HD^{\mathsf T}$, $J'=JD^{\mathsf T}$, and $K'_\sigma=K_\sigma D^{\mathsf T}$ (constancy is (6c)), ordinary associativity yields $(J'J'^{\mathsf T})=JJ^{\mathsf T}$, the two dual identities, and $H'K'^{\mathsf T}=HK^{\mathsf T}$. Also $(HH^{\mathsf T})(JJ^{\mathsf T})=I$ from both inverse identities. These are the five metric/frame/connection theorems in the Lean file.

**Both** inverse identities are included in `frameMetric_mul_dualMetric`. In the unrestricted rectangular formulation one identity alone does not prove the inverse-metric identity; my initial one-sided formal attempt was rejected and corrected, not papered over. The Lorentzian version is not inferred from this Euclidean proof. Schilpp 218 explicitly introduces an imaginary fourth component and alternative Lorentz transformations; that requires a separate signed-$\eta$ development.

The other first-order equations in Schilpp 218 were read, including the Bianchi divergence condition and the “insecurity” in choosing the Hamiltonian, but are not promoted to full Einstein–Maxwell equations in Lean.

### 1930 §§1–6: scope of retained and missing mathematics

The original paper uses $n$ dimensions, Greek Gaussian-coordinate indices, Latin frame indices, and two connections. It derives the frame-based displacement law, zero curvature associated with distant parallelism, torsion $\Lambda$, contracted vector $\varphi$, field equations, their counting/compatibility, and a first-order comparison with Poisson/Maxwell equations. It ends by explicitly withholding physical validity because equations of motion had not been derived. My report therefore retains only the shared frame algebra, not the whole program or its physical interpretation. No generalized Bianchi/field-system completion is asserted.

### 1950 §§1–5: non-symmetric decomposition versus generalized Bianchi

In §2 equations (4)–(5), Einstein defines

$$A^{(+)}_{ik}=\frac{A_{ik}+A_{ki}}2,\qquad A^{(-)}_{ik}=\frac{A_{ik}-A_{ki}}2.$$

Equation (9) likewise separates Hermitian and anti-Hermitian parts. For any $A,S,T:\iota^2\to\mathbb R$ with $S$ symmetric, $T$ antisymmetric, and $A=S+T$,

$$A^+=\frac{S+T+(S-T)}2=S,\qquad A^-=\frac{S+T-(S-T)}2=T,$$

using $S_{ik}=S_{ki}$ and $T_{ik}=-T_{ki}$. The Lean file proves both the decomposition and uniqueness in `eq_symmetricPart_add_antisymmetricPart` and `decomposition_unique`, plus the two symmetry laws and involutive conjugation. No differentiability is needed.

The complete article was read, including (1)–(36), the contracted Bianchi sequence, and the variational comparison. Those results are **not** reduced to the elementary decomposition. In particular, the decorated $+$/$-$ derivative conventions and generalized curvature have not been formalized. The text’s remarks that required side-conditions lacked fully satisfactory justification, its use of (2) to make the Ricci-type tensor Hermitian, and its final (1a), (2), (23), (24) field equations remain source-reported until the missing formalization is done.

## Lean artifact and actual build

File: [Lean/LaterUnified.lean](Lean/LaterUnified.lean), namespace `EinsteinSteps.LaterUnified`, 294 lines, SHA-256 `d76dd560d20dc5203697e1bf896001f18754842db5277ed9bc0d8d4235db61db`.

Toolchain checked: `Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)`.

Successful command actually run (with shell `pipefail`):

```bash
/usr/bin/time -v lean Lean/LaterUnified.lean 2>&1 | tee logs/LaterUnified-build-7.log
```

Exit status 0. Log: [logs/LaterUnified-build-7.log](logs/LaterUnified-build-7.log), SHA-256 `3ffe55734770f9cf519a40b9a8fb2d0755ac53557b56a1c96de4f6a00cb40d5a`. It has four linter warnings for unused section variables, no errors and no `sorryAx` in any exported theorem. Earlier failed attempts are retained as separate logs and are not cited as successful builds.

All ten printed declarations:

1. `eq_zero_of_symmFirstTwo_skewLast`
2. `connection_symm_last_of_nil_torsion`
3. `eq_symmetricPart_add_antisymmetricPart`
4. `decomposition_unique`
5. `connection_of_linearized_metric_compatibility`
6. `frameMetric_rotateFrame`
7. `dual_identity_left_rotateFrame`
8. `dual_identity_right_rotateFrame`
9. `frameMetric_mul_dualMetric`
10. `weitzenboeck_rotateFrame`

Every one reports exactly `[propext, Classical.choice, Quot.sound]`. No `sorry`, `native_decide`, custom axiom, cross-version pin, or unrun compilation claim is present. The definitions for the half-parts are explicitly `noncomputable` as required by mathlib’s real division.

## Bibliography numbering correction and edition discipline

The familiar numbering agrees with the scan through Schilpp 308 and 309. Then the scan’s actual page 730 reads “309. Motion of particles in general relativity theory” followed by “II NON-SCIENTIFIC WRITINGS” and “311. Interview on interplanetary communication.” It does **not** put the 1950 Bianchi paper at 311 or Appendix II at 312. Page 756 instead has “448. Generalized Theory of Gravitation” as the appendix to the third edition of *The Meaning of Relativity*. The current secondary table assigns Schilpp 311/312/313/316/317/319/320 differently. Accordingly:

- no primary Schilpp-number assertion is made for those seven rows;
- a revised-numbering source still needs to be located and checked;
- DOI and original journal anchors are used for the 1950 Bianchi article;
- the 1950 third-edition appendix, the 1953 fourth-edition “Generalization of Gravitation Theory” (Weil *235), and the completely revised 1955 fifth-edition “Relativistic Theory of the Non-Symmetric Field” remain separate inventory entries;
- Schilpp 173 is Lawson’s 1923 translation of a distinct *Nature* article, not Schilpp 175 and not the 1920 Gutenberg/Lawson book translation.

This is a concrete edition conflict, not a reason to overwrite the numbering with the secondary table.

## Access holes (actual outcomes)

- ADS article URLs for 1923, 1925 and 1928 returned HTTP 403 `AccessDenied`.
- The Albert Einstein Annalen catalogue redirected to ECHO IDs; the migrated `md.mpiwg-berlin.mpg.de/purls/docuview/...` returned HTTP 403. The MPG `dlc.mpg.de` metadata was indexed but direct document/metadata requests timed out at connection. GBV metadata did confirm the 1923 DOI `10.48644/1800486715` and the 1925 DOI `10.48644/1800487800`.
- Historical Princeton `/vol14-trans`, `/vol15-doc` URLs served only search-index records before redirecting to the new Einstein Database page. No full CPAE text is claimed from them.
- JSTOR `stable/1969198` returned a “Client Challenge,” not article text. The same restriction is recorded for later Annals articles; it was not bypassed.
- Nature `112448a0.pdf` redirected (303) to `idp.nature.com` for authorization; APS RMP DOI `10.1103/RevModPhys.20.35` returned HTTP 401 with credentials/subscription options.
- Internet Archive catalogue lists multiple `access-restricted-item: true` Schilpp copies. A distinct public scan was used instead and is edition-identified above. Its hosting does not turn it into a licence for redistribution; only quotations, hashes and analysis are included.
- No credentials, CAPTCHA workaround, institutional login, or non-public edition scan was used. “Not obtained” in [INVENTORY.tsv](INVENTORY.tsv) means this lane did not read a mathematical full text, not that no copy exists elsewhere.

## Prior-art narrowing versus Lean strengthening

**Lean strengthening.** The nil-torsion theorem, first-order connection formula, frame/metric/connection identities, and non-symmetric decomposition are now explicit machine-checked statements with all scalar, index, rectangular-matrix, and signature-related hypotheses visible.

**Prior-art narrowing.** CPAE Vol. 15 and Sauer establish the metric–affine/teleparallel sequence and the role of Weyl, Eddington, Cartan, Weitzenböck, Lanczos and others well enough to avoid a novelty claim. Sauer also records Einstein’s acknowledgement of their work and the abandoned/unfinished nature of the teleparallel program. I did not read enough primary work by those predecessors to assign priority to Einstein for the general structures. No IQGT/UPG mapping is made; there is only analogy D to modern metric–affine and teleparallel language, not a strengthening into current theory.

## Exact missing statements and next obligations

1. **1925 variational completion:** formalize the independent-variation hypotheses and the passage from the Hamiltonian integral through (5), (7), (10a), including the extra $\varphi_\tau=0$ restriction. Do not assert the full 84/80 system from the two algebraic lemmas.
2. **1928/1930 Lorentzian and full field system:** replace Euclidean orthogonal rotations with an explicitly defined signed $\eta$ or a justified imaginary-time convention, then formalize torsion/curvature, $\Lambda$, the generalized field equations, and their counting/compatibility. The Euclidean matrix lemmas alone cannot be renamed a spacetime theorem.
3. **1950 generalized Bianchi:** define the two connection placements and decorated covariant derivatives, prove (14a), the contractions (17a)/(17b), and only then compare (1a), (2), (23), (24) with the variational derivation. The half-part decomposition is not this theorem.
4. **Bibliography:** locate the revised numbering source for the seven conflicting 1950–1955 rows, cross-check CP17’s exact 1930 document number, and obtain the original Academy offprints for the three translation-audited Academy papers. Metadata-only rows cannot move to “full text read” until those originals are checked.
