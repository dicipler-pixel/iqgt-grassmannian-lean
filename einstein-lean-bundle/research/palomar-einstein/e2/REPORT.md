# P3 / E2 integrated report — light quanta, Brownian motion, mass–energy

## 1. Verified outcome and scope

This is a lane in the **provisional local Palomar-style working standard**, not an
externally certified Palomar development. The lane contains seven Lean modules,
seven definitions, **26 positive mathematical results and eight negative-control
theorems**. All 13 accepted E2 results from swarm `smxs5s3ep` are preserved with
their mathematical hypotheses; 13 positive results and eight controls are new.
The 34 proposition declarations have actual `#print axioms` reports, all contained
in `{propext, Classical.choice, Quot.sound}`. A machine-readable source/declaration
ledger matches exactly those 34 declarations and the seven definitions.

The strongest verified content is finite scalar and coefficient algebra, together
with genuine modern `IsPreBrownianReal` moment calculations. It is **not** a full
formalization of the three papers, of Einstein's jump-kernel approximation and
Gaussian PDE solution, of the electrodynamic energy-transformation law, or of
unrestricted rest energy. No metric, GR signature, manifold, IQGT, or QGT claim is
introduced.

The E2 library is registered by P1 as Lake library `E2EarlyPapers` with
`srcDir = "e2"`; `PalomarEinstein.lean` imports `E2` and `E2.Controls`. P1 owns that
root configuration and aggregate build gate. This report separately records the
lane's direct-module build and audit; it does not infer aggregate success merely
from registration.

## 2. Actual files, DAG, and source versions

No root file or another lane was edited. My member directory and
`research/palomar-einstein/e2/` are the only outputs written.

```text
Mathlib.Analysis.Real.Sqrt
  -> E2.Foundations
     -> E2.Historical.LightQuanta
     -> E2.Historical.MassEnergy
Mathlib.Probability.BrownianMotion.Basic + MemLp integration
  -> E2.Historical.BrownianMotion
LightQuanta + BrownianMotion + MassEnergy
  -> E2.Integrated -> E2.Controls
E2.Integrated -> E2 (umbrella, controls deliberately excluded)
```

There are no cross-lane imports or import cycles. The historical source modules
remain below the integrated wrapper, and probability-specific imports do not leak
into the photoelectric or mass–energy files.

| Module | Final SHA-256 |
|---|---|
| `E2.lean` | `3a42f870002f4d38d28891809128ef0d1b0d5fe5482102cc6417379f2a14ff4a` |
| `E2/Foundations.lean` | `8ca1c3cd33dc10837a78f212456f3d2ac4523db60021cccd2ab0d6b2801f7579` |
| `E2/Historical/LightQuanta.lean` | `b57206cb3cc2878c97438dcadf65332fb00e0bb70f0c5b6895c09886a7da6637` |
| `E2/Historical/BrownianMotion.lean` | `487dfcfbd4183a62d4f99c179a4f5961e0dbef925001085fe91b850734610270` |
| `E2/Historical/MassEnergy.lean` | `869db24c4ff8f0d062662aee63cd30fd32a79ba0462a8b6eb516077212c0d964` |
| `E2/Integrated.lean` | `5444690dfc77c5abb0208c55f4596275f6aea5fa3b4e9558d3fab6929f45e8cb` |
| `E2/Controls.lean` | `4249e62ba675090518769e3a9c0821859561d37d4165fdcf518cb0c740cdc051` |

Accepted input hashes are `87426669…5533` (`Algebra.lean`) and
`e6a21148…3338` (`Brownian.lean`), identical to the prior E15 retained copies.
The prior E2 report is `e48ae53b…165b4`. Corrected E1, used only for the gamma
cross-check, is the required `13a27b6a…bf3`. Full inputs and contemporary-source
hashes are in `INPUTS.sha256` and `SOURCES.md`.

The active compiler is Lean 4.35.0, commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. Active mathlib HEAD is
`56a005855ea17e0b0958f73ec801ae140b0a1679`. No dependency was changed or
fetched. `IsPreBrownianReal`, its Gaussian one-time law, variance, `MemLp`, and
integration lemmas were inspected in the current checkout before use.

