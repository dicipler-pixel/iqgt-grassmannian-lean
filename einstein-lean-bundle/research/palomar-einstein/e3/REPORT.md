# P4 / E3 — equivalence and Entwurf integrated build report

## 0. Outcome and boundary

The E3 lane is a substantive, reproducible Lean development under
`research/palomar-einstein/e3/`, mirrored in this member directory. It preserves
all 14 accepted E3 theorem statements under the new namespace
`PalomarEinstein.E3`, adds 30 production declarations and 8 focused negative
controls, and checks all 52 declarations with `#print axioms`. Every axiom list
is precisely `[propext, Classical.choice, Quot.sound]`.

This is a **finite first-order coefficient, finite $4\times4$ matrix, and
scalar one-variable calculus** development. It is not exact accelerated-frame
geometry, smooth-manifold geometry, a variational field theory, an Entwurf
field-equation proof, or a generally covariant GR proof. The local working
standard is provisional; no externally certified “Palomar standard” is claimed.

Dependency DAG:

```text
Historical.Clock ────────┐
Historical.Metric ───────┼─> Integrated ─> E3 (production umbrella)
Historical.Dynamics ─────┘                    └─> Controls ─> checks/Axioms
```

There are no inter-lane or member-local imports and no cycles. Controls are not
imported by the production umbrella. P1 owns and added the root library entry
`E3EquivalenceEntwurf`; this lane did not edit the root manifest.

## 1. Inputs and source fidelity

The closed accepted baseline was inspected, not treated as a new API by fiat.
Current hashes rechecked from the original files:

| Evidence | Current SHA-256 | Use |
|---|---|---|
| `.ultramath/smxs5s3ep/m3/lean/EquivalenceEntwurf.lean` and retained E15 E3 copy | `93dd46cfba8ecb8d9c6e99be33df8d2153f21e011a16d269e9647a00a0ebb618` | Accepted 14 declarations and hypotheses |
| `.ultramath/smxs5s3ep/m3/REPORT.md` | `c6e0dd1f41dd8c78e9db07cf29399aca81c318a0886020e244631542cc41ae40` | Exact historical scope and edition gaps |
| 1907 facsimile, Schilpp 21 / CPAE 2 Doc. 47, including 1908 corrections | `c17768a4775fb709ba2d5ca688b5416972d683b9e0b00a8d2c9d909320427cec` | §§17–20 and *Berichtigungen* anchors |
| Einstein–Grossmann 1913 offprint, Schilpp 53 / CPAE 4 Doc. 13 | `6519527900aa6e8baeec0e8831a5e4c73d6c1407237049db9ebf3f333f71cf22` | I §§1–3 anchors and sign convention |
| Authorized Beck translation of Doc. 13 | `c7e63b4eac1be1a39b2c44e9d47cfa651e60a4fe6eef7e1799d7f38f515b6f41` | Reading/edition comparison, not original edition |
| Baseline independent SymPy checker | `e48a0d629aa4a127b3daaa32fa5de1b4724d56ce6df9df08fb4ee3e3e51d1a1a` | Rerun unchanged as `checks/derive_baseline.py` |

The retained reading aids have hashes
`e04e52f1e7efc050ae48f79a6775b4717432e7660298d8c89c27138e97c44202`
(1907 facsimile OCR),
`c23d9077a0196d5a548ca534f9521fd00b2aa7abd665b65a9adac388894ead23`
(1913 original OCR), and
`b2791b2c44257b47019ff31ade37ebdcf6d0d5f4275330b2e9b61cf7b7fcc0bb`
(translation OCR). The three smaller 1907 excerpts mirrored under `sources/`
have hashes `b7cc5ed168eb57db0eb300fa77ffe83676dc582240942e6a58f571b55484be29`,
`c112b6585cdaaedb3038aa09526be6cffdb0d6f72a060a142c7519f5ae6c24da`, and the
facsimile-OCR hash above. OCR is only a reading aid; equation roles are taken
from the accepted facsimile/edition audit. The p. 99 acceleration and
first-approximation clarification was rechecked in that excerpt. No later 1914
added *Bemerkungen* are attributed to the 1913 offprint.

