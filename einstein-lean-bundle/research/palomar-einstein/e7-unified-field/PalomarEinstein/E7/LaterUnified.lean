import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.SemiringInverse
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Algebraic steps from Einstein's later unified-field papers

Source map (unofficial full translation, checked against its TeX source):
A. Unzicker and T. Case, arXiv:physics/0503046v1 (2005).

* 1925, `Einheitliche Feldtheorie von Gravitation und Elektrizität`,
  §2, equations (11)--(11a): a tensor symmetric in its first two indices
  and antisymmetric in its last two vanishes over the reals.
* 1925, §3, equations (10b), (14): the first-order algebraic solution
  for the all-lower connection coefficients.
* 1928, `Riemann-Geometrie mit Aufrechterhaltung des Begriffes des
  Fernparallelismus`, §§1--2, equations (4)--(6c), (7a):
  frame/dual-frame identities, metric and Weitzenböck-connection
  invariance under a constant orthogonal rotation.
* 1950, `The Bianchi Identities in the Generalized Theory of Gravitation`,
  §2, equations (4), (5), (9): the half-normalized real symmetric and
  antisymmetric parts and their uniqueness.

The explicit-equivalence matrix corollaries use the current Mathlib
stable-finiteness theorem for commutative semirings.  No corresponding
one-sided implication is asserted for genuinely rectangular frames.

The matrix section is exact finite-dimensional real matrix algebra.  `K`
is a matrix of derivatives; no differentiation on a manifold is claimed.
The Greek coordinate indices are rows of matrices.  Latin frame indices
are columns.  The 1928 local sets are Euclidean, not a Lorentz-signature
metric theorem.
-/

namespace PalomarEinstein.E7

open scoped BigOperators

section NilTorsion

variable {ι : Type*}

/-- `SymmFirstTwo D` records `D_{μ,να} = D_{ν,μα}`. -/
def SymmFirstTwo (D : ι → ι → ι → ℝ) : Prop :=
  ∀ μ ν α, D μ ν α = D ν μ α

/-- `SkewLast D` records `D_{μ,να} = -D_{μ,αν}`. -/
def SkewLast (D : ι → ι → ι → ℝ) : Prop :=
  ∀ μ ν α, D μ ν α = -D μ α ν

/-- Einstein's real-valued series of permutations after (11a).
The two symmetry hypotheses are incompatible except at zero. -/
theorem eq_zero_of_symmFirstTwo_skewLast
    (D : ι → ι → ι → ℝ) (hS : SymmFirstTwo D) (hA : SkewLast D)
    (μ ν α : ι) : D μ ν α = 0 := by
  have hchain : D μ ν α = -D μ ν α := by
    calc
      D μ ν α = D ν μ α := hS μ ν α
      _ = -D ν α μ := hA ν μ α
      _ = -D α ν μ := by rw [hS ν α μ]
      _ = -(-D α μ ν) := by rw [hA α ν μ]
      _ = D μ α ν := by rw [hS α μ ν]; ring
      _ = -D μ ν α := hA μ α ν
  linarith

/-- The unnormalised antisymmetric part in the last two indices.
No factor `1/2` is inserted: this is the difference actually needed for
Einstein's conclusion that the connection is symmetric in those indices. -/
def LastSkewPart (Γ : ι → ι → ι → ℝ) : ι → ι → ι → ℝ :=
  fun μ ν α => Γ μ ν α - Γ μ α ν

lemma lastSkewPart_skewLast (Γ : ι → ι → ι → ℝ) :
    SkewLast (LastSkewPart Γ) := by
  intro μ ν α
  simp only [LastSkewPart]
  ring

/-- If Einstein's condition (11a) holds for the antisymmetric part,
the connection itself is symmetric in its last two indices. -/
theorem connection_symm_last_of_nil_torsion
    (Γ : ι → ι → ι → ℝ)
    (hS : SymmFirstTwo (LastSkewPart Γ)) (μ ν α : ι) :
    Γ μ ν α = Γ μ α ν := by
  have hz := eq_zero_of_symmFirstTwo_skewLast
    (LastSkewPart Γ) hS (lastSkewPart_skewLast Γ) μ ν α
  simp only [LastSkewPart] at hz
  linarith

end NilTorsion

section NonsymmetricDecomposition

/-
1950, `The Bianchi Identities in the Generalized Theory of Gravitation`,
Canadian Journal of Mathematics 2, pp. 120--128, §2, equations (4), (5),
and (9).  Einstein's symmetric/antisymmetric and Hermitian/anti-Hermitian
parts all have the same half-normalized real algebra.
-/

