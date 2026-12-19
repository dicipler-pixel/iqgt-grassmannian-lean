# Global Lean extension — current status

## Formal periodicity now established

**Elementary torus:** `Real.Angle × Real.Angle` is the actual quotient `(R/2piZ)^2`. [PeriodicModel.lean](periodic-model/PeriodicModel.lean) proves global normalization and continuous descent for the trigonometric Hamiltonian and projectors, with 70 permitted axiom reports.

**Actual Weierstrass map:** the seven-module [elliptic package](elliptic/REPORT.md) uses the genuine convergent `PeriodPair.weierstrassP` definition from the configured Mathlib. It proves global invariance, pole order -2 and analytic reciprocal order +2, a continuous one-point extension, descent to the compact complex quotient torus, the continuous accepted normalized projector, H^2=I, selected and complementary band relations, and exact infinity fiber. The scalar pole junk value is never substituted for the pole limit.

Both conclusions are proved globally. They are not statements of a bare fundamental-grid periodicity premise.

## Other checked ingredients

- [GlobalDifferential](differential/GlobalDifferential.lean): genuine normalized real-analytic map, oriented identity north derivative and rank two.
- [EllipticTopology](elliptic/EllipticTopology.lean): compact quotient and analytic local inverses at nonzero-derivative points; openness and surjectivity are proved in the adjacent modules.
- [GlobalAlternative](alternative/GlobalAlternative.lean): exact signed stereographic area and the entire $4\pi$ plane chart integral.
- [QWZSolidAngle](alternative/QWZSolidAngle.lean): true arbitrary-coordinate derivatives and sign-changing oriented area density. The local solid-angle formula is not silently promoted to a torus integral.
- [Adversarial checks](computation/REPORT.md): 127 exact assertions, including a globally normalized unique-north cap with zero differential and degree zero. Such examples prevent using cardinality alone as degree.

## Still open

1. **Elementary topological degree one, hence the project-convention `C_s=-s`.**
2. **Elliptic topological degree/valency two, hence `C_s=-2s`.** The current package gives two preimages away from every half-period, not an upper multiplicity bound or absence of further preimages. A translated-cell global zero-minus-pole count (or a rigorous substitute degree proof) is still required.
3. Manifold-smooth bundle semantics and the folded rank-one variant remain separate from the established continuous quotient matrix family.

No general regular-value/topological-degree or Chern theorem is assumed. No Python quadrature, finite grid or cardinal-only fiber count substitutes for that bridge. Physical gap `2|d|` for the elementary Hamiltonian is not confused with the normalized gap `2`.

## Receipts and integration

Six first-stage reports were independently reviewed and accepted. The backend swarm has since ended with the two other directions stopped without full solutions: the degree-focused lane and the auditor. The auditor artifacts are not being counted as an accepted separate team verdict. The conference of six accepted component reports does not mean the complete requested degree-plus-periodicity certificate is solved. See `degree/README.md` for the distinct partial infrastructure and the unsubmitted failed regularity draft. An additional public partial replay reached its 180-second command timeout during its first module without producing a compiled artifact; resource inspection then showed 2.4 GiB free available memory. It is recorded as uncompleted verification, not a passing build.

Project-facing replay paths were corrected from the original member layout. The theorem source files and their reported source hashes are unchanged; only verifier dependency/output path resolutions changed. All final integrated elliptic/alternative/differential replays pass. Each directory contains its source files, reports, verifier, raw build receipt and current generated hashes.