`manifests/COVERAGE.tsv` machine-links every one of the 52 declarations to an
actual module, anchor, finite/calculus layer, and hypothesis/scope statement.
`checks/DECLARATIONS.tsv` is generated from the current source declarations, not
from paper numbering alone.

## 2. Current production sources and hashes

| Module | SHA-256 |
|---|---|
| `PalomarEinstein/E3/Historical/Clock.lean` | `3f68cf313b7acbf0620dd85c0ed0bb6d75ea24715b514797fa2afce8b55300ea` |
| `PalomarEinstein/E3/Historical/Metric.lean` | `a2c422c44c4b938ef817a4e5f501e01ef0e6cee987ba57bdc1a5f042fab3453b` |
| `PalomarEinstein/E3/Historical/Dynamics.lean` | `c71a5b573ef8e823542dbb098619e0f83753370a4526cae47b82e3a20d896e08` |
| `PalomarEinstein/E3/Integrated.lean` | `09cdd56909ce071bf00eaca4ea54ff67124bd9c473fbbcdeab87d9a121ce1c65` |
| `PalomarEinstein/E3.lean` | `e2ff6b994b8a73d65d7ce79cd02c42a27392de02acc0decb28e3fdd8fa701e6b` |
| `PalomarEinstein/E3/Controls.lean` | `10c9bd870a36783006a38acaf7c962c4207e794e63db5250996aeb7c9cad2910` |

The same hashes occur in `manifests/SOURCES.sha256` and P1's generated global
DAG at registration time. If another actor subsequently changes those central
manifests, this lane's own hashes and copied sources remain the evidence to
recheck; no rewrite of prior accepted history is proposed.

## 3. Proved mathematical layer

### 3.1 1907 first-order clocks and effective coefficient

`localTime_of_firstOrder_simultaneity` keeps $c\ne0$, the supplied linearized
simultaneity equation, and $v=\gamma\tau$ as hypotheses. The conclusion is
$$\sigma=\tau\left(1+\frac{\gamma\xi}{c^2}\right),$$
not exact hyperbolic motion. The 1908 correction explicitly limits the velocity
premise to first approximation. `gravitationalLocalTime` uses only
$\Phi=\gamma\xi$; `localTime_rate_factor` separately requires $\tau\ne0$.

For $u=\gamma\xi/c^2$, the sign-domain wrappers prove:

* $-1<u$ makes the linearized rate positive, and $u<-1$ makes it negative;
* positive $\tau$ transfers those signs to `acceleratedLocalTime`;
* the exact two-position difference is $\tau\gamma(\xi_2-\xi_1)/c^2$;
* actual `HasDerivAt` statements give $d\sigma/d\tau=1+u$,
  $d(1+u)/d\xi=\gamma/c^2$, and the exponential comparison derivative $e^u$;
* assuming $c\ne0$, the effective coefficient's potential derivative is $1/c$,
  and under $\Phi=\gamma\xi$ its spatial derivative is $\gamma/c$.

The exponential is never silently substituted for the first-order equation.
The exact residual, strict sign, and new quadratic bound are
$$\tau e^u-\tau(1+u)=\tau(e^u-1-u),$$
$$0<\tau e^u-\tau(1+u)\quad(\tau>0,\ u\ne0),$$
$$|\tau e^u-\tau(1+u)|\le|\tau|u^2\quad(|u|\le1).$$
The last uses active Mathlib's `Real.abs_exp_sub_one_sub_id_le`. A negative-time
version proves that the signed gap reverses when $\tau<0$. No equality of the
exponential and truncation, uniform bound outside $|u|\le1$, or exact Rindler
metric is asserted.

### 3.2 1913 finite metric and inverse

