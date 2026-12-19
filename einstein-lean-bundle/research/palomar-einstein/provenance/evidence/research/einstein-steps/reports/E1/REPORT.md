# E1 report — 1905 special relativity

## Outcome

Completed the lane's normalized Lean core and the primary-text audit for the
introduction and Kinematical Part §§1–5 (original pp. 891–907) of Einstein's
1905 *Zur Elektrodynamik bewegter Körper*. The result is not a full-paper or
full-corpus claim.

Two substantive error localizations were established:

1. The initial seed snapshot's `gamma_sq_mul_sub` is false. Its left side is
   identically 1 in the admissible regime, not `1-v²`; `v=1/2` gives `1=3/4`.
   The replacement uses `γ²(1-v²)=1` and formally refutes the old identity.
2. A **Wikisource transcription defect**, not an Einstein publication error,
   was isolated on p. 906. The original facsimile (PDF p. 16, printed p. 906)
   has `cos α` in the outer denominator and correctly gives `√7 V/4` at
   `v=w=V/2`, `α=π/2`. The quality-4 Wikisource transcription and raw page
   source instead have `sin α`; that transcription alone gives `√7 V/5`.
   The neutrally named `transcription_p906_counterexample` proves the
   corresponding normalized squared values `7/16` and `7/25` and makes no
   published-formula error claim.

The §3 equations `φ(v)φ(-v)=1` and `φ(v)=φ(-v)` determine only `φ=±1`.
Einstein's selection of `+1` needs his implicit positive-length/orientation
convention (or continuity and `φ(0)=1`). This is recorded as a hypothesis,
not misreported as a purely algebraic inference.

## Lean artifact and verification

Main artifact: `E1.lean`, namespace `EinsteinSteps.E1` (281 lines).
A byte-identical mirror is placed at
`research/einstein-steps/Lean/e1-m1/E1.lean`; the report mirror is
`research/einstein-steps/reports/E1/REPORT.md`.
Final successful run, actually executed in Lean **4.35.0**:

```
lean E1.lean > logs/E1-build-final.log 2>&1
# plus Lean version and /usr/bin/time in the recorded wrapper
```

