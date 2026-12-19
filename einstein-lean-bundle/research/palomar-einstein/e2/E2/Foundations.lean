import Mathlib.Analysis.Real.Sqrt

/-!
# Shared scalar normalizations for E2

These definitions are deliberately finite scalar coefficient data. They do not
encode a metric, a stochastic process, or the electrodynamic transformation law.
The specialized historical modules below this one supply those separate inputs.
-/

namespace PalomarEinstein.E2

/-- Energy of one quantum with coefficient `h` at frequency `ν`. -/
def quantumEnergy (h ν : ℝ) : ℝ := h * ν

/-- Ideal stopping energy in the one-quantum, one-electron, no-internal-loss model. -/
def stoppingEnergy (h work ν : ℝ) : ℝ := quantumEnergy h ν - work

/-- Dimensionless Lorentz factor. Physical sublight admissibility `|β| < 1` is
kept as a hypothesis of results that need a positive square-root denominator. -/
noncomputable def lorentzFactor (β : ℝ) : ℝ := 1 / Real.sqrt (1 - β ^ 2)

end PalomarEinstein.E2