The covariant matrix and separately written contravariant matrix are
$$g=\operatorname{diag}(-1,-1,-1,c^2),\qquad
h=\operatorname{diag}(-1,-1,-1,(c^2)^{-1}).$$
Lean coordinates are `Fin 4`, with time index 3 corresponding to printed index
4. Production declarations expose $g_{00}=-1$, $g_{33}=c^2$, $g_{03}=0$, and
$h_{33}=(c^2)^{-1}$. The proofs establish

* symmetry and the full double-sum line element
  $-dx^2-dy^2-dz^2+c^2dt^2$;
* $\det g=-c^2$, and $\det g\ne0\iff c\ne0$;
* both $hg=I$ and $gh=I$ under $c\ne0$;
* left- and right-inverse uniqueness, again with explicit finite hypotheses.

This convention agrees in signature and time-index convention with the E8/E11
GR layers. E1 remains the separate $(+---)$ source convention. No connection,
curvature, covariance, or geodesic theorem is inferred from these matrix facts.

The opposite local-sign display in 1913 I §3 is **not** silently normalized.
The literal purely spatial unit example gives $-1$ under the §1–2 metric and
$+1$ under the opposite display. This rejects an unexplained unchanged
identification, but does not by itself prove an Einstein error: the local
variables may involve another convention or transformation. The
edition/convention issue remains open, and the matrix alone does not settle it.

### 3.3 Static scalar dynamics and force sign

For $H=-m\sqrt{c^2-q^2}$ and $s=\sqrt{c^2-q^2}$, actual `HasDerivAt` proofs
under $0<c^2-q^2$ give
$$\frac{dH}{dq}=\frac{mq}{s},\qquad \frac{dH}{dc}=-\frac{mc}{s}.$$
`staticForce_eq_deriv_staticHamiltonian_mul` identifies the displayed force
with $(dH/dc)\,cGradient$ in that same domain. This is a coefficient-level chain
rule, not the full Euler–Lagrange equation.

The exact scalar Legendre calculation and rest limits are
$$q\frac{dH}{dq}-H=\frac{mc^2}{s}\quad(0<c^2-q^2),$$
$$E(q=0)=mc\quad(c>0),$$
along with $dH/dc|_{q=0}=-m$ for $c>0$. At $q=0$,
$$\operatorname{staticForce}=-m\,cGradient\quad(c>0),$$
whereas the actual negative-$c$ result is $+m\,cGradient$. $c\ne0$ alone is
therefore insufficient for the advertised sign. Here $q$ is intentionally the
paper's **scalar speed parameter**; these declarations are not mislabeled as a
full three-vector variational gradient.

### 3.4 Integrated wrappers only do what their hypotheses say

`effectiveLightSpeed_eq_mul_firstOrderClockRate` is coefficient substitution
using $\Phi=\gamma\xi$.
`entwurfMetric_quadratic_eq_radicand_mul` assumes $dt\ne0$ and
$$q^2=\frac{dx^2+dy^2+dz^2}{dt^2},$$
then proves
$$\operatorname{metricQuadratic}(g,(dx,dy,dz,dt))=(c^2-q^2)dt^2.$$
This identifies the Hamiltonian radicand as coordinate algebra. It is not a null
geodesic, local-to-global transformation, variational trajectory, or E11
stationarity theorem. `entwurfMetric_invertible_package` merely packages the
nonzero determinant and both inverse identities under $c\ne0$.

## 4. Focused negative regression controls

All eight are kernel-checked propositions, not expected-compiler-failure tests:

| Declaration | Counterexample checked |
|---|---|
| `zero_c_inverse_control` | At $c=0$, the temporal product entry is $0\ne1$. |
| `unrestricted_inverse_control` | Rejects $\forall c,\ hg=I$. |
| `opposite_signature_spatial_control` | Unit spatial interval is $-1\ne+1$. |
| `exponential_identity_control` | At $\tau=u=1$, the exponential and truncation differ. |
| `unrestricted_clock_positivity_control` | At $u=-2,\tau=1$, the linearized clock is $-1$. |
| `negative_time_exponential_gap_control` | At $\tau=-1,u=1$, the signed residual is negative. |
| `negative_c_force_control` | $m=cGradient=1,c=-1,q=0$ gives force $+1$, not $-1$. |
| `local_sign_identification_control` | The §1–2 unit spatial interval plus $1$ is zero. |