variable {ι : Type*}

/-- Matrix transposition in index notation, Einstein's conjugation of the
basic tensor. -/
def conjugate (A : ι → ι → ℝ) : ι → ι → ℝ := fun i k => A k i

def IsSymmetric (A : ι → ι → ℝ) : Prop := ∀ i k, A i k = A k i

def IsAntisymmetric (A : ι → ι → ℝ) : Prop := ∀ i k, A i k = -A k i

/-- Equation (4): the half-normalized symmetric part. -/
noncomputable def symmetricPart (A : ι → ι → ℝ) : ι → ι → ℝ :=
  fun i k => (A i k + A k i) / 2

/-- Equation (5): the half-normalized antisymmetric part. -/
noncomputable def antisymmetricPart (A : ι → ι → ℝ) : ι → ι → ℝ :=
  fun i k => (A i k - A k i) / 2

lemma conjugate_involutive (A : ι → ι → ℝ) :
    conjugate (conjugate A) = A := rfl

lemma symmetricPart_isSymmetric (A : ι → ι → ℝ) :
    IsSymmetric (symmetricPart A) := by
  intro i k
  simp only [symmetricPart]
  ring

lemma antisymmetricPart_isAntisymmetric (A : ι → ι → ℝ) :
    IsAntisymmetric (antisymmetricPart A) := by
  intro i k
  simp only [antisymmetricPart]
  ring

/-- The decomposition actually used by Einstein: every real rank-two
array is the sum of its symmetric and antisymmetric parts. -/
theorem eq_symmetricPart_add_antisymmetricPart (A : ι → ι → ℝ) (i k : ι) :
    A i k = symmetricPart A i k + antisymmetricPart A i k := by
  simp only [symmetricPart, antisymmetricPart]
  ring

/-- Equation (9) in algebraic form: a decomposition into a symmetric and
an antisymmetric summand is unique (the Hermitian/anti-Hermitian wording
is the same calculation, not an additional analytical hypothesis). -/
theorem decomposition_unique
    (A S T : ι → ι → ℝ)
    (hS : IsSymmetric S) (hT : IsAntisymmetric T)
    (hA : ∀ i k, A i k = S i k + T i k) :
    S = symmetricPart A ∧ T = antisymmetricPart A := by
  constructor
  · funext i k
    calc
      S i k = (S i k + T i k + S k i + T k i) / 2 := by
        rw [hS i k, hT i k]
        ring
      _ = (A i k + (S k i + T k i)) / 2 := by rw [← hA i k, add_assoc]
      _ = (A i k + A k i) / 2 := by rw [← hA k i]
      _ = symmetricPart A i k := rfl
  · funext i k
    calc
      T i k = (S i k + T i k - (S k i + T k i)) / 2 := by
        rw [hS i k, hT i k]
        ring
      _ = (A i k - A k i) / 2 := by rw [← hA i k, ← hA k i]
      _ = antisymmetricPart A i k := rfl

end NonsymmetricDecomposition

section LinearizedConnection

variable {ι : Type*}

/-
`G α μ ν` is the all-lower representative of `Γ^α_{μν}`.
`dg μ ν α` is `∂g_{μν}/∂x^α` at first order.  Raising/lowering by the
constant flat background and discarding quadratic connection terms is
already built into Einstein's (10b), so these are the correct inputs for
the algebraic step (14), not concealed extra assumptions.
-/

/-- The three cyclic instances of (10b) imply (14), with the sign and
factor `1/2` displayed.  No symmetry of `g` or invertibility is needed
for this algebraic implication. -/
theorem connection_of_linearized_metric_compatibility
    (G dg : ι → ι → ι → ℝ)
    (hE : ∀ μ ν α, dg μ ν α + G ν μ α + G μ α ν = 0)
    (α μ ν : ι) :
    G α μ ν = -(dg α ν μ + dg μ α ν - dg ν μ α) / 2 := by
  have h₁ := hE α ν μ
  have h₂ := hE μ α ν
  have h₃ := hE ν μ α
  linear_combination (1 / 2 : ℝ) * h₁ + (1 / 2 : ℝ) * h₂ - (1 / 2 : ℝ) * h₃

end LinearizedConnection

section FrameRotation

variable {μ a : Type*} [Fintype μ] [Fintype a]
variable [DecidableEq μ] [DecidableEq a]

