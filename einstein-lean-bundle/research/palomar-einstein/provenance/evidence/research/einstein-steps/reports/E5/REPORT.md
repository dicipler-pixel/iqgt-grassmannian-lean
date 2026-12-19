# E5 — Lawson's *Relativity: The Special and General Theory*

## 1. Outcome and scope

I read the Preface, all 32 chapters, and Appendices I–IV in Project Gutenberg
#30155 (37/37 body units present), including its notes and symbol list. This is a
complete reading of the **present electronic body**, not a claim that every
print edition, the omitted Appendix V, the 1905 electrodynamics paper, or the
1916 journal article has been covered.

The main bibliographic correction is unavoidable: #30155 is not a clean 1920
facsimile. Its catalogue calls it a revised Methuen 1924 publication, its
internal HTML also says “Source: … (1920)” and “this revised edition: 1924,”
and the transmitted Appendix IV cannot be assigned naively to 1920. I therefore
use **Lawson/#30155 electronic text** for section anchors, **Lawson/#5001** for
accessible formula transcriptions, and the **1921 Henry Holt facsimile** for
printed-page and selected equation checks. These are not merged into one
edition.

The formal result is a checked algebraic core, not a full-book or full-GR
formalization. It contains the Appendix I coefficient calculation, standard
boost and real interval invariance, light-ray invariance, relativity of
simultaneity, the literal rod/clock relations, velocity addition, the exact
Fizeau truncation remainder and refractive-index identity, the inertial /
gravitational-mass ratio, the complex imaginary-time identity, and one 2-D
Gaussian-coefficient normalization check. It has no `sorry`, `native_decide`,
or custom axiom, and its printed axioms are only `propext`,
`Classical.choice`, and `Quot.sound`.

## 2. Primary texts and local evidence

All files below were fetched successfully over HTTP(S), without CAPTCHA or a
rate-limit response. The raw bytes are retained locally under `sources/`.
SHA-256 identifies the electronic bytes used, not a publisher's immutable
edition identifier.