Together with the positive domain theorems, these guard the actual missing
hypotheses rather than merely checking notation or hashes.

## 5. Actual verification and resources

### 5.1 Toolchain and dependency pin

All final compiles ran with

```text
Lean (version 4.35.0, x86_64-unknown-linux-gnu,
 commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
/opt/mathlib HEAD 56a005855ea17e0b0958f73ec801ae140b0a1679
```

No dependency was upgraded or downgraded and no other toolchain was installed.
Focused checks use the configured `LEAN_PATH`, prefixing only this lane's own
`build-focused` output. Root Lake checks use P1's verified prebuilt-artifact
adapter. Network proxies were blocked in the successful Lake commands; no
network mutation was required or performed.

### 5.2 Clean final-path focused rebuild

Command actually run from `research/palomar-einstein/e3/`:

```bash
E3_MAX_WAIT_SECONDS=600 ./scripts/build_focused.sh
```

`logs/focused-driver.retry.receipt` records exit 0. The script removes only its
own generated `build-focused/`, regenerates the declaration/axiom ledger, hashes
the exact inputs, builds serially with `lean -j 1`, and reruns all exact and
receipt checks. `logs/BUILD_SUMMARY.tsv` records:

| Module | Exit | Elapsed s | Max RSS KiB |
|---|---:|---:|---:|
| `Clock.final` | 0 | 2.13 | 2,686,960 |
| `Metric.final` | 0 | 1.40 | 2,258,308 |
| `Dynamics.retry4` | 0 | 1.86 | 2,687,600 |
| `Integrated.final` | 0 | 1.35 | 2,740,364 |
| `E3.umbrella.retry2` | 0 | 1.24 | 2,722,424 |
| `Controls` | 0 | 1.38 | 2,738,472 |
| `Axioms` | 0 | 1.31 | 2,723,720 |

Every final build log is empty of warnings and errors. These are fresh final
path elaborations, not just replayed prior oleans. The first driver attempt
compiled six modules but stopped before the axiom step because its idle-process
query mishandled `ps` returning 1 when no compiler existed. The control-flow
repair and rerun are actual receipts, not a falsified pass. That partial run is
preserved in `logs/attempts/focused-partial-*` and is not counted as success.

### 5.3 Root Lake module builds

From `research/palomar-einstein/`, the seven commands
`lake build +PalomarEinstein.E3.Historical.Clock`, `+...Metric`,
`+...Dynamics`, `+PalomarEinstein.E3.Integrated`, `+PalomarEinstein.E3`,
`+PalomarEinstein.E3.Controls`, and `+checks.Axioms` were run **serially**.
Their lane-local receipts are in `logs/lake-serial/`; every exit is 0 and no
warning occurs. Elapsed/max-RSS pairs in seconds/KiB are respectively
1.56/2,691,832, 1.33/2,258,572, 1.54/2,692,916, 1.33/2,740,736,
1.23/2,719,944, 1.23/2,739,984, and 1.23/2,721,592. The axiom Lake log again
contains all 52 permitted lists.

A preliminary guessed `lake -j 1 ...` failed immediately with `unknown short
option '-j'` before compiling anything. It is retained as
`logs/lake-focused.*`, not rewritten into a passing command. Lake 5's active
interface has no such option; the successful serial per-module form above is
also the form used by P1's topological driver. No full root aggregate or
root-wide cold-clone result is claimed by this lane.

A separate **lane-level artifact-free cold copy** was then made under the
member scratch area. Only `PalomarEinstein/`, `checks/`, `scripts/`, `sources/`,
and `manifests/` were copied; there was no `build-focused/`, no inherited `logs/`,
and no project olean. The same command rebuilt all seven modules with exit 0,
with elapsed/max-RSS pairs 2.01/2,677,908, 1.30/2,250,684, 1.81/2,678,520,
1.33/2,731,008, 1.25/2,713,216, 1.35/2,729,644, and 1.23/2,714,112 (seconds/KiB).
All source hashes, source-map rows and 52 axiom reports matched, and both exact
scripts passed. `logs/clean-copy-driver.receipt` records the clean input
condition and exit 0; detailed cold receipts are under `logs/clean-copy/`.
The temporary copy was removed after validation. This does not claim P1/P15's
independent root-wide cold-build result.

