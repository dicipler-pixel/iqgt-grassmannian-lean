# D8 cross-artifact review and replay receipts

This supplements the self-contained mathematics in `AUDIT.md`. Hashes identify
only the snapshots actually read or replayed. A passing finite script is not
promoted to elliptic analysis, degree theory, physical realization, or a Lean
certificate. No other member's source was edited and no network request,
installation, commit, or publication action was made by this audit.

## Independent mathematical verdict

The ordinary elliptic A--D argument in D1/D3/D6/D7 was independently
recomputed: the two chart projectors agree on overlaps, all derivatives descend
through the quotient edges, the pole expansion has zero first derivative, the
exact spectrum has cross-gap $2$, regular preimages give degree $+2$ and
$C_s=-2s$, and the four unfolded critical points have **rank-zero** QGT. The
fold adds a rank-one locus only where $\wp'\ne0$; scaling the lattice makes the
whole $|\wp|=1$ locus avoid critical points. These arguments do not infer a
Chern jump from $\det g=0$.

The rank-two direct sum in D4 has the stated selected/complement spectra
$\{-3,-1\}$ and $\{+1,+3\}$ because its qubit Hamiltonian is
$-sN\cdot\sigma$ while $P_s$ selects the $+s$ Bloch eigenvalue. Its scalar QGT
and Chern trace reduce to the nontrivial line plus a trivial line. The asserted
global two-column Stiefel obstruction is correct: such a frame would trivialize
a bundle with nonzero first Chern integer.

The QWZ arithmetic is an independent simpler realization. For the D2 mass sign
$d=(\sin x,\sin y,\cos x+\cos y-1)$, exact algebra gives
$R=|d|^2=1+2(1-\cos x)(1-\cos y)\in[1,9]$,
$T=d\cdot(d_x\times d_y)=\cos x+\cos y-\cos x\cos y$, and
$\det g=T^2/(16R^3)$. Its regular north value has only $(0,0)$ as preimage,
with oriented identity derivative, so $\deg N=+1$ and $C_s=-s$. At
$(\pi/2,\pi/2)$, $N_x=N_y=(-1,-1,-2)/(3\sqrt3)$ and
$g=\left(\begin{smallmatrix}1&1\\1&1\end{smallmatrix}\right)/18$ while the
physical $d\cdot\sigma$ gap is $2\sqrt3$. The separate mass-plus-one example
proved in `AUDIT.md` has opposite degree/sign and is not confused with this
one.

## Stable replay receipts

### D1 elliptic model

Independent exact replay exited 0 in 2.2 s and byte-matched the integrated JSON:

```text
acfa0724cefb35bcde53b92c13fd798f42a08fb05596bdccf646dba36cc8afbb  MODEL.md
b618d86d47dc7ab0a12abad95fc587e10cd80085e9176a8103d1bf1ffcdacdf6  checks.py
b1fc71dcb0b48d4944d6417b0abbac78aea8974fabd90a1a42b33bddf0feff63  checks-output.json
```

The member-owned `.ultramath/smxt45yqa/m1/SHA256SUMS` matches those integrated
bytes. Audit output: `d1-checks-replay.json`. The ordinary report, including its
scaled-fold tangent and pole asymptotics, was checked independently. Its cited
special-function inputs remain ordinary standard mathematics rather than
claims established by the finite script.

### D3 Dirac/CP1 alternative

Independent exact replay exited 0 in 2.8 s, byte-identical to its 69-check
receipt:

```text
c1ba145fd8e3e723be48e202cf848f2675096c6ef5786615f9204c1f27404583  REPORT.md
f3f4b63cb20d324d24f08e688fd4e5782872027b5f2a778b5260382a0093ccc4  exact_checks.py
24d230e04f027ab6616d467395035ae6d59479ff9de04a9af538da22758b5548  CHECKS.txt
```

Audit output: `d3-exact-replay.txt`. Minor prose scope note: the local
finite-value half-period expansion must exclude the pole class $0$; its separate
pole expansion supplies the correct pole argument. No chart, sign, gap, frame,
or fold-arithmetic blocker was found.

### D4 rank-two/Stiefel model

Independent exact replay exited 0 and byte-matched the 53-assertion receipt:

```text
fd183395980fc9c5bb58a9d0345d74b358722e8a65fd892f97834f97d5c8e7cc  checks.py
555d8427d38836516ca7b3d56ca90cad320b687673da7ce95f40abaf452f12f7  checks-output.json
```

Audit output: `d4-checks-replay.json`. Analytic periodicity and degree remain
ordinary proof, exactly as its report states.

### D6 exact/numerical adversary

A fresh copy under my own `.scratch/d6-replay/` exited 0 in 7.2 s with 85 exact
and 19 high-precision assertions. The JSON was byte-identical to the recorded
one:

```text
9eb64dc920f0ab8dac3ae683e231d430f197efb7141232f9252f240cfca0d8f9  checks.py
5cc7aa1c36ae6680f6fdc7ef382f6d6c82a5ddcf2754786d35ad4addfb4d17db  check-output.json
```

