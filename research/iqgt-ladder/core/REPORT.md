# D1 core intrinsic geometry — completion report

## Outcome

The full mathematical note is `CORE.md`. Its new derivation is an exact residual form of the metric–curvature slack. For real projector tangents, with $X=J_ΠV$, $r=g(V,V)$, $y=g(V,W)$, $x=g(X,W)=Ω/2$, and $\widetilde Z=rW-yV-xX$,

$$\|\widetilde Z\|_g^2=r(rg(W,W)-y^2-x^2).$$

For $V\ne0$, this is $\det G-Ω^2/4=g(V,V)\|W-aV-bX\|_g^2$, where $a=y/r$ and $b=Ω/(2r)$. Saturation is therefore exactly $W=aV+bJ_ΠV$; the same identity gives the orientation and every zero case. This is new to the present proof record, not a priority claim for the standard determinant inequality.

## Formally proved

`Residual.lean`, SHA-256 `4332ab20b5a9993306a9945234497f2e624be570e8519531120e945bf6dacad6`, proves the abstract real-inner-product identity, squared bound, residual equality criterion, and both all-case versions including $V=0$. Lean 4.35.0 with mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679` elaborated it with `env LEAN_PATH="$LEAN_PATH" lean -j1 Residual.lean`, exit status 0. All five axiom prints contain only `propext`, `Classical.choice`, `Quot.sound`. The full receipt is `lean-build.log`.

The matrix/projector bridge is not claimed in Lean. It remains to instantiate the theorem with the Frobenius inner product and prove $J_Π$'s two compatibility hypotheses and $Ω=2g(J_ΠV,W)$.

## Algebraic and exact counterexample results

- The sign calibration is $J_Πσ_x=-σ_y$, $Q(σ_x,σ_y)=i$, $Ω(σ_x,σ_y)=-2$, and $Ω(σ_x,J_Πσ_x)=2$. Literal $iV$ is not a self-adjoint extremizer.
- On complexified $A=E_{12},B=E_{21}$ at $P=\operatorname{diag}(1,0)$: $Q(A,B)=0$ but $i\operatorname{Tr}P[A,B]=i$. Hence the raw commutator identity cannot be extended without self-adjointness; HS extensions require the null-block quotient.
- Rank-one selection in dimension three gives a strict pair with $g_{VV}=g_{WW}=D=1$ and $Ω=0$. Only the one-complex-dimensional two-band frame sector forces universal pair saturation.
- Exact layer controls separate a zero real induced layer from a zero total tangent and exhibit a nonzero complexified induced layer with zero own-layer $Q$ but total $Q(A,A)=1$.
- $F_Q=4g/k$ is rederived only for $\rho=Π/k$, unitary tangent motion, and the stated SLD convention. No entropy implication is made.

`core_residual_checks.py` passed at the delivered lane path with 16 exact seeded matrix fixtures and all symbolic/negative controls. Its JSON and two identical logs are supplied. This is exact fixture checking, not formal proof of the general matrix statements.

## Literature and compatibility boundaries

The determinant bound, compatible complex structure, real saturation family, induced-layer frame decomposition, and two-band saturation are marked REUSED-known in `CORE.md`; the current corrected proposition and primary-source ledger establish their prior status. I read the current D2 layers, D5 models, D7 sources, and D8 audit artifacts before comparing conventions. No bridge to moving-layer dynamics, Chern walls, non-Abelian data, spacetime geometry, baths, or dissipation is inferred here.

## Decisive next tests

1. Build the Lean Frobenius/operator bridge and use the signed qubit pair as a regression theorem.
2. Add the nonzero division step to the Lean residual-to-partner corollary while retaining a $V=0,W\ne0$ countertest.
3. Independently cold-copy the final hash-matched Lean file and compare all five axiom reports and signed values; no cold Lean rebuild is claimed by this lane.
4. Cross-check any layer consumer against both real-zero and complex-null examples, and any $4g/k$ consumer against its actual populations and SLD convention.
