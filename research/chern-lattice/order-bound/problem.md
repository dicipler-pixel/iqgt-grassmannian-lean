# Problem for this focused formalization phase

Continuing the preserved Chern-lattice work, prove and certify a **global finite-
target upper multiplicity bound for the genuine Mathlib Weierstrass
function**, over every `L : PeriodPair`, with no square-lattice restriction,
regular-value assumption, numerical hypothesis, or supplied desired-count axiom.
Preserve and certify the repaired `dot_N_fderiv` helper and every earlier phase.

The upper-count form is: for every `a : ℂ` and `s : Finset ℂ`, if all members
of `s` are outside `L.lattice`, satisfy `L.weierstrassP z = a`, and represent
pairwise distinct classes of `ChernLattice.Global.ComplexTorus L`, then

```lean
∑ z ∈ s, zeroMultiplicity L a z ≤ 2
```

The natural-valued multiplicity must be derived from the genuine
`meromorphicOrderAt (fun w ↦ L.weierstrassP w - a) z : WithTop ℤ`, not silently
replace an infinite order by zero. A stronger exhaustive exact-two count for
all finite targets is acceptable and useful, but a contour-order sum need not
be assumed if another genuine analytic proof is available.

For the helper, retain the actual statement

```lean
ChernLattice.GlobalDegree.dot_N_fderiv (p v : ℝ × ℝ) :
  ChernLattice.GlobalDegree.dot (ChernLattice.GlobalDegree.N p)
    ((fderiv ℝ ChernLattice.GlobalDegree.N p) v) = 0
```

Theorem sources must compile on Lean 4.35.0, use only
`{propext, Classical.choice, Quot.sound}`, and contain no `sorry`, `sorryAx`,
`admit`, `native_decide`, custom axioms, or unsafe semantic shortcuts. Preserve
failed drafts and exact hashes, distinguish numerical diagnostics from proofs,
and use at most two Lean `-j1` processes campaign-wide. No external
publication or changing the earlier accepted mathematical artifacts is part
of this task.

A general manifold mapping-degree theorem, a formal `c₁ = -2s` bridge, or a
completed alternative contour/topological proof is not part of this scoped
goal. Those are tracked separately in `OPEN-DEGREE-BRIDGE.md` and the partial
route reports.