/-- Rotate both frame arrays by the constant frame-space rotation `D`.
For `H_{μa}`, this is `H'_{μa} = ∑_m H_{μm} D_{am}`, i.e. `H' = H Dᵀ`. -/
def rotateFrame (D : Matrix a a ℝ) (H : Matrix μ a ℝ) : Matrix μ a ℝ :=
  H * D.transpose

/-- The covariant metric from dual-frame coefficients `J_{μa}` is
`g_{μν} = ∑_a J_{μa}J_{νa}`.  The same formula with `H` gives `g^{μν}`. -/
def frameMetric (J : Matrix μ a ℝ) : Matrix μ μ ℝ :=
  J * J.transpose

omit [Fintype μ] [DecidableEq μ] in
/-- Einstein's rotation invariance of both covariant and contravariant
frame metrics.  This uses `DᵀD = I`, one half of (6b). -/
theorem frameMetric_rotateFrame (D : Matrix a a ℝ) (J : Matrix μ a ℝ)
    (hD : D.transpose * D = 1) :
    frameMetric (rotateFrame D J) = frameMetric J := by
  simp only [frameMetric, rotateFrame, Matrix.transpose_mul,
    Matrix.transpose_transpose]
  calc
    J * D.transpose * (D * J.transpose) =
        J * (D.transpose * D) * J.transpose := by simp only [Matrix.mul_assoc]
    _ = J * J.transpose := by simp only [hD, Matrix.mul_one]

omit [Fintype μ] in
/-- The first frame identity (4) is preserved by rotation. -/
theorem dual_identity_left_rotateFrame
    (D : Matrix a a ℝ) (J H : Matrix μ a ℝ)
    (hD : D.transpose * D = 1)
    (hJH : J * H.transpose = 1) :
    rotateFrame D J * (rotateFrame D H).transpose = 1 := by
  simp only [rotateFrame, Matrix.transpose_mul, Matrix.transpose_transpose]
  calc
    J * D.transpose * (D * H.transpose) =
        J * (D.transpose * D) * H.transpose := by simp only [Matrix.mul_assoc]
    _ = 1 := by simp only [hD, Matrix.mul_one, hJH]

omit [DecidableEq μ] in
/-- The second frame identity (5) is preserved by rotation. -/
theorem dual_identity_right_rotateFrame
    (D : Matrix a a ℝ) (J H : Matrix μ a ℝ)
    (hD : D * D.transpose = 1)
    (hJH : J.transpose * H = 1) :
    (rotateFrame D J).transpose * rotateFrame D H = 1 := by
  simp only [rotateFrame, Matrix.transpose_mul, Matrix.transpose_transpose]
  calc
    D * J.transpose * (H * D.transpose) =
        D * (J.transpose * H) * D.transpose := by simp only [Matrix.mul_assoc]
    _ = 1 := by simp only [hJH, Matrix.mul_one, hD]

/-- The frame-derived inverse-metric identity: if `J` and `H` satisfy
both of Einstein's identities (4) and (5), then `(HHᵀ)(JJᵀ) = I`.
Both hypotheses are necessary in the rectangular formulation. -/
theorem frameMetric_mul_dualMetric
    (J H : Matrix μ a ℝ)
    (hLeft : J * H.transpose = 1) (hRight : J.transpose * H = 1) :
    frameMetric H * frameMetric J = 1 := by
  have hHTJ : H.transpose * J = 1 := by
    have h := congrArg Matrix.transpose hRight
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose,
      Matrix.transpose_one] using h
  have hHJt : H * J.transpose = 1 := by
    have h := congrArg Matrix.transpose hLeft
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose,
      Matrix.transpose_one] using h
  simp only [frameMetric]
  calc
    H * H.transpose * (J * J.transpose) =
        H * (H.transpose * J) * J.transpose := by simp only [Matrix.mul_assoc]
    _ = 1 := by simp only [hHTJ, Matrix.mul_one, hHJt]

/-- The same two identities give the covariant-before-contravariant
product directly.  This is a separate index-order regression, not a new
physical assumption. -/
theorem frameMetric_mul_dualMetric_swap
    (J H : Matrix μ a ℝ)
    (hLeft : J * H.transpose = 1) (hRight : J.transpose * H = 1) :
    frameMetric J * frameMetric H = 1 := by
  simp only [frameMetric]
  calc
    J * J.transpose * (H * H.transpose) =
        J * (J.transpose * H) * H.transpose := by simp only [Matrix.mul_assoc]
    _ = 1 := by simp only [hRight, Matrix.mul_one, hLeft]