Result: **exit 0**, no warnings, elapsed 5.49 seconds. The log's `#print
axioms` outputs for all principal results contain only
`propext`, `Classical.choice`, and `Quot.sound`. A source scan found no
`sorry`, `native_decide`, or custom `axiom` declaration.

- `E1.lean` SHA-256:
  `13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3`
- `logs/E1-build-final.log` SHA-256:
  `463c6bd3d78e2ab3b0378c09a7e82509410379eb51d1d10570522e4ecb8a60a5`

The shared mirror was independently compiled at its project-root path:
`lean research/einstein-steps/Lean/e1-m1/E1.lean`, exit 0 in 8.51 seconds,
with the same permitted axiom outputs and source SHA-256. Its log is
`logs/E1-root-mirror-verify.log`, SHA-256
`41827f5454f0138c5bfe9739280a1988eedabf43a5b8da60c062da513bb7e3d7`.

Proved normalized statements (`V=1`, time coordinate `V*t`, signature
`(+---)`, `Admissible v := |v|<1`):

- `gamma_sq_mul`: `γ(v)^2*(1-v^2)=1`;
- `seed_gamma_identity_refuted`: no nonzero admissible velocity satisfies the
  initial seed identity;
- `boostWith_minkowski` and `boostX_minkowski`: complete bilinear
  `(+---)` invariance, hence interval invariance;
- `boostX_lightCone_iff`: Einstein's p. 901 null/spherical-wave statement;
- `boost_time_difference` and `boost_changes_simultaneity`: spatially
  separated events simultaneous in one frame are not simultaneous under a
  nonzero boost;
- `boostX_inverse`: `boostX (-v) (boostX v a)=a`;
- `boost_moving_clock_time`: `τ=t*sqrt(1-v²)` at `x=vt`;
- `addVelocity_admissible`: `|v|,|w|<1` implies
  `|(v+w)/(1+v*w)|<1`; `addVelocity_light_left` fixes speed 1;
- `transformedVx_collinear` and `transformedVy_collinear`: direct p. 905/906
  collinear specialization;
- `transformed_speed_sq`: the facsimile-correct general two-dimensional
  squared-speed identity;
- `transcriptionGeneralSpeedSq` and `transcription_p906_counterexample`:
  exact counterexample to the defective Wikisource transcription only.

Full bilinear Minkowski invariance is explicitly marked **modern proof
strengthening**. Einstein's 1905 text here derives light-sphere invariance; it
does not use the later Minkowski geometric formulation. No priority/novelty
claim is made.

## Independent checks and seed baseline

`python3 verify_algebra.py` was run; exit 0. It independently expands the
scaled boost invariant, checks the gamma and clock identities, proves the
velocity-square identity, verifies the facsimile-correct value `sqrt(7)/4`,
evaluates the transcription-only counterexample `sqrt(7)/5`, and checks the
velocity-closure factors. See `logs/algebra-check.log`.

- `verify_algebra.py` SHA-256:
  `ce9146d6b03a9b3675489a84de13189a52ca7467adbb54200af080322d33901b`
- `logs/algebra-check.log` SHA-256:
  `a965f51b5ed2717daf4bfb89cfd571cb3f6920bfd2994943be885a66490841dd`

The initial seed snapshot was separately recompiled, not merely inspected:
SHA-256 `d2ca918fb05782ddfada9d63616e93cb02de0aee23289d3dd3c5fe0ba6248a8b`,
exit 1, with errors including the false gamma step and `sorryAx` in the
resulting failed-theorem diagnostics. Evidence:
`logs/seed-initial-snapshot-recompile.log`.

The shared root seed changed independently during the run; this lane did not
edit it. Its final checked revision,
SHA-256 `f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946`,
has the corrected identity and recompiled with exit 0 in 53.47 seconds using
only permitted axioms. Evidence: `logs/seed-original-recompile.log` (log
SHA-256 `93f4d783edd82cb7a78106c8b526d9b4b3d366f450ffda2f3e6774ef9744940d`).
The two seed revisions are not conflated.

## Primary evidence and derivations

Read `PRIMARY-AUDIT.md` for exact pages, sections, unnumbered-display anchors,
postulates, implicit hypotheses, step-by-step derivations, and corrections.
Read `sources/SOURCES.txt` for URLs and integrity metadata; `ARTIFACTS.sha256`
for all final local hashes.

Evidence includes the original article facsimile (whole-series volume 322(10),
pp. 891–921; series-4 volume 17), the complete quality-4 German proofread text,
its 31-page DjVu source, and the explicitly distinct corrected Perrett–Jeffery
1923/Walker 1999 English comparison. PDF/DjVu hashes were checked against
Zenodo MD5 and Commons SHA-1 respectively. The original PDF's p. 16 was
rendered to `sources/facsimile-p906.png` (SHA-256
`880f766d23ae239dbb85d5cc8472631bd055759b50c83d92e9fdd0aef71f6ea8`);
independent facsimile examination confirms its outer denominator is
`1+v*w*cos α/V^2`, while `sources/wikisource-p906.wiki` has the transcription
`sine` variant. See `logs/facsimile-p906-render.log`. Wiley returned a Cloudflare human
check and the old Princeton URL exposed only a database landing page; these
holes are recorded and were not bypassed.

## Coverage limits and exact remaining goals

Covered: primary-text §§1–5 and normalized formal kinematics through velocity
addition. Not covered: electrodynamical §§6–10, other 1905 papers, or any GR
claim. The compiled two-dimensional result is squared speed; the remaining
square-root statement is `0<D → 0≤N → sqrt(U_x²+U_y²)=sqrt(N)/D`. General-`V`
Lean wrappers, the clock's `O((v/V)^4)` approximation, a geometric rod-length
theorem, and the full boost-group composition law are not claimed.
