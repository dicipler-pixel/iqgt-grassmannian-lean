import Historical.Seed.Electrodynamics

/-!
# Byte-preserved historical seed, explicitly wrapped

The imported source is the retained repaired seed, SHA-256
`f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946`.
These wrappers do not identify its `EinsteinSteps.Vec4` with any other lane's event
type. They cover finite real `(+---)` bilinear boost invariance for `|v| < 1`, not
manifold geometry, electrodynamics, or the whole 1905 paper.
-/

namespace PalomarEinstein.HistoricalSeed

/-- The finite real event type of the retained seed, not a universal event type. -/
abbrev Event := EinsteinSteps.Vec4

/-- The seed's normalized Lorentz factor. -/
noncomputable abbrev gamma : ℝ → ℝ := EinsteinSteps.lorentzGamma

/-- Exact hypothesis-preserving wrapper of the seed's gamma normalization. -/
theorem gamma_normalization (v : ℝ) (hv : |v| < 1) :
    (gamma v) ^ 2 * (1 - v ^ 2) = 1 :=
  EinsteinSteps.gamma_sq_mul_sub v hv

/-- Finite `(+---)` bilinear boost invariance, with signed sublight hypothesis. -/
theorem boost_bilinear_invariant (v : ℝ) (hv : |v| < 1) (a b : Event) :
    EinsteinSteps.minkowski (EinsteinSteps.boostX v a) (EinsteinSteps.boostX v b) =
      EinsteinSteps.minkowski a b :=
  EinsteinSteps.boostX_minkowski v hv a b

#print axioms gamma_normalization
#print axioms boost_bilinear_invariant

end PalomarEinstein.HistoricalSeed
