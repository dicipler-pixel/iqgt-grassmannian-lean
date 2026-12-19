# Addendum: independently checked exact global finite-fiber count

The upper-count audit in `../REPORT.md` remains valid, but its statement that an
exact-two wrapper had not yet been exported is superseded by the newer module
audited here.

## Exact theorem and mathematical meaning

At source SHA-256
`e64f9de1db3a3f65fd3564c7635d0c0482a9e63157a17cb118a317998feccda5`,
`WeierstrassExactCount.lean` independently compiles and exports:

```lean
ChernLattice.OrderBound.exists_exact_zeroMultiplicity_count
  (L : PeriodPair) (a : ℂ) :
  ∃ s : Finset ℂ,
    (∀ z ∈ s, z ∉ L.lattice) ∧
    (∀ z ∈ s, L.weierstrassP z = a) ∧
    (∀ z ∈ s, ∀ w ∈ s,
      (z : ChernLattice.Global.ComplexTorus L) = (w : ℂ) → z = w) ∧
    (∑ z ∈ s, zeroMultiplicity L a z = 2) ∧
    (∀ w : ℂ, w ∉ L.lattice → L.weierstrassP w = a →
      ∃ z ∈ s, (w : ChernLattice.Global.ComplexTorus L) = (z : ℂ))
```

Thus for **every** period pair and **every finite target**, there is an
exhaustive, duplicate-free finite system of quotient-fiber representatives
whose total genuine zero multiplicity is exactly two. The last conjunct is
important: this is not merely the existence of a convenient subset with sum
two. Every plane representative of the fiber is congruent modulo the actual
period lattice to a member of the set.

The source's two cases are exactly the expected fiber semantics:

* If `z` and `-z` are the same quotient class, `2*z` is a period. The proved
  half-period derivative-zero argument, the one-or-two order classification,
  and the converse exclusion of order one at zero derivative make the
  exhaustive representative set the singleton `{z}` with multiplicity two.
* Otherwise `z` has nonzero derivative (otherwise the critical-point theorem
  would collapse the two classes). Evenness supplies the distinct second
  class `-z`; both representatives have multiplicity one and `{z,-z}` has sum
  two. Exhaustiveness follows from the independently audited plus/minus fiber
  classification.

Consequently a regular target has exactly two simple quotient preimages,
represented by their actual classes, while a folded attained half-period value
has one double preimage. The old surjectivity theorem is used only to obtain
an initial genuine preimage of the finite `OnePoint ℂ` value; the earlier
lower-two-preimage theorem is not used as the upper argument. No branch value,
cubic-discriminant, or regular-value premise is added.

Naturalization again occurs only after the separate theorem that every actual
zero has finite `WithTop ℤ` order one or two. No top-order zero is discarded by
`untop₀.toNat`.

The accepted infinity case remains the previously proved single quotient pole
of order two. Combining finite and infinity targets covers the full sphere,
but no new manifold mapping-degree or Chern-class theorem is asserted.

## Independent replay and dependencies

I added accepted `RiemannSphere.lean`, `EllipticOpen.lean`, and
`EllipticFibers.lean` byte-identically to the previously rebuilt scratch tree,
then ran, serially with the local directory prepended to the configured
`LEAN_PATH`:

```text
lean -j1 -o RiemannSphere.olean RiemannSphere.lean
lean -j1 -o EllipticOpen.olean EllipticOpen.lean
lean -j1 -o EllipticFibers.olean EllipticFibers.lean
lean -j1 -o WeierstrassExactCount.olean WeierstrassExactCount.lean
lean -j1 -o ExactValencyAudit.olean ExactValencyAudit.lean
```

All five exited `0` on Lean `4.35.0`, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`. Raw timestamps, statuses,
commands, and logs are in `check/`. `check/ExactValencyAudit.lean.audit.log`
contains the full theorem signature and its axiom report, exactly
`[propext, Classical.choice, Quot.sound]`. The source has no `sorry`,
`sorryAx`, `admit`, `native_decide`, custom axiom, or unsafe declaration.

Additional frozen identities:

```text
e64f9de1db3a3f65fd3564c7635d0c0482a9e63157a17cb118a317998feccda5  WeierstrassExactCount.lean
8398752c41a9cb1aa0dbbb576d610048df134578cb5c58a6cdb8394395b7670f  ExactValencyAudit.lean
7d89a4d3f59d36df9566d8e2f81a2753e9bcc7189b4605c5b98bdf82bf012cea  accepted RiemannSphere.lean
883d4f7c3074bec815f69900935ede34eb34892b4d60d37844f6314e1fdb001f  accepted EllipticOpen.lean
6a14fcc2c0e6ba3fdf02744eb655c21fcd7000ff659199f053c05d7752a122b8  accepted EllipticFibers.lean
```

At replay completion, the m1 exact-count source was still byte-identical to
the audited copy. No accepted source was edited, and coordinator integration
remains a separate step.