/-- When coordinate and frame index types are explicitly equivalent, the
left dual identity already implies the right one.  This uses finite
Dedekind-finiteness of real matrices; no such implication is asserted for
general rectangular index types. -/
theorem dual_identity_right_of_left_of_equiv
    (J H : Matrix μ a ℝ) (e : μ ≃ a)
    (hLeft : J * H.transpose = 1) :
    J.transpose * H = 1 := by
  have hHJ : H.transpose * J = 1 :=
    (Matrix.mul_eq_one_comm_of_equiv (R := ℝ) e).mp hLeft
  have h := congrArg Matrix.transpose hHJ
  simpa only [Matrix.transpose_mul, Matrix.transpose_transpose,
    Matrix.transpose_one] using h

/-- Under the same explicit dimension equivalence, the right dual identity
implies the left one. -/
theorem dual_identity_left_of_right_of_equiv
    (J H : Matrix μ a ℝ) (e : μ ≃ a)
    (hRight : J.transpose * H = 1) :
    J * H.transpose = 1 := by
  have hHJt : H * J.transpose = 1 :=
    (Matrix.mul_eq_one_comm_of_equiv (R := ℝ) e.symm).mp hRight
  have h := congrArg Matrix.transpose hHJt
  simpa only [Matrix.transpose_mul, Matrix.transpose_transpose,
    Matrix.transpose_one] using h

/-- One-sided inverse-metric wrapper valid only with an explicit
coordinate/frame equivalence. -/
theorem frameMetric_mul_dualMetric_of_left_of_equiv
    (J H : Matrix μ a ℝ) (e : μ ≃ a)
    (hLeft : J * H.transpose = 1) :
    frameMetric H * frameMetric J = 1 :=
  frameMetric_mul_dualMetric J H hLeft
    (dual_identity_right_of_left_of_equiv J H e hLeft)

/-- Right-sided counterpart of `frameMetric_mul_dualMetric_of_left_of_equiv`. -/
theorem frameMetric_mul_dualMetric_of_right_of_equiv
    (J H : Matrix μ a ℝ) (e : μ ≃ a)
    (hRight : J.transpose * H = 1) :
    frameMetric H * frameMetric J = 1 :=
  frameMetric_mul_dualMetric J H
    (dual_identity_left_of_right_of_equiv J H e hRight) hRight

/-- Weitzenböck's connection in matrix form.  If `Kσ` is the matrix of
frame derivatives `∂J_{μa}/∂x^σ`, then
`Δ^ν_{μσ} = ∑_a H_{νa} Kσ_{μa}`. -/
def weitzenboeck (H K : Matrix μ a ℝ) : Matrix μ μ ℝ :=
  H * K.transpose

omit [Fintype μ] [DecidableEq μ] in
/-- Rotation invariance of (7a)'s connection.  The hypothesis on `K`
encodes (6c), constancy of the rotation, after differentiation. -/
theorem weitzenboeck_rotateFrame
    (D : Matrix a a ℝ) (H K : Matrix μ a ℝ)
    (hD : D.transpose * D = 1) :
    weitzenboeck (rotateFrame D H) (rotateFrame D K) =
      weitzenboeck H K := by
  simp only [weitzenboeck, rotateFrame, Matrix.transpose_mul,
    Matrix.transpose_transpose]
  calc
    H * D.transpose * (D * K.transpose) =
        H * (D.transpose * D) * K.transpose := by simp only [Matrix.mul_assoc]
    _ = H * K.transpose := by simp only [hD, Matrix.mul_one]

end FrameRotation

#print axioms eq_zero_of_symmFirstTwo_skewLast
#print axioms lastSkewPart_skewLast
#print axioms connection_symm_last_of_nil_torsion
#print axioms conjugate_involutive
#print axioms symmetricPart_isSymmetric
#print axioms antisymmetricPart_isAntisymmetric
#print axioms eq_symmetricPart_add_antisymmetricPart
#print axioms decomposition_unique
#print axioms connection_of_linearized_metric_compatibility
#print axioms frameMetric_rotateFrame
#print axioms dual_identity_left_rotateFrame
#print axioms dual_identity_right_rotateFrame
#print axioms frameMetric_mul_dualMetric
#print axioms frameMetric_mul_dualMetric_swap
#print axioms dual_identity_right_of_left_of_equiv
#print axioms dual_identity_left_of_right_of_equiv
#print axioms frameMetric_mul_dualMetric_of_left_of_equiv
#print axioms frameMetric_mul_dualMetric_of_right_of_equiv
#print axioms weitzenboeck_rotateFrame

end PalomarEinstein.E7