## 3. Mathematical content and exact hypotheses

### 3.1 Photoelectric finite algebra

`perElectronStoppingEnergy` and `gramEquivalentStoppingEnergy` encode, respectively,
$(R/N)\beta\nu-P$ and $R\beta\nu-P'$. The spectral $\beta$ here is not a velocity
ratio. `perElectronStoppingEnergy_sub` and `gramEquivalentStoppingEnergy_sub`
prove both slopes without adding a second $N$. The accepted declarations
`stokes_frequency_le`, `stoppingEnergy_sub`,
`frequency_eq_work_div_of_stoppingEnergy_eq_zero`, and `stoppingEnergy_pos_iff`
retain their positive-scale hypotheses. The threshold results are corollaries of
the ideal line, not assertions about physical electron yield.

The definitions use Lean's total real division. Thus, for example, no universal
physical positivity follows merely from forming a per-electron expression; users
of the generic threshold theorem must prove the quantum scale positive.

### 3.2 Brownian coefficient and modern moment layers

`diffusionCoefficient_of_equilibria` assumes precisely

- $6\pi kP_r\ne0$ and $\nu_x\ne0$;
- $K\nu=(RT/N)\nu_x$;
- $\nu K/(6\pi kP_r)=D\nu_x$.

Here $P_r$ is particle **radius**. `stokesDenominator_ne_zero` discharges the
first condition from positive viscosity and radius, and
`diffusionCoefficient_pos` proves positivity when $R,T,N,k,P_r$ are all positive.
`rms_displacement_elimination` retains $0\le t$ and concerns one-coordinate RMS,
not unrestricted three-dimensional distance.

The modern process is $X_t=\sqrt{2D}\,B_t$ with actual `IsPreBrownianReal B μ`.
I preserve `preBrownian_variance` and `meanSquare_displacement`, exposing
$\mathbb E[X_t]=0$ and $\mathbb E[X_t^2]=2Dt$ for $0\le D$, $t:\mathbb R_{\ge0}$.
New named lemmas also provide the centered mean and integrability of $X_t^2$.
No almost-sure path continuity is asserted: this is pre-Brownian, not an
`IsBrownianReal` wrapper.

The new `meanSquare_radius3` proves, for three such processes with $0\le D$,

$$\mathbb E[X_t^2+Y_t^2+Z_t^2]=6Dt.$$

The proof uses Gaussian `MemLp 2` integrability and additivity of integration.
It deliberately has **no independence premise**, because independence is not
needed to add these three expectations. It does not prove an independence or
joint-law result; the historical independent-coordinate claim remains distinct.

The two integrated wrappers combine the diffusion and RMS identities. The general
stochastic wrapper assumes $0\le D$, nonzero mobility and density gradient, both
equilibrium equations, and real pre-Brownian data. The positive wrapper instead
assumes $R,T,N,k,P_r>0$ and discharges coefficient positivity and the mobility
condition. Its conclusion is

$$\sqrt{\mathbb E[X_t^2]}=
 \sqrt t\,\sqrt{\frac{RT}{N}\frac1{3\pi kP_r}},\qquad t:\mathbb R_{\ge0}.$$

This combines a modern moment model with source coefficient hypotheses; it does
not derive that process from Einstein's jump kernel.

### 3.3 Mass–energy subtraction and explicit truncation

The exact pulse/energy results remain conditional on separately supplied rest and
moving energy accounts and, for kinetic energy, the **same** additive offset before
and after. The opposite-pulse transformation is an imported physical premise, not
rederived here. The exact residual theorem assumes $|\beta|<1$ and proves, with
$s=\sqrt{1-\beta^2}$,

$$\gamma-1-\frac{\beta^2}{2}=
 \beta^4\frac{2+s}{2s(1+s)^2}.$$

