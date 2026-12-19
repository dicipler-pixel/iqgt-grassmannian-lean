# Contour and averaging lane — preserved partial infrastructure

## Scope

This is a **partial** development preserved after the separate ODE proof of the
general finite-fiber order bound was accepted. It is not a second global
valency proof and never supplies a degree or Chern theorem.

The coordinator independently rebuilds these three modules with `verify.sh`:

* `DiskArgumentPrinciple.lean`: for globally meromorphic `f` with every order
  different from `⊤`, positive `R`, and no zero/pole on `Metric.sphere c R`,
  evaluates the logarithmic-derivative circular integral as `2πI` times the
  genuine divisor sum on the closed disk. The normalized identity is also
  proved. These boundary hypotheses are not asserted to hold for a particular
  Weierstrass target or circle without proof.
* `LogDerivIntegrable.lean`: proves local area-integrability of the logarithmic
  derivative of such a meromorphic function. It does not provide joint
  measurability in center and angle or any iterated-integral interchange.
* `CellDecomposition.lean`: constructs the point-set equivalence
  `Λ × fundamentalDomain ≃ ℂ`, where `(ell,r)` maps to `r-ell`.
  It is not a measure isomorphism or a Fubini/tiling theorem.

Other `*.lean` sources, probes and logs from m3 are copied here as development
history, not certified conclusions. In particular `PeriodicCell.lean` and its
empty `PeriodicCell.log` are the last unfinished snapshot, not a passed build.

## Still-open analytic obligations for this alternative route

1. Choose good circles, or integrate over centers while reconciling sets of
   bad circles, without assuming the desired zero-free conclusion.
2. Prove the kernel/counting identity for balls translated across a genuine
   fundamental domain, including finite-support and tiling justification.
3. Establish the relevant joint measurability, iterated integrability, Fubini
   and infinite translated-cell sum/integral interchange.
4. Prove periodicity of the resulting center-averaged circular integral and
   compare radii to obtain an **unweighted** cell divisor sum zero.
5. Pass between the resulting disk/cell accounting and a specified half-open
   translated fundamental cell, including boundary conventions.

The conditional cell arithmetic in `../library/` begins only after that sum-zero
statement is supplied. No numerical integral discharges any step here.

The accepted route to the requested upper and exact global finite-fiber count
is instead `../valency/`; the partial contour route is not a dependency.
