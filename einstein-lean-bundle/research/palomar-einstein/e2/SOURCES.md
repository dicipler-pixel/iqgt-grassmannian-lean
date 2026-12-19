# E2 source and cross-reference record

This lane is the provisional local integration of three 1905 papers, not an externally
certified Palomar artifact and not a whole-corpus claim. The prior accepted report was
used as evidence and independently re-read at the controlling equations; it was not
used as permission to rename mathematical statements without checking them.

## Actual input versions

- Prior `research/einstein-steps/Lean/e2-m2/Algebra.lean`:
  `874266691eb64147fd23ec73008f4b144c0a9809bc141c816f9f4128c5865533`.
- Prior `research/einstein-steps/Lean/e2-m2/Brownian.lean`:
  `e6a211485766300b5687e7786d2555da9c25ae3676481e97fc78bf052c469338`.
- Prior `research/einstein-steps/reports/E2/REPORT.md`:
  `e48ae53b404fbe3bb3e2d19ba422af0c3b8f1028efb4bcb683d2884087b165b4`.
- Corrected E1 cross-check `research/einstein-steps/Lean/e1-m1/E1.lean`:
  `13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3`.
  Its `EinsteinSteps.E1.lorentzGamma` has the same formula
  `1 / sqrt (1 - v^2)` as E2's separately scoped scalar `lorentzFactor`; E2 does
  not import or identify the E1 vec4/boost types. E1 uses signature `(+---)`; E2
  introduces no metric or signature convention.

Active Lean is 4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), with active
Mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`.
`Mathlib.Probability.BrownianMotion.Basic` supplies the actual
`IsPreBrownianReal`; `Real.inst...` and Gaussian/variance modules supply the rest.
No stochastic or Lorentz abstraction was invented for an existing API.

## Contemporary witnesses retained by the prior E2 lane

Paths below are relative to `.ultramath/smxs5s3ep/m2/sources/`.

| Source ID | Paper and facsimile SHA-256 | Page-marked German text SHA-256 |
|---|---|---|
| LQ1905 | Light quanta, *Annalen der Physik* (4) 17, 132–148, DOI 10.1002/andp.19053220607; `1905_17_132-148.pdf`, `821713e37cf853772c2119267bf3ea763742abd24f88c7f597ebc9f852c78c9d` | `light-quanta-german.txt`, `3306aff975b29316791df01d0d9fddbe1a1427d896a15cea7dd280941ce98e67` |
| BM1905 | Brownian motion, same volume, 549–560, DOI 10.1002/andp.19053220806; `1905_17_549-560.pdf`, `d16864c312d1e40974de766b05dac15f08b2a5e3bcf27febedaf86406d679f02` | `brownian-motion-german.txt`, `0a81159060e56ec45a1bc691d5754e6b26aaebe976c948a241c693e183d0429b` |
| ME1905 | Mass and energy, (4) 18, 639–641, DOI 10.1002/andp.19053231314; `1905_18_639-641.pdf`, `f89d9e95ceda0f2e574f631a176336abf54b426cd6e3a4910eab5e9637bba143` | `mass-energy-german.txt`, `2374b844cacdcb81418c6413ac70dc0794913ab8a6d657477f27398327adf2b5` |

The text files are reading aids. Their controlling displays were checked against the
retained report and scans' source receipts; this lane did not perform a new independent
32-page human facsimile reading. No transcription error is silently installed as a
mathematical premise.

## Statement-by-statement source checks

- **Light §7, p. 144:** German line 963 has
  `(R/N) β ν₂ ≤ (R/N) β ν₁`; `stokes_frequency_le` assumes a *positive* common
  scale and returns the frequency order. The zero-scale case is separately refuted.
- **Light §8, p. 146:** lines 1076 and 1088 respectively have
  `Πε = (R/N)βν - P` and `ΠE = Rβν - P'`. The two definitions preserve this
  distinction. `P` has the work role here, while `Pᵣ` in Brownian is radius.
  Line 1128 retains the printed `Π·10^7 = 4,3`; the numeric scripts demonstrate
  the inconsistency and compute the internally consistent `Π·10^-8` value. The
  scanned source is not emended on disk.
- **Brownian §3:** line 480 is the osmotic/fixed-force balance, line 558 is
  `νK/(6πkP) - Dν_x = 0`, and line 577 is `D=(RT/N)(1/(6πkP))`.
  The Lean elimination does not assume Einstein's physical prose supplies nonzero
  gradient: it adds `νx ≠ 0`, and proves arbitrary `D` is otherwise unconstrained.
- **Brownian §§4–5:** lines 857 and 905 identify the *one-coordinate*
  `λ_x = sqrt(2Dt)`; line 875 has `λ_x sqrt(3)` for 3-D RMS distance under the
  source's coordinate argument; line 914 has the final factored one-coordinate
  formula. The new `meanSquare_radius3` proves the modern second-moment sum
  `6Dt`; it does not claim a joint-law independence theorem. The source's jump
  kernel/PDE approximation remains outside the proof.
- **Mass–energy:** German line 97 imports the light-pulse transformation; lines
  167/172 are the two energy accounts; line 182 is the exact subtraction; lines
  263–264 explicitly neglect fourth-and-higher orders. The Lean residual is
  therefore not labelled exact kinetic energy, and the new positivity theorem
  prevents identifying the truncated expression with the exact expression away
  from zero speed. Einstein's subsequent generalization is not turned into
  unrestricted rest energy.

Corrections outside this lane (E1 p.906 cosine denominator, Schilpp 112/119, Lawson
editions, and GR metric conventions) are left to their owners and have not been
rewritten here. No IQGT/QGT or historical-priority claim is made.
