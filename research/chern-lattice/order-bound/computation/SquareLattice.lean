import OrderGuards

/-! # Exact square-lattice rotation checks

For the literal periods `1` and `I`, multiplication by `I` is a lattice
automorphism.  Reindexing the actual defining series gives
`℘(I z) = -℘(z)`.  These are special-lattice exact checks, not a proof for an
arbitrary `PeriodPair` and not a global valency theorem.
-/

namespace ChernLattice.OrderBound.Computation

open Filter Function Set
open scoped PeriodPair Topology

noncomputable section

private theorem square_I_mul_mem {z : ℂ} (hz : z ∈ squarePeriodPair.lattice) :
    Complex.I * z ∈ squarePeriodPair.lattice := by
  obtain ⟨m, n, rfl⟩ := PeriodPair.mem_lattice.mp hz
  apply PeriodPair.mem_lattice.mpr
  refine ⟨-n, m, ?_⟩
  simp only [squarePeriodPair]
  push_cast
  rw [show Complex.I * ((m : ℂ) * 1 + (n : ℂ) * Complex.I) =
    (m : ℂ) * Complex.I + (n : ℂ) * (Complex.I * Complex.I) by ring,
    Complex.I_mul_I]
  ring

private theorem square_neg_I_mul_mem {z : ℂ} (hz : z ∈ squarePeriodPair.lattice) :
    -Complex.I * z ∈ squarePeriodPair.lattice := by
  obtain ⟨m, n, rfl⟩ := PeriodPair.mem_lattice.mp hz
  apply PeriodPair.mem_lattice.mpr
  refine ⟨n, -m, ?_⟩
  simp only [squarePeriodPair]
  push_cast
  rw [show -Complex.I * ((m : ℂ) * 1 + (n : ℂ) * Complex.I) =
    -(m : ℂ) * Complex.I - (n : ℂ) * (Complex.I * Complex.I) by ring,
    Complex.I_mul_I]
  ring

/-- Rotation by `I` as an automorphism of the literal square lattice subtype. -/
private def squareLatticeRotate : squarePeriodPair.lattice ≃ squarePeriodPair.lattice where
  toFun z := ⟨Complex.I * z.1, square_I_mul_mem z.2⟩
  invFun z := ⟨-Complex.I * z.1, square_neg_I_mul_mem z.2⟩
  left_inv z := by
    apply Subtype.ext
    change -Complex.I * (Complex.I * z.1) = z.1
    rw [← mul_assoc, neg_mul, Complex.I_mul_I]
    simp
  right_inv z := by
    apply Subtype.ext
    change Complex.I * (-Complex.I * z.1) = z.1
    rw [← mul_assoc, mul_neg, Complex.I_mul_I]
    simp

/-- Reindexing the genuine regularized Weierstrass sum under square-lattice
rotation.  The formula also holds at the scalar pole junk value. -/
theorem square_weierstrassP_mul_I (z : ℂ) :
    squarePeriodPair.weierstrassP (Complex.I * z) =
      -squarePeriodPair.weierstrassP z := by
  unfold PeriodPair.weierstrassP
  rw [← tsum_neg, ← squareLatticeRotate.tsum_eq]
  congr with l
  change 1 / (Complex.I * z - Complex.I * (l : ℂ)) ^ 2 -
      1 / (Complex.I * (l : ℂ)) ^ 2 =
    -(1 / (z - (l : ℂ)) ^ 2 - 1 / (l : ℂ) ^ 2)
  rw [show Complex.I * z - Complex.I * (l : ℂ) =
    Complex.I * (z - (l : ℂ)) by ring]
  simp only [one_div, mul_pow, Complex.I_sq, neg_mul, one_mul, inv_neg]
  ring

/-- The two axial finite half-period values are opposite on the square
lattice. -/
theorem square_weierstrassP_I_half :
    squarePeriodPair.weierstrassP (Complex.I / 2) =
      -squarePeriodPair.weierstrassP (1 / 2) := by
  have hcoord : Complex.I * (1 / 2) = Complex.I / 2 := by ring
  rw [← hcoord]
  exact square_weierstrassP_mul_I (1 / 2)

/-- The diagonal finite half-period has value zero on the square lattice.
The proof uses only rotation and period translation by `1`. -/
theorem square_weierstrassP_diagonal_half :
    squarePeriodPair.weierstrassP ((1 + Complex.I) / 2) = 0 := by
  have hrot := square_weierstrassP_mul_I ((1 + Complex.I) / 2)
  have hper := squarePeriodPair.weierstrassP_sub_coe ((1 + Complex.I) / 2)
    ⟨1, by simpa [squarePeriodPair] using squarePeriodPair.ω₁_mem_lattice⟩
  have hcoord : Complex.I * ((1 + Complex.I) / 2) =
      (1 + Complex.I) / 2 - 1 := by
    calc
      Complex.I * ((1 + Complex.I) / 2) =
          (Complex.I + Complex.I * Complex.I) / 2 := by ring
      _ = (1 + Complex.I) / 2 - 1 := by rw [Complex.I_mul_I]; ring
  rw [hcoord, hper] at hrot
  exact CharZero.eq_neg_self_iff.mp hrot

/-- The actual `g₃ = 140 G₆` invariant of the literal square period pair is
zero, obtained from the diagonal half-period root and the value zero above. -/
theorem square_g₃ : squarePeriodPair.g₃ = 0 := by
  have hz : (1 + Complex.I) / 2 ∉ squarePeriodPair.lattice := by
    intro hdiag
    have h := (squarePeriodPair.mul_ω₁_add_mul_ω₂_mem_lattice
      (α := 1 / 2) (β := 1 / 2)).not.mpr (by norm_num)
    apply h
    have heq : (1 / 2 : ℚ) * squarePeriodPair.ω₁ +
        (1 / 2 : ℚ) * squarePeriodPair.ω₂ = (1 + Complex.I) / 2 := by
      norm_num [squarePeriodPair]
      ring
    rw [heq]
    exact hdiag
  have h2z : 2 * ((1 + Complex.I) / 2) ∈ squarePeriodPair.lattice := by
    have hcoord : 2 * ((1 + Complex.I) / 2) =
        squarePeriodPair.ω₁ + squarePeriodPair.ω₂ := by
      simp only [squarePeriodPair]
      ring
    rw [hcoord]
    exact add_mem squarePeriodPair.ω₁_mem_lattice squarePeriodPair.ω₂_mem_lattice
  have hroot := halfPeriod_value_isCubicRoot squarePeriodPair hz h2z
  rw [square_weierstrassP_diagonal_half] at hroot
  simpa using hroot

#print axioms square_weierstrassP_mul_I
#print axioms square_weierstrassP_I_half
#print axioms square_weierstrassP_diagonal_half
#print axioms square_g₃

end
end ChernLattice.OrderBound.Computation