### 5.4 Axioms, exact scripts and receipt audit

`checks/generate_axioms.py` finds 52 theorem declarations, including all 14
accepted baseline names, and emits the exhaustive audit. `checks/Axioms.lean`
was compiled both directly and through Lake. `checks/verify_receipts.py` parses
long `#print` outputs across line wraps and checks the exact ordered declaration
set, all eight controls, source-map coverage, final warning-free receipts, and
permitted axiom sets. It exits 0 with
`ALL E3 LOCAL RECEIPT CHECKS PASSED`.

Both independent exact scripts ran at the final paths:

```bash
python3 checks/derive_baseline.py
python3 checks/derive_extended.py
```

They exit 0 and respectively print `ALL SYMBOLIC CHECKS PASSED` and
`ALL EXTENDED EXACT CHECKS PASSED`. They independently compute the local-time
algebra, derivative/Legendre expressions, determinant/inverse/line element,
radicand identity, both rest-force signs, finite counterexamples, and exponential
series. These scripts supplement, but never replace, the Lean proofs.

### 5.5 Linter and development-failure triage

No linter was disabled. The initial real-number import deprecation was repaired
by importing active `Mathlib.Basic.Real.Basic`; direct `Deriv.Add` imports were
made explicit; unnecessary sequence-focus tactics were removed; and two
pre-import declaration-doc headers were corrected to ordinary comments. Earlier
proof-elaboration failures remain in timestamped receipt families under `logs/`.
No failing file is included among the seven final passing build logs. The final
source scan finds no `sorry`, `sorryAx`, `native_decide`, `admit`, custom axiom,
or hidden semantic substitution.

## 6. Exact unproved remainder

1. **Exact accelerated geometry and global domain.** Nothing here derives
   constant proper acceleration, Rindler coordinates, or the global validity of
   $\sigma=\tau e^u$. The clock work remains first order with explicit signs.
2. **Nonhomogeneous redshift.** The extra 1907 §19 nonhomogeneous-field
   assumption and signal-propagation hypotheses are not supplied, so no general
   redshift theorem is claimed.
3. **1907 electrodynamics.** Starred field variables, the full corrected
   transformations (31a)–(32b), light bending and gravitational mass of energy
   are not formalized. Effective-speed algebra is not curved-spacetime Maxwell
   theory.
4. **1913 dynamics and restricted covariance.** Equations (18), (19), (21),
   stress-energy/pseudo-tensor data, conservation, the weak-field extraction,
   and the intentionally restricted covariance of the Entwurf field equations
   remain unproved. They cannot be inferred from the diagonal metric.
5. **Scalar versus full variation.** The scalar $q$ derivative and Legendre
   identity do not furnish a smooth three-vector or manifold Hamiltonian
   formalization, full Euler–Lagrange equation, or physical trajectory.
6. **Edition signs.** The I §3 opposite local-sign display still needs a
   source-based explanation. The counterexample blocks silent identification,
   not further historical interpretation. The separate 1914 added remarks also
   remain outside this lane's source coverage.
7. **No general analytic/manifold bridge or corpus promotion.** No smooth
   chart, Lorentzian metric, curvature, general covariance, or whole-paper /
   whole-corpus completion is asserted. No IQGT/UPG/Yamagishi analogy or claim
   is introduced, and all earlier files remain untouched.

The strongest verified statement is therefore a first-order 1907 clock and
effective-coefficient package with quantitative truncation control, plus an
explicit 1913 finite metric/inverse and regular scalar Hamiltonian/force/energy
package. Its actual hypotheses and negative controls are executable. The field
dynamics, general analytic bridge, and edition-sign interpretation remain
exactly the open work above.
