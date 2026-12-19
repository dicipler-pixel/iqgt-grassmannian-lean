# E1 primary-text and derivation audit

## Scope and source status

Lane E1 covers Einstein's **1905 journal article**, *Zur Elektrodynamik
bewegter Körper*, especially the introduction and Kinematical Part, §§1–5.
This is not the 1916 GR article, not Lawson's 1920 authorized translation of
*Relativity* (Gutenberg #30155), and not the 1920 Saha translation of this
article. No corpus-completion or priority claim is made.

### Sources actually used

1. **Original German journal article, facsimile.** Albert Einstein,
   *Zur Elektrodynamik bewegter Körper*, *Annalen der Physik*, whole-series
   volume **322**, issue **10** (1905), pp. **891–921**; also cited as
   *Annalen der Physik*, series 4, volume **17**. Leipzig: Johann Ambrosius
   Barth; received 30 June 1905. DOI `10.1002/andp.19053221004`.
   Open reproduction: Zenodo record <https://zenodo.org/records/7113360>,
   metadata <https://zenodo.org/api/records/7113360>, file URL recorded in
   `sources/SOURCES.txt`. Local file:
   `sources/einstein-1905-electrodynamics-zenodo.pdf`, 31 pages,
   SHA-256 `5b368b416cd283e0995e6385fba3dbc45494585143ffd4a361f05b3e3a06d4ad`.
   Its MD5 `c6a0c6d5d645aea28aa402074f044d09` matches Zenodo's record.
   The PDF has no useful text layer (`pdftotext` produced only page breaks), so
   it was retained as a facsimile, not falsely described as OCR-read. PDF p. 16
   was separately rendered to `sources/facsimile-p906.png`, SHA-256
   `880f766d23ae239dbb85d5cc8472631bd055759b50c83d92e9fdd0aef71f6ea8`.
   Adversarial visual examination confirms that printed p. 906 has `cos α` in
   the outer denominator; the render command and status are in
   `logs/facsimile-p906-render.log`.

2. **Full proofread German text with original page anchors.** Wikisource,
   *Zur Elektrodynamik bewegter Körper*, permanent revision `oldid=5052298`:
   <https://de.wikisource.org/w/index.php?title=Zur_Elektrodynamik_bewegter_K%C3%B6rper&oldid=5052298>.
   The page identifies the source index `Einstein-Elektrodynamik.djvu` and
   reports all 31 pages at quality level 4. Local HTML:
   `sources/wikisource-de.html`, SHA-256
   `1c0a1683cfc3dd8ca991fbfdf6ecb997cd321f22a73a330f18556ec5a89d0098`.
   `sources/wikisource-de-pages.txt` is my text extraction, preserving its
   MathML source expressions and explicit original-page markers. I closely
   audited pp. **891–907** (introduction and all of §§1–5), and separately read
   the raw page source for pp. **902, 905, 906**, saved as
   `sources/wikisource-p902.wiki`, `wikisource-p905.wiki`, and
   `wikisource-p906.wiki`. This is full-text primary-source evidence for the
   lane, not an abstract or secondary summary, but it is a **transcription**,
   subordinate to the facsimile wherever they differ. In particular, its p. 906
   outer denominator has `sin α`, whereas the original facsimile (PDF p. 16,
   printed p. 906) clearly has `cos α`. Adversarial facsimile re-rendering
   established this correction. Every p. 906 claim below therefore names the
   facsimile or the transcription explicitly; no Einstein/1905 publication
   error is claimed.

3. **Independent facsimile file underlying that transcription.** Wikimedia
   Commons, <https://commons.wikimedia.org/wiki/File:Einstein-Elektrodynamik.djvu>,
   original file <https://upload.wikimedia.org/wikipedia/commons/e/eb/Einstein-Elektrodynamik.djvu>.
   Local file: `sources/einstein-1905-electrodynamics.djvu`, 31 pages,
   SHA-256 `0f3b2f23e2cbae625a68a6181af7bc739efee669fb9afe6a8a3fa059cffc575f`.
   Its SHA-1 `f2669479f51e02f26483ebdd98db83198bf214ff` matches the Commons
   structured-data checksum.

4. **Corrected English comparison text, explicitly not the original edition.**
   *On the Electrodynamics of Moving Bodies*, Perrett–Jeffery English
   translation in *The Principle of Relativity* (Methuen, 1923), as edited in
   HTML by John Walker in 1999: <https://www.fourmilab.ch/etexts/einstein/specrel/www/>.
   Local file `sources/fourmilab-en.html`, SHA-256
   `3ff9759092803a6d8375e037122b458ff944776fdc6a5994369bb045b5893ebb`.
   Its own “About this Edition” says that it changes Einstein's `V` to `c`
   and adds editorial corrections. §§1–5 and the editor's notes were read.
   It cannot be cited for what the 1905 German page literally prints.

### Access holes

- Wiley DOI page <https://onlinelibrary.wiley.com/doi/10.1002/andp.19053221004>
  returned a **Cloudflare human check** to automated access. It was not
  retried or circumvented; the open facsimiles above were used instead.
- The old Princeton URL `https://einsteinpapers.press.princeton.edu/vol2-trans/154`
  redirected to the new Einstein Database landing page and did not expose the
  article text in the fetched response. It is not treated as full text read.
- Internet Archive was cited by Wikisource but not independently fetched. No
  edition-scan availability claim is made beyond the two downloaded files.

## Notation and normalization

Einstein uses `V` for light speed, `v` for frame speed, and
`(x,y,z,t) ↦ (ξ,η,ζ,τ)`. His
`β = 1/sqrt(1-(v/V)^2)` is the modern Lorentz factor, not its reciprocal.
The Lean file sets `V=1` and uses `Vec4.t = V*t`, so every velocity is divided
by `V`. Lorentz-positive signature is `(+---)`:
`minkowski a b = a.t*b.t-a.x*b.x-a.y*b.y-a.z*b.z`. These four components are
an explicit modern finite-dimensional representation. Einstein's `ξ,η,ζ,τ`
are coordinate symbols here, not a tensor-index convention.

Einstein's 1905 derivation predates Minkowski's four-dimensional geometric
formulation. He proves the **spherical light-wave** relation on p. 901. The
full bilinear Minkowski invariant in Lean is therefore marked **proof
strengthening**, not a statement attributed verbatim to Einstein.

## Step map: assertions versus derivations

### A. Introduction and synchronization (pp. 891–895, §1)

**Asserted/postulated:** relativity and source-independent light propagation
in vacuum; rigid-body Euclidean kinematics; a coordinate system in which the
Newtonian equations hold (the English footnote adds “to the first
approximation”). These are not theorems in the article.

**Definition and consistency assumptions (p. 894):** clocks at `A,B` are
synchronous when

`t_B-t_A = t'_A-t_B`.

Einstein assumes the definition is contradiction-free for arbitrarily many
points and asserts symmetry and transitivity. The further empirical relation
is `2*AB/(t'_A-t_A)=V`. This light-signalling definition supplies the meaning
of simultaneity used by the later algebra; it is not logically derived from
the two postulates.

### B. Moving rod and relative simultaneity (pp. 895–897, §2)

The two postulates are restated explicitly on p. 895 for frames in uniform
translatory motion. For a rod moving longitudinally, catching and returning
light signals respectively require forward speed `V-v` and closing speed
`V+v` in `K`, hence Einstein's equations

`t_B-t_A = r_AB/(V-v)` and `t'_A-t_B = r_AB/(V+v)`.

The physical regime must make these denominators positive, in particular
`0≤v<V` in Einstein's forward-moving example. The Lean work uses the cleaner
signed strengthening `|v|<1`, after normalization. The observers comoving
with the rod fail the §1 synchronization test although the clocks are
synchronous in `K`; this is the article's operational argument against
absolute simultaneity. The separate event-coordinate theorem under “Formal
counterpart” below is a direct algebraic strengthening.

### C. Coordinate transformation (pp. 897–902, §3)

1. **p. 898, asserted structural inputs:** common origins at time zero,
   aligned axes, uniform translation, identical measuring rods and clocks,
   and **linearity from the homogeneity attributed to space and time**.
   Put `x'=x-vt`. Synchronization requires `(τ0+τ2)/2=τ1`. Substituting
   `x'/(V-v)` and `x'/(V+v)` for the two travel times gives the displayed
   functional equation.

2. **p. 899, infinitesimal step:** with `A=x'/(V-v)+x'/(V+v)`, first-order
   expansion of that equation cancels `τ(0,0,0,t)` and yields
   `τ_t*A/2 = τ_{x'}x' + τ_t*x'/(V-v)`. Division by `x'` gives the printed
   PDE and then

   `τ_{x'} + v/(V^2-v^2)*τ_t = 0`.

   The transverse equations are `τ_y=τ_z=0`. Linearity and zero initial
   offset therefore give `τ=a*(t-v*x'/(V^2-v^2))`, with an initially unknown
   `a=φ(v)`. A differentiability/finite-increment qualification is implicit
   in “infinitesimally small”; no nonlinear version is proved.

3. **pp. 899–900, light rays:** from `ξ=Vτ` and `t=x'/(V-v)`,
   `ξ=a*V^2*x'/(V^2-v^2)`. Transverse rays give
   `η=a*V*y/sqrt(V^2-v^2)` and the analogous `ζ`. Substitution of
   `x'=x-vt` and definition of `β` yields the four `φ(v)β` equations printed
   on p. 900.

4. **p. 901, light-sphere check:** if `x^2+y^2+z^2=V^2t^2`, direct
   substitution gives `ξ^2+η^2+ζ^2=V^2τ^2`. In normalized coordinates the
   residual before choosing `φ=1` is actually `φ^2` times the original null
   quadratic form, so nullness is preserved even before the scale is fixed.
   This is a derivation of light-cone compatibility, not yet the full
   Minkowski bilinear invariant.

5. **pp. 901–902, scale:** inverse application gives
   `φ(v)φ(-v)=1`; symmetry of a perpendicular moving rod gives
   `φ(v)=φ(-v)`. **Hypothesis correction:** these two equations alone imply
   only `φ(v)^2=1`, hence `φ=±1`; `φ≡-1` is an exact algebraic alternative.
   Selecting `+1` uses the positive transverse-length/coordinate-orientation
   convention implicit in Einstein's immediately preceding measurement
   argument (equivalently, continuity and `φ(0)=1`). This is an implicit
   premise, not a counterexample to the physically normalized transformation.

The final transformation printed on p. 902 is

`τ=β(t-v*x/V^2)`, `ξ=β(x-vt)`, `η=y`, `ζ=z`.

### D. Physical consequences (pp. 903–904, §4)

At the moving origin `x=vt`, substitution in the exact time equation gives

`τ=β*t*(1-(v/V)^2)=t/β=t*sqrt(1-(v/V)^2)`.

This exact clock-rate relation is formalized. Einstein then expands
`1-sqrt(1-(v/V)^2)= (v/V)^2/2+O((v/V)^4)`; that asymptotic remainder estimate
and the polygonal/continuous-clock extensions are not formalized in this lane.

### E. Velocity addition (pp. 905–907, §5)

Einstein sets `ξ=w_ξ τ`, `η=w_η τ`, `ζ=0`. Solving the inverse of the p. 902
transformation gives the printed p. 905 equations

`x=(v+w_ξ)t/(1+v*w_ξ/V^2)`,

`y=sqrt(1-(v/V)^2)*w_η*t/(1+v*w_ξ/V^2)`, `z=0`.

In normalized units write `w_ξ=w*cos α`, `w_η=w*sin α`, `D=1+v*w*cos α`.
The direct square computation is

`D^2*(U_x^2+U_y^2)`

`= (v+w*cos α)^2+(1-v^2)*(w*sin α)^2`

`= v^2+w^2+2*v*w*cos α-(v*w*sin α)^2 =: N`.

Under the physical sublight assumptions, `|v*w*cos α|≤|v|*|w|<1`, so `D>0`;
the identity also shows `N≥0`. Consequently `U=sqrt(N)/D`.

**Facsimile versus transcription (p. 906, first display).** The original
facsimile (Zenodo PDF p. 16, printed p. 906, SHA-256 above) clearly has the
correct outer denominator `1+v*w*cos α/V^2`. It therefore agrees exactly with
the direct computation above; no original-publication correction is made.

By contrast, the quality-4 Wikisource transcription and its raw page source
have outer denominator `1+v*w*sin α/V^2`. This is a **Wikisource transcription
defect**, not an Einstein or 1905 publication error. Walker's English text
also has `cos`; its editor's note *4 is not needed for this comparison.

The transcription formula has an exact counterexample, restored to ordinary
velocity units: `v=w=V/2`, `α=π/2`. Then the facsimile/direct denominator
`D=1` and `N=7V^2/16`, so both the original publication and the direct
transformation give `U^2=7V^2/16` (hence `U=√7 V/4`). The transcription's
`sine` denominator instead yields `(√7 V/4)/(1+1/4)=√7 V/5`, whose square is
`7V^2/25`. Lean's neutrally named `transcription_p906_counterexample` proves
the normalized squared values `7/16` and `7/25`; it refutes **only the
transcription formula**.

The same p. 906 later sets `v=V` in the collinear formula. Its displayed
`U=(V+w)/(1+w/v)=V` is therefore mathematically valid, since `v=V` at that
step, although replacing lower-case `v` by `V` makes the notation clearer. It
is **not** counted as an independent mathematical error.

For signed collinear velocities with `|v|,|w|<1`, the Lean theorem is
stronger than Einstein's positive-only inequality argument. Let
`u=(v+w)/(1+v*w)`. Then `1+v*w>0`, and

`1-u=(1-v)(1-w)/(1+v*w)>0`,

`1+u=(1+v)(1+w)/(1+v*w)>0`.

Thus `|u|<1`. Also `u(1,w)=1` whenever `1+w≠0`, proving exact light-speed
invariance. The group-composition assertion at the end of §5 is not promoted
to a formally proved group theorem here.

## Formal counterpart and fidelity boundaries

`E1.lean`, namespace `EinsteinSteps.E1`, contains no `sorry`, no
`native_decide`, and no custom axioms. It proves:

- correct `γ²(1-v²)=1`, and refutes the seed identity for every nonzero
  admissible velocity;
- full scaled and Lorentz-boost bilinear invariance, interval and null-cone
  invariance;
- inverse boosts, the exact time-difference formula, and non-simultaneity for
  spatially separated initially simultaneous events when `v≠0`;
- the exact moving-origin clock rate;
- collinear addition, signed sublight closure and light-speed fixed point;
- the two-dimensional squared-speed identity, matching the original facsimile,
  and an exact counterexample to the **Wikisource transcription only**.

The **initial seed snapshot's** purported `gamma_sq_mul_sub` is false: with
`s=sqrt(1-v²)>0`, its left side is `(s/s)^2=1`, not `1-v²`. At `v=1/2` it
would assert `1=3/4`. The correct normalization is `γ²(1-v²)=1`, used
throughout the replacement. Here “seed” means my read-only initial snapshot
`ElectrodynamicsSeed.lean`, SHA-256
`d2ca918fb05782ddfada9d63616e93cb02de0aee23289d3dd3c5fe0ba6248a8b`.
Its direct recompilation failed (exit 1) on the false normalization and other
elaboration errors; see `logs/seed-initial-snapshot-recompile.log`.

The shared root file changed independently during this run (not edited by this
lane). At the final baseline check, its SHA-256 was
`f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946`;
it already contained the corrected normalization and compiled with exit 0
(`logs/seed-original-recompile.log`). Thus the refutation above does **not**
accuse that now-correct shared revision. No shared seed file was overwritten
by this lane.

### Deliberately unproved / remaining formal statements

- A Lean theorem taking square roots of the corrected two-dimensional
  squared-speed identity, with explicit `D>0` and `N≥0`, is not included;
  the strongest compiled statement is the exact squared identity. Its missing
  statement is, in normalized notation:
  `0<D → 0≤N → sqrt(U_x^2+U_y^2)=sqrt(N)/D`.
- General-`V` rather than normalized versions, the `O((v/V)^4)` clock
  expansion, length contraction as a geometric rod statement, and the full
  boost-group composition law are not claimed as Lean theorems.
- No electrodynamical §§6–10 results are formalized here, and the close text
  audit does not extend beyond p. 907. The lane covers §§1–5, not the entire
  1905 article or corpus.