The new `lorentzFactor_secondOrderResidual_pos` additionally assumes $\beta\ne0$
and proves the residual strictly positive. Thus the second-order expression is not
silently equated with the exact one. `mass_loss_of_truncated_drop` requires
$v\ne0$, the already-truncated energy relation, and $K_i=m_i v^2/2$. Its real-algebra
conclusion does not need an additional $V\ne0$; no stronger physical reading is
inferred from that fact. There is no theorem asserting universal $E_0=mc^2$ or
relativistic total energy.

Cross-reference: the new E1 `PalomarEinstein.E1.lorentzGamma` was read in
`e1/PalomarEinstein/E1/Kinematics.lean`; it is also $1/\sqrt{1-v^2}$ on signed
$|v|<1$. E2 does not import or identify E1's boost/event types or `(+---)` metric.

## 4. Source-fidelity corrections retained

The controlling German text lines and facsimile hashes are in `SOURCES.md`.

1. The light-paper printed $\alpha=6.10\times10^{-56}$ inputs give
   $N=6.17048625006\times10^{22}$, not $6.17\times10^{23}$. The $10^{-57}$
   alternative is only a candidate repair, not an emendation of the source.
2. The stopping-potential example computes $\Pi10^{-8}=4.3384951875$ V; the
   printed $\Pi10^7=4.3$ V is inconsistent. The numeric receipt prints both.
3. Light-paper per-electron $(R/N)\beta\nu-P$ is not replaced by the
   gram-equivalent $R\beta\nu-P'$; a compiled control distinguishes them.
4. Brownian's radius is half the stated $0.001$ mm diameter. The baseline script
   gives $0.7947833$ and $6.1563648$ microns at 1 s and 60 s.
5. $\lambda_x$ is one-coordinate RMS. The new $6Dt$ theorem is a modern
   three-coordinate moment sum, not an unrestricted replacement of $\lambda_x$
   by three-dimensional RMS distance.
6. Exact frame subtraction, the shared-offset premise, and second-order truncation
   are not collapsed into an unrestricted rest-energy assertion.

These are scope/fidelity checks, not a new complete facsimile reading. The prior
lane's retained transcription was used as a reading aid with its facsimile/source
receipts; all original files remain untouched.

## 5. Compiled negative controls

| Declaration in `PalomarEinstein.E2.Controls` | What it rules out |
|---|---|
| `stokes_zero_scale_counterexample` | Cancelling frequency order at zero quantum scale |
| `wrong_work_sign_counterexample` | Replacing $-work$ by $+work$ |
| `missing_perElectron_N_counterexample` | Dropping the per-electron $N$ normalization |
| `diffusionCoefficient_underdetermined_at_zero_gradient` | Determining arbitrary $D$ when $K=\nu_x=0$ despite nonzero mobility |
| `badRmsD_matches_diffusion_formula`, `badRmsD_ne_zero` | A nonzero coefficient fixture satisfying the diffusion relation |
| `rms_displacement_negative_time_counterexample` | The unrestricted RMS formula at $t=-1$; take $p=\pi$ |
| `mass_loss_zero_speed_counterexample` | Dropping $v\ne0$ while retaining every other mass-loss premise |

These are proved negations/counterexamples and compile successfully; the gate does
not masquerade expected mathematical failures as failed compiler invocations.

## 6. Actual build, numerical, and axiom receipts

### 6.1 Focused gate

Reproduce from the repository root with a fresh output directory:

```bash
E2_BUILD_DIR="$PWD/.scratch/e2-clean" \
E2_LOG_DIR="$PWD/.scratch/e2-logs" \
bash research/palomar-einstein/e2/scripts/check.sh
```

The script checks the actual Lean version and mathlib HEAD, enters the repository
root, preserves the configured `LEAN_PATH`, appends its own object directory, and
runs seven sequential `lean -j 1 -o ...` commands. `/usr/bin/time` records
per-module elapsed time and maximum RSS. It then scans all seven sources for
forbidden constructs, verifies every build row and all 34 declarations with
`verify_build.py`, checks declaration coverage, and runs both Python programs.

The first complete cold-output attempt after fixing an invocation-root bug was
stopped by the runner at 300.1 s under heavy swarm contention. It was not a proof
failure: four modules had already exited zero with final matching source hashes;
`Integrated` was interrupted. The prefix and interrupted log are preserved in my
member `logs/repro-timeout-prefix/`. I resumed only those four verified objects:

