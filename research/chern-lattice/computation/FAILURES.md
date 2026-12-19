# Failure and correction log

This log distinguishes harness defects, numerical under-resolution, and actual
candidate counterexamples. Every listed failing run was followed by a complete
rerun, not by deleting the assertion.

## Harness defects fixed

1. **Unsimplified equality.** The first run stopped at `finite chart trace
   zero: False`. SymPy structural `==` had compared an unsimplified rational
   expression rather than its simplified value. Comparisons were changed to
   symbolic equations tested by simplifying the difference, and matrix tests
   retain entrywise simplification. A second Boolean-wrapper issue
   (`condition is not True` while printing `True`) was also fixed.
2. **Free $s$ outside the projector domain.** Direct QGT formulas initially
   used a free real symbol $s$, while $P_s=(I+sH)/2$ is idempotent only for
   $s=\pm1$. The free-$s$ computations correctly supplied factors $s^2$ and
   $s^3$ and hence did not match projector identities. All QGT, folded-metric,
   and trigonometric assertions now explicitly run at both allowed signs. No
   universal $s^2=1$ substitution is imposed on uncomputed expressions.
3. **Trigonometric curvature sign.** The initial expected sign was negative.
   Direct matrices instead gave $\Omega^s_{xy}=s\sin(y)/2$. Independently,
   $n\cdot(n_x\times n_y)=-\sin y$, confirming the matrix sign. The assertion
   and report were corrected. This does not affect the alternative's exact
   degree-zero conclusion.
4. **Unstated Laurent correction in a numerical test.** At $z=10^{-8}$, the
   raw leading-term pole test failed with residual $5.0\times10^{-34}$. The
   actual expansion is
   $\zeta/z^2-1=-z^4/20+O(z^8)$. The test now checks the residual after that
   exact first correction, rather than demanding that an asymptotic expression
   satisfy an unrelated $10^{-52}$ tolerance.

## Numerical failures and convergence checks

* At $N=24$, the unfolded integral was $2\pi+1.33650017694\times10^{-10}$ and
  failed an initially chosen $10^{-16}$ numerical tolerance.
* At $N=40$, the unfolded test passed, but the folded test failed with residual
  $6.4033134571\times10^{-4}$. It was not accepted as a degree check.
* An independent convergence run at 40-digit precision produced these folded
  residuals $\int\lambda_\gamma-2\pi$:

  | $N$ | residual |
  |---:|---:|
  | 20 | $+3.7046382\times10^{-2}$ |
  | 30 | $+8.9390976\times10^{-3}$ |
  | 40 | $+6.4033135\times10^{-4}$ |
  | 60 | $-1.0215169\times10^{-5}$ |
  | 80 | $+3.4790595\times10^{-8}$ |

  The unfolded residuals in that same run were
  $7.57\times10^{-9},1.52\times10^{-13},1.15\times10^{-18},
  -8.76\times10^{-29},-3.77\times10^{-39}$, respectively. The folded integrand
  needs finer resolution near the pole/fold features. Final receipts use
  $N=80$, report the residual, and set only a $10^{-6}$ numerical threshold.
  They do not promote the integral to a proof.

## Actual mathematical negative control retained

The spherical suspension
$n=(\sin y\cos x,\sin y\sin x,\cos y)$ on $(\mathbb R/2\pi\mathbb Z)^2$ has gap
$2$ and metric rank loss, but its exact curvature integral is zero. This
candidate fails gate C. It remains in the permanent test suite specifically to
falsify any inference from smooth periodicity plus $g$-degeneracy to nonzero
Chern number.

No final failed exact assertion is hidden in `check-output.json`; that receipt
is written only after the complete exact and numerical sections pass.
