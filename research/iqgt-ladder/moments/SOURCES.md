# D3 bounded source ledger

Read 2026-12-18. This is a narrow normalization/prior-art ledger, not a global
novelty search and not another Yamagishi campaign.

## 1. Primary atomic-physics source — accessible full text

**Mitroy, J.; Safronova, M. S.; Clark, C. W.**, *Theory and applications of
atomic and ionic polarizabilities*, arXiv:1004.3567v1, submitted 20 April 2010;
journal DOI `10.1088/0953-4075/43/20/202001`.

* Public record checked directly: <https://arxiv.org/abs/1004.3567v1>. It
  confirms title, authors, version/date, 44-page review status, and DOI.
* Relevant equations were read from the full-text PDF, not inferred from the
  abstract. The inspected local PDF is
  `/workspace/nucleus/work/projects/p-3d650172a51f4346b9406354fbd09e5e/repo/.ultramath/smx5tr9jt/m2/.scratch/mitroy-review.pdf`,
  SHA-256 `2d6cdea53b268c4d402e5cce077842220477654c56a4d9138cbfb4d9aa89c9ad`.
  Its arXiv page header identifies v1 / 20 Apr 2010.
* Eq. (10): $\alpha_0=\sum_nf_{gn}/(\Delta E_{ng})^2$.
* Eq. (11): oscillator strength includes the explicit angular factor
  $2|\langle\psi_g\|rC_1\|\psi_n\rangle|^2\Delta E_{ng}/[3(2J_g+1)]$. This is why
  the VOTKP factor $2$ is a convention, not a universal replacement for every
  degenerate-atom formula.
* Eq. (26): $\alpha(\omega)=\alpha(0)+\omega^2S(-4)+\omega^4S(-6)+\cdots$ after
  expansion below the first excitation.
* Eq. (27): $S(-q)=\sum_nf_{gn}/(\Delta E_{ng})^q$; the text calls these Cauchy
  moments of the oscillator-strength distribution.
* Paragraph after Eq. (27): the Thomas–Reiche–Kuhn rule makes $S(0)$ the electron
  number, and $S(-3)$ is related to the non-adiabatic dipole polarizability.
* Eqs. (32)–(33): $\beta_0=\sum_nf^{(1)}_{gn}/[2(\Delta E_{gn})^3]$, i.e.
  $\beta_0=S(-3)/2$ in the same convention.

No abstract-only substitution was made for these equations. Only the sections
relevant to this lane are claimed as directly inspected, not a line-by-line
review of all 44 pages. **All equation locators here and in `LADDER.md` are the
original PDF's printed numbers.** The current arXiv LaTeXML HTML automatically
renumbers the corresponding expansion/moment/non-adiabatic formulas as
(36)/(37)/(42)/(43); its numbering is not silently mixed with the PDF's
(26)/(27)/(32)/(33). This was independently cross-checked by the D8 audit.

## 2. VOTKP original notation and current caveats

### v3.4A §37 (current notation used in the D3 bridge)

Read from the full HTML at
`/workspace/nucleus/work/projects/p-3d650172a51f4346b9406354fbd09e5e/repo/attachments/https-atlas-memoriae-dicipler-workers-r72a/VOTKP_ELEMENTAL_PEELING_PAPER_v3_4A_20261127-2.html`,
SHA-256 `c711042bb50a129b17be6134b871550a6f0359b4357f33bb39434f992e416749`.
The rendered mathematics (including MathML, not a damaged layout extraction)
was read directly. Section 37 states

$$
f_m=2\Delta_m|\langle0|D|m\rangle|^2,\quad S(k)=\sum_mf_m\Delta_m^k,\quad
Q=\sum_m\frac{|\langle0|D|m\rangle|^2}{\Delta_m^2}=\tfrac12S(-3),
$$

and gives the below-first-gap even-rung expansion. It also tabulates hydrogen
$S(-6),\ldots,S(2)$. Those fractions are **source-reported data** for this lane;
`checks.py` tests their algebraic consistency only. I did not independently
recompute the hydrogen radial problem. Section 37's general statement that
handed light reads odd rungs is addressed, not accepted: the exact two-model
counterexample in `LADDER.md` §7.2 shows that scalar odd rungs cannot by
themselves determine curvature.

### v2.9 §§20.3.4–20.3.5 (earlier, more restrictive statement)

Read from
`attachments/so-codes-on-my-kih4/VOTKP_ELEMENTAL_PEELING_PAPER_v2_9_20261013.html`,
SHA-256 `b6e9462a4eb7b65e8eb09e0810d13c2af76c2c6c9fc9ac85da80fd5a4ea30880`.
For a fixed-charge Hamiltonian and nondegenerate ground state, it gives
$g_{ij}=\sum_m\operatorname{Re}(a^*_{mi}a_{mj})/\Delta_m^2$ and
$\alpha^s_{ij}(x)=\sum_m2\Delta_m\operatorname{Re}(a^*_{mi}a_{mj})/(\Delta_m^2-x^2)$.
It explicitly requires transition strengths, selection rules, state preparation,
and continuum contributions, and states that changing ion charge invalidates
automatic transport of a fixed-particle oscillator-strength rule. This directly
supports the scope restrictions in `LADDER.md`.

## 3. Existing pair-sum infrastructure — source-read, not rebuilt here

The full source
`/workspace/nucleus/work/projects/p-3d650172a51f4346b9406354fbd09e5e/repo/.scratch/iqgt/Spectral.lean`
was read, SHA-256
`2450ad5acaf3126c87ed353d4c1744573fdf5b4da0fb63ff6d603db4cd517680`.
It defines `pairSum(s,a,Delta,p) = sum_i a_i^2 Delta_i^p` for integer `p` and
states/proves `pairSum_nonneg`, `pairSum_sq_le`, `pairSum_ladder`,
`pairSum_single_gap`, `pairSum_sq_eq_of_single_gap`, and
`metric_sylvester_eq_pairSum`, with positive-gap hypotheses where required.

The matching project report is
`results/cross-project-mining-2026-12-17/reports/cross-project-keyword-sweep/REPORT.md`
§10, SHA-256 `d87285de83f7ccb1206cb4268d035e066142fd3136f5227d3c56ca6eb720217a`.
It logs $S(k)=2\operatorname{pairSum}(k+1)$ and warns that the formal artifacts
were not rebuilt. D3 therefore calls this **REUSED-known/source-reported formal
infrastructure**, not a newly compiled Lean theorem in this swarm. No Lean file
or axiom-print claim is made by D3.

## 4. Read-only mathematical anchor

`research/layered-intrinsic-qgt/PROPOSITION.md`, SHA-256
`b02e1b94f9479ec0f457c703d842e9a4bb184727882755998a5e2e61fe99abe0`,
was used for $g=\operatorname{Re}Q$, $\Omega=-2\operatorname{Im}Q$, the sharp
curvature inequality, and the self-adjoint/off-diagonal tangent restrictions.
In particular D3 does not use $iV$ as a Hermitian extremizer, does not assign a
negative moment at zero gap, and does not treat a scalar metric moment as a
non-normal or non-Abelian object.

## 5. Evidence boundaries

* The new staircase/defect formulas are proved algebraically in `LADDER.md`; no
  claim is made that this elementary organization is first in the literature.
* Exact Python controls were run locally. Hydrogen physical values and general
  atomic-physics predictions are not established by those controls.
* No additional measurement claim, periodic-table validation, chemical law, or
  time law is imported from the cited sources.
