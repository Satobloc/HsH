import Mathlib

/-!
# Triangular vortex lattice: density length versus nearest-neighbor spacing

Source comparator: Peretti et al., “Direct visualization of the quantum vortex
lattice structure, oscillations, and destabilization in rotating 4He,”
Science Advances 9 (2023), eadh2899, DOI 10.1126/sciadv.adh2899.

The paper defines the density length δ = 1 / sqrt(n*) with n* = 2 Ω / κ,
while describing a hexagonal (triangular) lattice and discussing projected
line spacings. For an ideal triangular Bravais lattice with nearest-neighbor
spacing a, the primitive-cell area is (sqrt 3 / 2) a^2. This module proves
the conditional conversion between a and the density length ell = n^(-1/2),
assuming n times the primitive-cell area is one.

These are mathematical identities under explicit geometric assumptions.
They do not assert that the experimental array is an ideal triangular lattice,
that the camera's finite-depth-of-field line spacing equals a or the row pitch,
or that the paper's projection calculation is wrong. The supplementary
Table S1 and image geometry must be checked before any empirical comparison.
No physical constants, measured values, H(s)H identities, or predictions are
encoded here.
-/

namespace HsHVerification.TriangularVortexLatticeGeometry

noncomputable section

/-- Primitive-cell area of a triangular Bravais lattice with nearest-neighbor spacing a. -/
def triangularCellArea (a : ℝ) : ℝ := (Real.sqrt 3 / 2) * a ^ 2

/-- Density length associated with areal density n: ell = n^(-1/2). -/
def densityLength (n : ℝ) : ℝ := 1 / Real.sqrt n

/-- Separation between adjacent parallel rows in the ideal triangular lattice. -/
def triangularRowPitch (a : ℝ) : ℝ := (Real.sqrt 3 / 2) * a

lemma density_cell_relation (a n : ℝ)
    (hcell : n * triangularCellArea a = 1) :
    n * Real.sqrt 3 * a ^ 2 = 2 := by
  dsimp [triangularCellArea] at hcell
  nlinarith [hcell]

theorem densityLength_pos (n : ℝ) (hn : 0 < n) :
    0 < densityLength n := by
  unfold densityLength
  exact one_div_pos.mpr (Real.sqrt_pos.2 hn)

theorem densityLength_ratio_eq_mul_sqrt (x n : ℝ) (hn : 0 < n) :
    x / densityLength n = x * Real.sqrt n := by
  unfold densityLength
  have hroot : Real.sqrt n ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hn)
  field_simp [hroot]

/-- Under the triangular-cell density assumption, nearest-neighbor spacing
    divided by the density length has squared ratio 2 / sqrt 3. -/
theorem nearestNeighbor_densityLength_ratio_sq
    (a n : ℝ) (hn : 0 < n)
    (hcell : n * triangularCellArea a = 1) :
    (a / densityLength n) ^ 2 = 2 / Real.sqrt 3 := by
  have hcell' := density_cell_relation a n hcell
  have hsqrt_n : (Real.sqrt n) ^ 2 = n := Real.sq_sqrt hn.le
  have hsqrt_three_ne : Real.sqrt 3 ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.2 (by norm_num))
  rw [densityLength_ratio_eq_mul_sqrt a n hn]
  rw [mul_pow, hsqrt_n]
  field_simp [hsqrt_three_ne]
  nlinarith [hcell']

/-- Positive nearest-neighbor spacing is sqrt(2 / sqrt 3) times the density length. -/
theorem nearestNeighbor_densityLength_ratio
    (a n : ℝ) (ha : 0 < a) (hn : 0 < n)
    (hcell : n * triangularCellArea a = 1) :
    a / densityLength n = Real.sqrt (2 / Real.sqrt 3) := by
  have hsq := nearestNeighbor_densityLength_ratio_sq a n hn hcell
  have hpos : 0 < a / densityLength n := div_pos ha (densityLength_pos n hn)
  have hroot_sq :
      (Real.sqrt (2 / Real.sqrt 3)) ^ 2 = 2 / Real.sqrt 3 :=
    Real.sq_sqrt (by positivity)
  have hroot_pos : 0 < Real.sqrt (2 / Real.sqrt 3) :=
    Real.sqrt_pos.2 (by positivity)
  nlinarith [hsq, hroot_sq]

/-- Under the same assumption, the ideal triangular row pitch divided by
    the density length has squared ratio sqrt 3 / 2. -/
theorem rowPitch_densityLength_ratio_sq
    (a n : ℝ) (hn : 0 < n)
    (hcell : n * triangularCellArea a = 1) :
    (triangularRowPitch a / densityLength n) ^ 2 = Real.sqrt 3 / 2 := by
  have hnearest := nearestNeighbor_densityLength_ratio_sq a n hn hcell
  have hsqrt_three : (Real.sqrt 3) ^ 2 = 3 :=
    Real.sq_sqrt (by norm_num)
  have hsqrt_three_ne : Real.sqrt 3 ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.2 (by norm_num))
  have hscale_sq : (Real.sqrt 3 / 2) ^ 2 = 3 / 4 := by
    rw [div_pow, hsqrt_three]
    norm_num
  calc
    (triangularRowPitch a / densityLength n) ^ 2
        = ((Real.sqrt 3 / 2) * (a / densityLength n)) ^ 2 := by
            unfold triangularRowPitch
            ring
    _ = (Real.sqrt 3 / 2) ^ 2 * (a / densityLength n) ^ 2 := by ring
    _ = (Real.sqrt 3 / 2) ^ 2 * (2 / Real.sqrt 3) := by rw [hnearest]
    _ = Real.sqrt 3 / 2 := by
      rw [hscale_sq]
      field_simp [hsqrt_three_ne]
      nlinarith [hsqrt_three]

/-- The positive ideal row pitch is sqrt(sqrt 3 / 2) times the density length. -/
theorem rowPitch_densityLength_ratio
    (a n : ℝ) (ha : 0 < a) (hn : 0 < n)
    (hcell : n * triangularCellArea a = 1) :
    triangularRowPitch a / densityLength n = Real.sqrt (Real.sqrt 3 / 2) := by
  have hsq := rowPitch_densityLength_ratio_sq a n hn hcell
  have hrow : 0 < triangularRowPitch a := by
    unfold triangularRowPitch
    exact mul_pos (by positivity) ha
  have hpos : 0 < triangularRowPitch a / densityLength n :=
    div_pos hrow (densityLength_pos n hn)
  have hroot_sq :
      (Real.sqrt (Real.sqrt 3 / 2)) ^ 2 = Real.sqrt 3 / 2 :=
    Real.sq_sqrt (by positivity)
  have hroot_pos : 0 < Real.sqrt (Real.sqrt 3 / 2) :=
    Real.sqrt_pos.2 (by positivity)
  nlinarith [hsq, hroot_sq]

#print axioms nearestNeighbor_densityLength_ratio_sq
#print axioms nearestNeighbor_densityLength_ratio
#print axioms rowPitch_densityLength_ratio_sq
#print axioms rowPitch_densityLength_ratio

end
end HsHVerification.TriangularVortexLatticeGeometry