| Witness | Exact status used | SHA-256 |
|---|---|---|
| [PG #30155 HTML](https://www.gutenberg.org/files/30155/30155-h/30155-h.htm) | Lawson authorised translation; electronic release 2009, updated 2023. Catalogue: revised edition, Methuen 1924. Internal metadata is internally inconsistent with a simple “1920 only” label. | `18597624dcce41dd6e120492fba1c74da4b7e505764ad86d730b624bbfb25738` |
| [PG #30155 catalogue](https://www.gutenberg.org/ebooks/30155) | Revised edition; Original Publication “Methuen & Co Ltd, 1924.” | `91cb7f01b1f19091a5c29a5ead423d97ece84b9e9ff2e517bb751c54dc2663c1` |
| [PG #30155 plain text](https://www.gutenberg.org/cache/epub/30155/pg30155.txt) | Search/check copy; display equations remain image names. | `86ed8156239455cbb6ed33e06097707d3ab7c40d46e9aa5ff32d3c3f94ef68fd` |
| [PG #5001 HTML](https://www.gutenberg.org/files/5001/5001-h/5001-h.htm) | Catalogue: Methuen 1920; revised by Richard Tonsing. Colophon says an earlier Gutenberg/ERA text was converted to TEI and reviewed against the 1921 Internet Archive edition. It makes modern editorial insertions and retains later material; it is not an untouched 1920 facsimile. | `acde535167f6553af9e646f0301d83cf3e3b3978c4bae8170a34091455897c6d` |
| [PG #5001 catalogue](https://www.gutenberg.org/ebooks/5001) | Original Publication “Methuen & Co Ltd, 1920”; points to #30155 as a later print edition. | `0531e14ff4d1e009fc76cab2d204a869a3faaf942814119c37d03e24c4c8fad1` |
| [IA `cu31924011804774` facsimile PDF](https://archive.org/details/cu31924011804774) | Title page: Henry Holt and Company, **1921**, translated by Robert W. Lawson; copyright page 1920. IA metadata says 1920. Used for title/contents, page starts, Appendix I pp. 139–145, and targeted page checks—not claimed as an end-to-end reading. | `39e74de07afc3eb9d98605957e0fa486896d9fe0851b18a12ddbf5580910538a` |
| [IA public metadata](https://archive.org/metadata/cu31924011804774) | Bibliographic/access comparison. | `d0995458cf7f31d4c58673f6c610855a38798db435ae45e415c5a2dd34fdc975` |
| IA DjVu OCR | Search copy only; equations are often OCR-damaged. | `d9d1d8d24d89e06424fc6bd3df5251e18e737bc43dcccc2b55fbc476a31031cc` |

The exact electronic anchors cited below are `#chap01` … `#chap37` in
#30155 and `#ch1` … `#ch32`, `#app1` … `#app4` in #5001. Paragraph labels
such as `chap34.p12` refer to my stable paragraph-numbered reading copy
`audit/lawson30155-fulltext.txt`; they are not paragraph numbers printed by
Einstein or Methuen.

Reading scope is exact:

* **Full electronic body read:** #30155, Preface + chapters I–XXXII +
  Appendices I–IV, in four byte ranges covering the complete extracted body.
* **Compared selectively:** #5001 front matter/colophon and mathematical
  sections, formula SVGs, Appendix I/II/IV and back matter. All 225 formula
  instances (163 unique SVG files) were indexed in `audit/equation-index.tsv`;
  no additional reading is inferred from duplicate titles. It was not claimed
  as a second independent edition reading merely because the wording is similar.
* **Facsimile selectively read:** Henry Holt 1921 title/copyright/contents,
  Appendix I pp. 139–145, Section XII p. 44, Section XXV p. 104, Section XXVII
  p. 111, and generated text needed to establish the printed page-start map.
* **Not available in the #30155 body:** Appendix V. Its TOC entry says it was
  added at the fifteenth reprinting and was omitted for copyright permission.
  Appendix V is therefore **0/1 read**, not silently counted as covered.

## 3. Section-by-section inventory and evidentiary status

The page column gives the **starting printed page in the 1921 Henry Holt
facsimile**, from its own contents pages; it is not pagination falsely imputed
to the 1920 Methuen, 1924 revised, or Gutenberg edition. Codes:

* **L** — a stated algebraic/geometric subset is checked in `lean/Lawson.lean`.
* **D** — a derivation or independent reconstruction is given in this report
  (not necessarily machine-formalized).
* **A** — assertion, empirical report, or theoretical result whose derivation is
  not supplied by this popular text; retained only as source-reported/unproved.
* **M** — definition, postulate, methodological discussion, or motivation, not
  a deduction of a mathematical theorem.

| Unit | 1921 p. | Actual content and boundary | Status |
|---|---:|---|---|
| Preface | v–vi | Popular but exact exposition; empirical foundations are explicitly treated less fully. | M |
| I. Physical Meaning of Geometrical Propositions | 1 | Pure geometry versus geometry supplemented by the rigid-body distance convention. | M |
| II. The System of Co-ordinates | 5 | Rod-based distance and Cartesian coordinates; Euclidean/rigid-body hypotheses. | M |
| III. Space and Time in Classical Mechanics | 9 | Frame-relative trajectories and operational time data. | M |
| IV. The Galileian System of Co-ordinates | 12 | Law of inertia and definition of Galileian reference frames. | M/A |
| V. The Principle of Relativity (Restricted Sense) | 14 | Restricted relativity is postulated and motivated by mechanics/isotropy, not mathematically proved. | M/A |
| VI. Classical Addition of Velocities | 19 | Provisional `W=v+w` follows only with absolute common time and frame-independent walking distance. The text later rejects those premises. | D |
| VII. Apparent Incompatibility with Light Propagation | 21 | Applying VI gives `w=c-v`; constancy of light and empirical background are reported, not derived. | D/A |
| VIII. On the Idea of Time in Physics | 25 | Midpoint simultaneity is a stipulation; notes add transitivity/synchrony and identical-clock-rate physical hypotheses. | M/A |
| IX. Relativity of Simultaneity | 30 | Moving-midpoint train argument and frame dependence of simultaneity. | D/L |
| X. Relativity of Distance | 34 | Rest-frame versus embankment measurement of the same moving interval. | M |
| XI. Lorentz Transformation | 36 | Standard-configuration equations; Galilean contrast; positive light ray `x=ct -> x'=ct'`. Detailed coefficient derivation is deferred to Appendix I. | L |
| XII. Moving Rods and Clocks | 42 | Simultaneous-endpoint rod length and proper/coordinate clock rates. | L |
| XIII. Velocity Addition and Fizeau | 45 | Equation (B), its two truncations, and `n=c/w`; experimental support and Lorentz priority are reported separately. | L/A |
| XIV. Heuristic Value of Relativity | 50 | Lorentz covariance as a condition on candidate laws; not itself a field-equation derivation. | M |
| XV. General Results | 52 | Relativistic energy/mass formulas are said to follow from Maxwell theory, but the electrodynamical calculation is omitted; later editorial `E=mc²` note is not Einstein's 1920 derivation. | A |
| XVI. Experience and Special Relativity | 58 | Aberration, Doppler effect, electrons, Michelson–Morley and contraction; calculations and experiments are reported, not reproduced. | A |
| XVII. Minkowski's Four-dimensional Space | 65 | Four coordinates and the *imaginary* time substitution; analogy to Euclidean rotations. | M/L |
| XVIII. Special and General Principle | 69 | Preliminary equivalence of arbitrary reference bodies; special relativity's restricted domain. | M |
| XIX. Gravitational Field | 74 | Common free-fall acceleration and the inertial/gravitational-mass ratio. Physical common acceleration is input; algebra is checked. | L/A |
| XX. Equality of Masses and General Relativity | 78 | Accelerated-chest argument. The text expressly denies that every gravitational field can be transformed away globally. | D/A |
| XXI. Unsatisfactory Foundations | 84 | Privileged frames and Mach's critique; motivation, not a dynamical theorem. | M |
| XXII. Inferences from General Relativity | 87 | Curved light paths and coordinate-speed limitation; 1.7 arcseconds and later empirical remarks are not derived here. | D/A |
| XXIII. Rotating Disc | 93 | Clock rates inherit XII; circumference/diameter argument is conditional on the transported-rod convention and use of the inertial frame. No Born-rigidity or global rotating-frame construction is supplied. | D/A |
| XXIV. Euclidean and Non-Euclidean Continuum | 98 | Square-lattice and heated-slab operational analogies; Gaussian geometry is motivated. | M |
| XXV. Gaussian Co-ordinates | 103 | Covariant quadratic coefficients with factor 2 off diagonal; Cartesian special case; local-Euclidean applicability condition. | M/L |
| XXVI. Special Space-Time as “Euclidean” | 108 | Real `dx²+dy²+dz²-c²dt²` invariance, then imaginary time makes the sum formally Euclidean. This is not positive-definiteness on real spacetime. | L/M |
| XXVII. General Space-Time is not Euclidean | 111 | Arbitrary Gaussian labels and physical spacetime coincidences; wrong `Section XXI` cross-reference noted below. | M |
| XXVIII. Exact General Principle | 115 | General covariance for arbitrary Gaussian substitutions; “reference-mollusc.” Not the Einstein field equation. | M |
| XXIX. Gravitation | 119 | Transformation philosophy, covariance/energy/momentum desiderata, weak-field Newtonian limit and Mercury result are summarized without tensor calculations. | A |
| XXX. Newtonian Cosmological Difficulties | 125 | Force-line scaling proportional to `rho R` and Seeliger's modification. The infinite-universe potential/boundary-value problem is not made rigorous here. | D/A |
| XXXI. Finite yet Unbounded Universe | 128 | Plane/sphere analogies, spherical and elliptical space; circle-ratio and 3-sphere-volume formulas. Independent derivations appear below. | D/A |
| XXXII. Structure of Space | 135 | Static, approximately uniform matter assumptions and reported radius/density relation; the cosmological calculation is omitted. | A |
| Appendix I. Simple Lorentz Derivation | 139 | Light-cone linear ansatz, origin velocity, reciprocal unit rods, quadratic interval, spatial extension. Checked after repairing electronic transcription defects. | L |
| Appendix II. Minkowski's World | 146 | `x4=ict` and complex four-square identity; Euclidean analogy only. | L |
| Appendix III. Experimental Confirmation | 148 | Perihelion (a, p. 150), light deflection (b, p. 152), redshift (c, p. 155), formulas and observations. Not a derivation from the metric/geodesic/field equations. | A |
| Appendix IV. Structure of Space | **not in 1921 contents** | Static-density assumptions, cosmological term, Friedmann expansion, Hubble redshift-distance report and age difficulty. Later revision material; no FLRW or Einstein-tensor derivation. | A |

No Appendix V body appears in #30155, so there is no row pretending to audit
it. The table inventories the complete body actually present, not every
subsentence across all historical printings.

## 4. Corrections and independent mathematical checks

### 4.1 Electronic equation defects (not Einstein-sign conventions)

1. **#30155 omits `mu` in Appendix I (4).** At `chap34.p12` the electronic
   equation is `(x'+ct')=(x+ct)`, but the next paragraph introduces both
   `lambda` and `mu`. #5001 `display-eqn.a4.svg` and the 1921 facsimile p. 140
   have
   `x'+ct' = mu (x+ct)`.
   This is not merely cosmetic. With `a=(lambda+mu)/2`,
   `b=(lambda-mu)/2`, equations (6) and (7b) imply
   `a²-b² = lambda mu = 1`. If the literal #30155 equation forces `mu=1`, then
   `lambda=1`, hence `a=1`, `b=0`, and (6) gives `v=0`. It cannot yield the
   nonzero boost printed at (8). The Lean proof retains the required general
   coefficient relation.

2. **#5001 duplicates `a` in the second coefficient definition.** Its
   `display-f428.svg` visibly uses MathJax glyph `MJMATHI-61` (`a`) and its
   title reads `a=(lambda-mu)/2`. Equation (5) and the printed derivation
   require **b**. The proof uses `b`, and proves `b=a v/c` from Appendix I (6).
   SVG SHA-256: `7ec641d425262ed6116fada4215d4e68f4e23d799f691e19fc5ca6cf2d098251`.

3. **#5001 has `t'` on the wrong side of the unit-clock relation.** Its
   `display-f137.svg` reads `t'=1/sqrt(1-v²/c²)`. Section XII's setup takes
   `t'=0` and `t'=1` at the origin and asks for `K`-time `t`; the printed p. 44
   and subsequent prose require `t=1/sqrt(1-v²/c²)`. The formally proved
   `coordinate_time_of_proper_time` is `gamma*t'=t`, directly excluding the
   electronic misstatement. SVG SHA-256:
   `612659bf501f22fafac2fee4838a4b75d980cf06880789224f42fc1b2a7db8a3`.

4. **#5001 turns a Gaussian plus into an equals.** Its `display-f315.svg`
   contains an equals glyph between `2g12 du dv` and `g22 dv²`. #30155 and the
   facsimile p. 104 have `+`. The correct normalization, proved by the Lean
   definition, is `g11 du² + 2g12 du dv + g22 dv²`. SVG SHA-256:
   `860ff76daed3206c3261495d39ac14cbcd0fa796d61cedc83ac71c2234d263cb`.

5. **Both electronic texts replace `z` by `x` in Appendix I's closing general
   coordinate lists** (`chap34.p43,p45`; #5001 `inline-f498/f499.svg`). The
   1921 facsimile pp. 144–145 has `x',y',z',t'` and `x,y,z,t`. The real
   interval implemented in Lean retains `z`.

6. **#5001 corrupts the perihelion denominator.** `display-f518.svg` contains
   `24 pi^3 a^2 / [T^2 e^2 (1-e^2)]`: its denominator uses MathJax glyph
   `MJMATHI-65` (`e`), with no `c` glyph. In contrast, #30155 `image051.jpg`
   reads the disputed symbol as `c` under direct image OCR (superscripts are
   less reliable), and the following print sentence explicitly distinguishes
   eccentricity `e` from light speed `c`. The transmitted print formula is
   `24 pi³ a²/[T² c²(1-e²)]`. Dimensionally this is a pure number because
   `a²/T²c²=1`; replacing `c²` by dimensionless `e²` instead leaves dimensions
   of velocity squared. This is a countercheck of transcription, not a proof of
   the GR perihelion result. SVG SHA-256:
   `0f71e166598267651bd55e5dbbda0372bccc11e4515629ebd24c3eb6bf1c9c9c`;
   #30155 image SHA-256:
   `b9d53ae95e92dbbe39a4635fc4ff1d33a9ca0ad9cabf4d7f206461a2986c4464`.

7. **The electronic clock/redshift notation conflates frequency with velocity.**
   The 1921 print distinguishes rates `ν,ν₀` from velocity `v` (the OCR reads
   these different shapes poorly, but reads rate and velocity differently).
   #5001 `display-f546.svg` uses `MJMATHI-76` (`v`) for every rate *and*
   velocity, and no Greek-nu glyph `MJMATHI-3BD`; #30155's inline prose also
   flattens them. Read the rate equation as `ν=ν₀ sqrt(1-v²/c²)`, and the
   final redshift ratio as `(ν₀-ν)/ν₀ = KM/(c²r)`. The #5001 velocity-like
   left side is not a new physical convention. SVG SHA-256:
   `00a64665adcce2d2a0acc15b41d8f3a0ffba2184fd2b99a9de2f109eeb44831f`;
   #30155 rate-image SHA-256:
   `fc9d2d759520509b9c1c7f7b9938707befcb921ab69937c6b1222d81e3ee7c01`.

For #5001 equation (4), SVG SHA-256 is
`42785323fd2aa6d274b63df4af048f6114c26b43498b1b9a876cd69137b9387b`.
These checks also show why the accessible SVG titles, while useful, cannot be
treated as error-free facsimiles.

### 4.2 A real source cross-reference error

Section XXVII (`chap27.p01`, facsimile p. 111) says that the loss of the
unrestricted constancy of light follows “according to Section XXI.” Section XXI
concerns privileged reference systems; the light-speed statement is made in
**Section XXII**, especially `chap22.p07`. The wrong cross-reference is also
present in the 1921 print, so this one is not blamed solely on Gutenberg.

### 4.3 What Appendix I assumes beyond light-cone preservation

The statement “obviously” introducing Appendix I (3) is a linear ansatz, not a
proof that light-cone preservation alone forces that ansatz. The derivation
also needs the standard-configuration origin relation (6), reciprocal unit-rod
comparison (7b), and the positive root for `a`. My formal theorem takes (7b)
as an explicit input rather than disguising it as a consequence of the null
cone.

Similarly, interval or null-cone preservation alone does not select the
standard-configuration equations uniquely:

* For null cones only, `T_lambda(x,y,z,t)=lambda(x,y,z,t)` sends a zero interval
  to zero for any nonzero `lambda`, but for a general event scales the interval
  by `lambda²`; take `lambda=2` for a counterexample to full interval
  preservation/uniqueness.
* Even full interval preservation includes improper transformations such as
  `t'=-t` with spatial coordinates fixed, and spatial reflections/rotations;
  these are not the displayed standard boost (8). Appendix I itself later
  widens “Lorentz transformation” to include spatial transformations.

The valid, machine-checked statement is therefore conditional on the explicit
ansatz/coefficient hypotheses, not a theorem of uniqueness from one light-ray
postulate.

### 4.4 Signature, indices, metric status, and normalization

* Real coordinates are `(x,y,z,t)` with interval
  `x²+y²+z²-c²t²`, signature `(+,+,+,-)`, and
  `gamma=(1-v²/c²)^(-1/2)`, `c>0`, `|v|<c`.
* The origin of `K'` is `x=vt`, so the Lean boost is
  `x'=gamma(x-vt)`, `t'=gamma(t-vx/c²)`, `y'=y`, `z'=z`. Reversing this sign
  changes the intended frame, not merely notation.
* Sections XVII and XXVI and Appendix II use `x4=ict`, **over complex numbers**,
  turning the same interval into `x1²+x2²+x3²+x4²`. This does not define a
  positive-definite real Riemannian metric. The Lean identity is deliberately
  `Complex`-valued.
* In Section XXV `g11,g12,g22,g44` are covariant coefficients of `ds²` (metric),
  not coefficients of an inverse metric. Off-diagonal terms have factor 2.
  The source uses numbered coordinate indices in this popular treatment; the
  `lambda`, `mu`, and `sigma` in Appendix I are scalar coefficients, not tensor
  indices. No Christoffel-symbol normalization, curvature convention, or 1916
  Greek-index convention may be imported into this text without a separate
  source.
* The 2-D Gaussian theorem in Lean is only the Cartesian normalization check,
  explicitly **not** labelled a GR proof. No metric inverse, connection,
  curvature, Bianchi identity, geodesic equation, or field equation is claimed
  formalized here.

### 4.5 Independently retained calculations

**Velocity addition and Fizeau.** From `x'=wt'` and Appendix I (8), write
`W=x/t`. Clearing denominators yields the exact equation
`W(1+vw/c²)=v+w`; with `1+vw/c² != 0`, this is equivalent to equation (B).
The Lean worldline theorem checks that substitution back into the boost gives
`x'=wt'`. It does not suppress the denominator hypothesis.

The first Fizeau truncation is a first-order approximation, not an exact
identity. Its exact discrepancy is checked:
`(v+w)(1-vw/c²) = [w+v(1-w²/c²)] - v²w/c²`.
Then `n=c/w` (with nonzero `c,w`) gives exactly
`w+v(1-w²/c²)=w+v(1-1/n²)`. The experimental one-percent statement remains
source-reported, not verified by algebra.

**Mass ratio in XIX.** If `m_g g=m_i a` in a fixed field, with `m_i,g` nonzero,
then `m_g/m_i=a/g`; common `a/g` across bodies makes the ratio universal, and a
unit choice can set it to 1. This proves only the algebraic step, not the
empirical equality or the later equivalence principle.

**Spherical examples in XXXI.** On a radius-`R` two-sphere, let `r=R theta` be
geodesic radius. The small-circle circumference is `C=2pi R sin(theta)` and its
geodesic diameter is `2r`, hence
`C/(2r)=pi sin(theta)/theta = pi sin(r/R)/(r/R)`.
For the three-sphere, shells have area `4pi R² sin²(theta)`, so
`V = integral_0^pi 4pi R³ sin²(theta) dtheta = 2pi²R³`.
Also `F=4pi R²sin²(theta)<4pi r²` for `0<theta<pi`, using `sin(theta)<theta`.
These independent elementary derivations support the retained formulas; the
later cosmological application remains a separate source-reported physical
argument.

**Newtonian scaling in XXX.** Taking the text's force-line model and a sphere of
radius `R`, mass scales as `rho0 R³` and area as `R²`, so field per unit area
scales as `rho0 R`. This reproduces the scaling assertion only; it does not
resolve the well-defined-potential/boundary-condition issue for an infinite
homogeneous mass distribution.

## 5. Lean artifact and exact proof boundary

Artifact: `lean/Lawson.lean`, namespace `EinsteinSteps.E5Lawson`.
The most important machine-checked declarations are:

| Declaration | What it proves (and deliberately does not prove) |
|---|---|
| `origin_velocity`, `origin_b` | Appendix I's origin step and `b=a v/c`. |
| `appendixI_coefficients` | Given `c>0`, `|v|<c`, `a>0`, (6), and (7b), computes `a=gamma`, `b=gamma v/c`, and `a²-b²=1`; (7b) is not derived from light-cone preservation. |
| `source_quadratic_invariant` | `(ax-bu)²-(au-bx)²=x²-u²` if `a²-b²=1`. |
| `sourceBoost_eq_boost` | Appendix I (5) with evaluated coefficients is the real standard boost (8). |
| `boost_interval` | Full `x²+y²+z²-c²t²` preservation under `c>0`, `|v|<c`; y,z unchanged. |
| `positive_light_ray` | Section XI's direct `x=ct` check. |
| `simultaneity_shift`, `relativity_of_simultaneity` | Exact time-coordinate difference and non-simultaneity for nonzero boost and distinct positions. |
| `moving_rod_rest_length`, `moving_rod_length_contraction` | `Delta x'=gamma L`, hence `Delta x' sqrt(kappa)=L`; simultaneous endpoints in `K`. |
| `proper_time_at_boosted_origin`, `coordinate_time_of_proper_time` | `t'=sqrt(kappa)t` at the boosted origin and `gamma t'=t`; no `t/t'` mix-up. |
| `addVelocity_equation`, `addVelocity_unique`, `boost_worldline_velocity_addition` | Equation (B) and its denominator-conditional equivalence/worldline substitution. |
| `fizeau_first_order_remainder`, `fizeau_refractive_index` | Exact truncation error and exact index conversion; no false exact first-order claim. |
| `gravitational_inertial_ratio` | XIX's algebraic ratio under nonzero denominators only. |
| `imaginary_time_identity` | Appendix II's complex Euclidean-sum/Minkowski-sum equality. |
| `gaussian_cartesian` | Only the Section XXV 2-D Cartesian coefficient normalization. |

Final verification actually run in the VM:

```text
Lean (version 4.35.0, x86_64-unknown-linux-gnu,
 commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
/usr/bin/time -f 'ELAPSED=%e MAXRSS=%M' timeout 600s lean -j 1 lean/Lawson.lean
exit status 0
ELAPSED=12.28 MAXRSS=2655048
```

The build log prints the allowed axiom set for the principal theorem and each
subsequent retained group. It also has one linter warning that `hw` is not
explicitly referenced by the simplifier in `fizeau_refractive_index`; that
hypothesis remains intentionally stated. There are no errors or warnings about
missing declarations. Every earlier failed build and timed-out probe was
superseded and none is cited as a successful artifact.

Final file hashes:

* `lean/Lawson.lean`:
  `2b79e91880a3f7fb7818505bfcade36fdfc637cfabdf4ff5223b9b9ebf8d4ea5`.
* `logs/lawson-build.log`:
  `1434552a1602acee524e7d5bd56bcf2403acf59def5de7273af25d4d5a3ec7d0`.

**Exact missing formal statement:** this artifact does not prove that arbitrary
light-cone-preserving coordinate bijections are affine/orthochronous Lorentz
transformations; does not derive the energy/mass or Appendix III formulas from
Maxwell/Einstein field equations; and does not construct a metric inverse,
Christoffel symbols, covariant derivatives, curvature, geodesics, Bianchi
identities, or Einstein's equations. Those require sources and hypotheses
beyond this popular presentation (or substantial new formalization clearly
labelled as a modern strengthening).

## 6. Edition and access holes

1. #30155's catalogue says revised 1924 while its internal metadata mixes 1916,
   1920, and 1924. Appendix IV discusses Friedmann, Hubble, expansion, and an
   expansion-age difficulty, so it cannot be cited unqualified as 1920 content.
   I found no verified facsimile establishing the exact first printing of the
   transmitted Appendix IV. Its print provenance remains an explicit hole.
2. #5001 is editorially modernized (`Times Square`, bracketed insertions,
   correction history), includes Appendix IV, and says it was reviewed against
   1921. It cannot substitute for an untouched 1920 Methuen scan even though
   its catalogue says 1920.
3. The selected IA facsimile is **1921 Henry Holt**, not Methuen 1920, despite
   its IA metadata date and 1920 copyright page. Its contents list Appendices
   I–III only; Appendix IV is absent.
4. The IA item `relativityspecia0000albe_h6c6` (Peter Smith, 1948) is marked
   `access-restricted-item: true`; its text/PDF is private. Only public
   metadata was read. No bypass or external-message/login request was made.
5. Appendix V is listed but not transmitted in #30155 because of the stated
   copyright restriction. No content or formal coverage is claimed for it.
6. No 1924 Methuen print scan with stable pages was obtained in this run;
   printed-page citations in this report are explicitly 1921 Holt pages.
7. No German-original collation, Schilpp/CPAE inventory claim, or independent
   experimental replication is made. Those belong to separate lanes and/or
   further primary-source work.

## 7. Lean strengthening versus prior-art narrowing

**Lean strengthening.** Explicit subluminal and nonzero-denominator hypotheses;
separation of linear ansatz, unit-rod reciprocity, and positive-root choice;
checked signs and denominators; correction of electronic `mu/a/b/t/t'/z/+`
defects; real versus imaginary-time conventions; exact Fizeau remainder.

**Prior-art narrowing.** No novelty or first-proof claim is made. The book
itself names Lorentz, Minkowski, Gauss, Riemann, Helmholtz, Poincare, Friedmann
and others. The source audit narrows which claims this particular popular
exposition actually attempts to derive; it does not decide who first derived
the full results. The retained material is not the 1905 electrodynamics paper,
not the 1916 *Foundation* journal article, and not a full technical GR
derivation.
