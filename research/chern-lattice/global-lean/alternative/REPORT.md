# D4 — rational stereographic and solid-angle certificate

## Outcome and exact limit

**Verified partial extension, not a topological-degree certificate.**  Two D4
modules build under Lean 4.35.0 with only the standard axioms.  They prove the
actual stereographic derivatives and signed area form, evaluate the **entire
improper plane chart integral** as $4\pi$, and prove the actual QWZ normalized
coordinate derivatives and oriented solid-angle density.  They do not evaluate
the QWZ torus integral and do not infer $\deg n=1$.

This distinction is essential.  The target equality
$\int_{\mathbb R^2}4(1+u^2+v^2)^{-2}\,du\,dv=4\pi$ does not by itself prove the
value of a pullback integral over the torus.  No global-degree, regular-value,
closed-manifold Stokes, or covering-multiplicity fact is introduced as a
hypothesis.

## Public formal results

### `GlobalAlternative.lean`

For the accepted north stereographic convention, `stereo` is literally

$$n(u,v)=\left(\frac{2u}{D},\frac{2v}{D},\frac{1-u^2-v^2}{D}\right),
\qquad D=1+u^2+v^2.$$

The main declarations have the following content (their exact Lean types and
axiom reports are in the build log):

* `hasDerivAt_stereo_u`, `hasDerivAt_stereo_v`: the displayed rational tangent
  vectors are actual one-dimensional `HasDerivAt` derivatives, not informal
  Jacobian notation.
* `stereo_dot_self`: $n(u,v)\cdot n(u,v)=1$ for all real $u,v$.
* `stereo_oriented_area_deriv`: the actual derivative cross product satisfies

  $$n\cdot(n_u\times n_v)=\frac4{D^2}.$$

  `stereo_oriented_area_pos` proves strict positivity everywhere in this chart.
* `stereo_zero_zero` and `stereo_inverse_north`: the north value and recovery
  of the two coordinates by $n_i/(1+n_3)$.
* `hasDerivAt_radialPotential`: $-2/(1+r^2)$ has derivative
  $4r/(1+r^2)^2$.  The nonnegativity and at-infinity limit hypotheses of the
  nonnegative-derivative improper FTC are proved separately.
* `integral_radialDensity`: $\int_{(0,\infty)}4r/(1+r^2)^2\,dr=2$.
* **`integral_stereo_area_plane`**:

  $$\int_{p:\mathbb R\times\mathbb R}
  \frac4{(1+p_1^2+p_2^2)^2}\,dp=4\pi.$$

  The proof uses the library's actual polar Jacobian change-of-variables
  theorem, `Measure.volume_eq_prod`, the product-set integral theorem, and the
  improper FTC.  It is not a finite-grid or numerical computation.  The formal
  statement is a Lebesgue integral in the punctured plane chart; it is not a
  newly constructed manifold measure on $S^2$ or a degree theorem.

### `QWZSolidAngle.lean`

This file imports the checked D5 `GlobalDifferential` definitions of

$$d=(\sin x,\sin y,-1+\cos x+\cos y),\qquad r=\sqrt{|d|^2},\qquad n=r^{-1}d.$$

No competing QWZ definition or period/degree premise is introduced.

* `hasDerivAt_raw_u/v`, `hasDerivAt_radiusSq_u/v`,
  `hasDerivAt_radius_u/v`, and `hasDerivAt_normalized_u/v` prove all derivative
  links along arbitrary coordinate paths.  The square-root derivative uses the
  positive radius denominator established by D5.
* `normalizedTripleProduct` proves the general nonzero-radius projection
  identity used in solid-angle normalization.
* **`normalized_oriented_area_deriv`** and
  **`orientedArea_eq_mass_factor`** prove, using actual `deriv` terms,

  $$n\cdot(n_x\times n_y)
   =\frac{\cos x+\cos y-\cos x\cos y}{r^3}
   =\frac{1-(1-\cos x)(1-\cos y)}{r^3}.$$

* `orientedArea_zero` and `orientedArea_pi_pi` evaluate the density exactly as
  $1$ and $-1/9$.  Consequently `orientedArea_sign_change` proves that an
  unsigned global Jacobian argument cannot establish the desired oriented
  degree; a valid covering argument must account for orientation and sheets.

## Precise remaining global obstruction

The following is **not proved by these files**:

$$\int_{[0,2\pi]^2} n\cdot(n_x\times n_y)\,dx\,dy=4\pi.$$

Nor is an equivalent assertion made in terms of an `Ioc`/fundamental-domain
measure.  A direct one-variable fiber integration leads to non-elementary
elliptic-type integrals; numerical agreement with $4\pi$ is not used as a
proof.  The single-chart change-of-variables theorem in Mathlib involves an
absolute Jacobian determinant and injectivity, so it cannot be applied
silently to this sign-changing torus map.  A valid completion needs either:

1. a formal oriented covering/branched-cover partition with chart and measure
   hypotheses, or
2. an explicit Stokes/winding calculation on a fundamental cell with the pole
   charts and exceptional points handled, or
3. an independently justified closed-degree theorem (for example, a completed
   regular-value covering argument) followed by its integration theorem.

The file contains no declaration named `degree`, no integer Chern conclusion,
and no axiom-like standing hypothesis for these missing steps.

## Ordinary-model and elliptic delimiters

* The formal QWZ formula above uses exactly the accepted mass-minus-one
  trigonometric normalized map on the universal coordinate plane.  It is not a
  statement about the physical gap $2|d|$ and does not confuse it with the
  normalized companion gap $2$.
* The accepted ordinary regular-value conclusion $\deg n=1$ and $C_s=-s$ remain
  outside this D4 certificate until the global bridge above is completed.
  Elementary periodic Hamiltonian/projector results are being proved in other
  directions and are not duplicated here.
* This D4 work does not define or alter Weierstrass $\wp$, its lattice, or its
  pole charts.  It makes **no full elliptic periodicity, valency, or degree-two
  claim**.  The separate elliptic direction's continuous global projector
  results must be reviewed independently; a bounded stereographic theorem is
  not an elliptic certificate.

## Reproduction, versions and fidelity

Run from `.ultramath/smxt8mkwo/m4/`:

```bash
bash verify.sh 2>&1 | tee verify-output.log
```

The verifier performs a clean sequential rebuild of `GlobalAlternative.lean`,
the exact D5 source dependency `../m5/GlobalDifferential.lean` (output only in
this directory), and `QWZSolidAngle.lean`.  Every prover invocation is
`lean -j1`; no Mathlib rebuild is performed.  It scans sources for prohibited
holes/custom axioms and all three logs for `sorryAx`, and records source hashes
in `.check/source-hashes.txt`.

Observed environment:

* `lean --version`: Lean `4.35.0`, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`;
* `/opt/mathlib` resolves to `/opt/mathlib.4.35.0-56a005855ea1`;
* read-only command
  `git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD` returns
  `56a005855ea17e0b0958f73ec801ae140b0a1679`.

The build log contains `#print axioms` for every public theorem in the two D4
files.  Accepted artifacts under `research/chern-lattice/` were read only and
were not overwritten; all new artifacts are in this member directory.