Only the absolute output filename differed in `run.log`, as expected from the
fresh directory; the lane receipt compares JSON, not log paths. I explicitly
checked the grid normalization: its integrand is
$\rho=|\wp'|^2/(1+|\wp|^2)^2$, so the area form is $4\rho\,dx\,dy$ and
$\int_T\rho=\pi\deg=2\pi$, not the sphere area $8\pi$. Its folded
$3.479\times10^{-8}$ residual and coarse-grid failures are reported as
numerical under-resolution, not hidden or promoted to degree evidence.

### D7 narrow sources

The verifier was copied with its manifest to my scratch directory and run
against the existing read-only reviewed cache, without refetching. A local
symlink preserved the literal recorded `--source-dir .scratch/sources` string.
Exit status was 0 with 58 assertions; both stdout and file JSON byte-matched:

```text
8bc151814d794354a33f86c9875d67db5f80f938f1b00aeb24b0e7d71cb431ce  verify_sources.py
4ba5e55dbdac51ec0b1294a7fdb3e57b8a8870875a15058cbb36a8b9d11cf5d7  source_manifest.json
809cbed06c879291fcfafc95d855fa76dd4c93a7b6bc50108ee8a92edda45561  verification.json
```

Audit outputs: `d7-verification-replay.json` and
`d7-verification-stdout.json`. I checked the local proof of ramification,
degree, and covering integration and the exact scale-separation inequality.
The replay verifies all declared source hashes and five McMullen text excerpts;
I did **not** independently reread all 183 PDF pages. Full-text inspection is
source-lane evidence, explicitly distinguished from my replay.

## Corrected QWZ code/proof mismatch

The first `check_qwz.py` snapshot read here asserted, at
$(\pi/2,\pi/2)$, that $N_x+N_y=0$ and that the off-diagonal Gram entry was
$-1/18$. Direct differentiation of its own $d$-vector instead gives
$N_x=N_y=(-1,-1,-2)/(3\sqrt3)$, positive off-diagonal entry, and kernel
$\partial_x-\partial_y$. The unchanged full replay at that time exceeded a
300-second timeout and left `d2-qwz-replay.txt` empty (SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`). The
original snapshot hash was **not** recorded and is unknown.

The corrected source uses the equal derivatives, positive Gram matrix, and
$\partial_x-\partial_y$ kernel. Its fresh replay exited 0 in 6.4 s with 57
assertions and byte-matched output:

```text
07f3ef978b58d543d31fc2752e8eb5418d06483f471033ecc42dfe982a2cb1e2  check_qwz.py
806c2128e6d560c4d74c7a6652b020749df0d09b38e857555dcba8795ed2fc30  check-output.txt
```

Audit output: `d2-qwz-corrected-replay.json`. My first board warning mistakenly
attached this post-repair hash to the old snapshot; that metadata error was
explicitly retracted on the board. The mathematical mismatch and timeout are
still preserved above.

## Lean status at this review

The stable `ChernProjector.lean` (SHA-256
`98623b38a6dc45af6fde00e437876f6079ffc710af0cf4f8ac80f5387f3f3546`) was
cold-copied and rebuilt under Lean 4.35.0, compiler
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, using `lean -j1`. Exit
status was 0. All 16 printed declarations reported exactly the permitted
axioms `[propext, Classical.choice, Quot.sound]`. The source contains no
` sorry `, `sorryAx`, `admit`, `native_decide`, or custom axiom declaration.
It proves actual homogeneous/affine projector-chart identities for this
candidate, including nonzero scale invariance and explicit pole matrices; it
honestly does not prove $\wp$-periodicity or degree.

The separate in-progress `Ramification.lean` is **not yet accepted here**. A
copied mid-edit snapshot failed elaboration with unsolved matrix-entry goals
and derivative/typeclass mismatches. An initial second-stage import also needed
the audit directory prepended to `LEAN_PATH` so it could find the locally built
module. A second distinct snapshot, SHA-256
`0620384d70a1a08a5637532ce20fb6cea5e10e85d881910c2d9c02cbfc8f44d8`, also
failed with unsolved real/imaginary matrix-entry goals and nonexistent
`HasFDerivAtFilter.congr_deriv` projections; its log is
`.scratch/d5/Ramification-next-audit.log`. The member source changed during
these checks; only a final stable successful receipt should supersede these
non-final failure records. Core logs are under `.scratch/d5/`. No more than one
Lean build was run at a time.

## Own harness and retained audit failures

`AUDIT.md`, `audit_checks.py`, and `audit_checks.json` give the independent
self-contained proof and 79 exact symbolic assertions. The own-script failure
in the first $\gamma$-infinity assertion, the own-draft QWZ gap/normalization
mismatch, and the exact degree-zero spherical-suspension counterexample are
preserved in `AUDIT.md`. In particular, normalized $N\cdot\sigma$ has constant
gap $2$; the variable QWZ gap $2|d|$ belongs to $d\cdot\sigma$ with the same
spectral projectors.