```bash
E2_RESUME=1 \
E2_BUILD_DIR=/workspace/nucleus/work/projects/p-e83e9260e97547f7bd74006cb6b6328f/repo/.ultramath/smxszekzx/m3/.scratch/e2-final \
E2_LOG_DIR=/workspace/nucleus/work/projects/p-e83e9260e97547f7bd74006cb6b6328f/repo/.ultramath/smxszekzx/m3/logs/repro \
bash research/palomar-einstein/e2/scripts/check.sh
```

Resume exited **0** in 8.5 s, compiling only `Integrated`, `Controls`, and the
umbrella. Resume is valid only when the ledger has the same module and source hash,
status zero, and the object exists. This is a **cold-prefix plus resumed gate**, not
represented as one uninterrupted cold build. `logs/repro/BUILDS.tsv` records all
seven source hashes and zero statuses:

| Module | Elapsed s | Max RSS KiB | Exit |
|---|---:|---:|---:|
| Foundations | 22.96 | 1,751,800 | 0 |
| LightQuanta | 3.19 | 1,979,652 | 0 |
| BrownianMotion | 21.39 | 2,436,204 | 0 |
| MassEnergy | 94.76 | 1,206,588 | 0 |
| Integrated | 5.10 | 3,318,512 | 0 |
| Controls | 1.76 | 3,339,016 | 0 |
| E2 umbrella | 1.48 | 3,317,776 | 0 |

`logs/repro/AXIOM_AUDIT.txt` passes: seven zero statuses, 34 permitted-only axiom
reports, matching coverage, seven scanned sources, and no final warnings or
forbidden constructs. Exact command, version, full source hash, axiom output,
resources, and exit status are in each per-module log.

### 6.2 Numerical programs

These commands both exited zero inside the final gate:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 research/palomar-einstein/e2/scripts/numeric_checks.py
PYTHONDONTWRITEBYTECODE=1 python3 research/palomar-einstein/e2/scripts/integrated_checks.py
```

The baseline script is byte-identical to the accepted E2 script
(`ed20c9b0…2cf`); the integrated script is `097c9406…6714`. Plain output and
exact commands/hashes are in `logs/repro/*checks.py.log` and the lane's top-level
`logs/numeric_checks-baseline.txt` and `logs/integrated-checks.txt`.

### 6.3 Development failures and linter triage

- An initial photoelectric definition containing real division required
  `noncomputable`; it was marked accordingly before the successful receipts.
- The first three-coordinate proof used the wrong rewrite shape for function
  addition and failed. The failed output, including its provisional `sorryAx`, is
  retained only as failed evidence in member `logs/BrownianMotion.failed-01.log`.
  It is not an accepted artifact. Explicit `integral_add` equations repaired it.
- An unused mobility-name warning was repaired with `_hmobility`; a single-goal
  `<;>` warning was replaced by ordinary sequencing. The warning-bearing but
  successful pre-cleanup control log is retained separately. Final logs are clean.
- Two newly added numeric comparisons initially used unrealistically strict
  floating tolerances after cancellation. Their failed receipts are retained.
  The final comparisons include documented scale-appropriate absolute tolerances;
  source-exponent, sign, positivity, and counterexample assertions remain intact.
- The first gate wrapper invoked Lean outside the source root and failed before
  elaboration. Its log is retained in `logs/repro-failed-environment-01/`.

No failed or warning-bearing log is counted as a final passing receipt.

### 6.4 Actual registered Lake build

After P1 registered the library, I ran the lane-owned serialized Lake driver:

```bash
E2_LAKE_LOG=/workspace/nucleus/work/projects/p-e83e9260e97547f7bd74006cb6b6328f/repo/.ultramath/smxszekzx/m3/logs/lake-e2-build.log \
bash research/palomar-einstein/e2/scripts/lake_build.sh
```

It first ran P1's actual `scripts/prepare_oleans.py` environment/pin adapter, then
`lake build +<module>` for one module at a time, and finally
`lake build E2EarlyPapers`. The final invocation exited **0** in 12.7 s. Every module
row and the final library row has `exit_status=0`; the root manifest hash in this
receipt is `692df721e97b07ef1f083016b20b8f3be456d56b1620fc37d2e39da610459722`.
Thirty-four unique axiom reports are again all within the allowed set, with no final
warnings. Lake's output says the manifest has no package requiring upstream replay;
prebuilt dependencies were checked locally and no network mutation was used.

Resource deferrals split the receipt, transparently. `E2.Foundations` was genuinely
built in the preceding partial invocation (`Built E2.Foundations`, exit 0, 1.13 s,
max RSS 2,127,092 KiB), preserved in lane
`logs/lake-e2-foundation-build-and-defer.log`. The final invocation replayed that
object, genuinely built the other six modules, and replayed the complete
seven-module library target (`9 jobs` in Lake's replay counter). Its build times
were LightQuanta 1.23 s, BrownianMotion 5.14 s,
MassEnergy 1.43 s, Integrated 1.44 s, Controls 1.53 s, and the umbrella 1.43 s;
the final library replay took 0.12 s. Maximum observed RSS was 3,441,280 KiB.
Final receipt: `logs/lake-e2-build.log`. A driver-only process-count bug and two
resource deferrals are retained in the member history, not represented as passing
or failing Lean proofs.

This establishes the **E2 Lake library** under the active pin. It does not by itself
claim P1's separate all-lane `PalomarEinstein` aggregate or clean-copy gate, which
remains owned and audited independently by P1/P15.

## 7. Exact remaining gaps

1. **Jump-kernel to diffusion PDE:** state moment, localization, temporal-scale,
   and differentiability hypotheses on the historical density and jump kernel;
   derive the diffusion approximation with a bound on the neglected Taylor and
   short-time remainder. Lean's Gaussian moments do not prove this bridge.
2. **Point-source Gaussian:** for $D>0,t>0$, prove the displayed normalizing
   integral and heat-equation derivatives, with an appropriate initial-dirac or
   point-concentration limit. Neither the PDE verification nor $\int f=n$ is
   formalized here.
3. **Brownian foundations:** the osmotic/free-energy derivation and imported
   thermodynamic/Stokes premises are not rederived.
4. **Modern joint model:** no almost-sure path continuity, coordinate-independence
   theorem, or full three-dimensional joint distribution is proved.
5. **Other historical arguments:** the light-paper variational/blackbody/entropy
   arguments are not newly formalized by this finite algebra layer.
6. **Mass–energy import and generalization:** the earlier electrodynamic pulse
   transformation remains input; the source's extension to general energy-transfer
   mechanisms and universal rest energy is not a theorem of the two-pulse algebra.

`COVERAGE.tsv` records these gaps beside, rather than inside, the proved rows.

## 8. Reproduction and packaging

Requirements are the already configured Lean 4.35.0, exact active mathlib checkout,
Python 3 standard library, Git for read-only HEAD inspection, `/usr/bin/time`, and
`rg`. No network access, cache mutation, toolchain installation, or dependency
update is required. The lean scripts run sequentially; do not launch several E2
cold gates concurrently. `E2_RESUME=1` is only for an interrupted hash-matching
ledger, not for representing an old build as a fresh cold check.

- `DELIVERABLES.sha256`: final lane source, scripts, reports, and receipt hashes.
- `INPUTS.sha256`: prior Lean/report/script and contemporary witness hashes.
- `COVERAGE.tsv`: 34 proved theorems, seven definitions, four gaps, and
  checked/input/nonclaim rows, machine-checked against the axiom report.
- `SOURCES.md`: bibliographic identities, controlling source lines, and scope.
- `logs/repro/`: final focused gate receipts.
- `logs/lake-e2-build.log` and `logs/lake-e2-foundation-build-and-defer.log`:
  actual serialized Lake and earlier-foundation receipts; `scripts/lake_build.sh`
  reruns the registered E2 target without an all-lane build.
- Member `logs/`: additionally retains failed development and interrupted-gate
  evidence. Earlier swarm artifacts and all original proof files were not edited.
