import Mathlib

/-!
# Aldus: two-dimensional area transport under a supplied pullback metric

Source boundary:
* Nathan Direct (2026-11-08) describes a tentative 4D tube around a 1D core
  with a 3D boundary. The mouth, timesheet intersection, Kerr/ER reading, and
  possible 2D worldsheet reduction remain tentative.
* No recovered direct statement identifies that boundary with a Kerr event
  horizon or supplies a boundary-to-horizon area map.

This module formalizes only the finite-dimensional determinant identity for
a supplied 2D differential and target metric. It does not establish a smooth
boundary, transversality, a physical map, a horizon identity, a metric field,
or an empirical area law. The geometric interpretation additionally requires
a smooth locally invertible slice map and positive-definite induced 2-metrics.
-/

namespace HsHVerification.AldusBoundaryAreaJacobian

abbrev Mat2 := Matrix (Fin 2) (Fin 2) ℝ

/-- Determinant of a two-dimensional metric pulled back by a supplied
differential matrix. -/
theorem det_congruence_2d (A G : Mat2) :
    Matrix.det (A.transpose * G * A) =
      (Matrix.det A) ^ 2 * Matrix.det G := by
  simp only [Matrix.det_mul, Matrix.det_transpose]
  ring

/-- If the source metric is the pullback of the target metric through A,
its determinant is scaled by the square of det A. -/
theorem source_metric_det_of_pullback
    (A sourceMetric targetMetric : Mat2)
    (hPullback : A.transpose * targetMetric * A = sourceMetric) :
    Matrix.det sourceMetric =
      (Matrix.det A) ^ 2 * Matrix.det targetMetric := by
  calc
    Matrix.det sourceMetric =
        Matrix.det (A.transpose * targetMetric * A) := by
          rw [← hPullback]
    _ = (Matrix.det A) ^ 2 * Matrix.det targetMetric :=
      det_congruence_2d A targetMetric

/-- In matched coordinates, equal positive area densities and a pullback
metric force the differential to have unit squared area Jacobian. -/
theorem unit_area_jacobian_squared_of_equal_area_density
    (A sourceMetric targetMetric : Mat2)
    (hPullback : A.transpose * targetMetric * A = sourceMetric)
    (hSameAreaDensity : Matrix.det sourceMetric = Matrix.det targetMetric)
    (hTargetPositive : 0 < Matrix.det targetMetric) :
    (Matrix.det A) ^ 2 = 1 := by
  have hDet := source_metric_det_of_pullback
    A sourceMetric targetMetric hPullback
  rw [hSameAreaDensity] at hDet
  have hmul :
      (Matrix.det A) ^ 2 * Matrix.det targetMetric =
        1 * Matrix.det targetMetric := by
    simpa using hDet.symm
  exact mul_right_cancel₀ (ne_of_gt hTargetPositive) hmul

/-- If the differential has non-unit squared area Jacobian, the matched
source and target area densities cannot be equal under the pullback metric. -/
theorem nonunit_area_jacobian_forces_area_density_mismatch
    (A sourceMetric targetMetric : Mat2)
    (hPullback : A.transpose * targetMetric * A = sourceMetric)
    (hTargetPositive : 0 < Matrix.det targetMetric)
    (hNonunit : (Matrix.det A) ^ 2 ≠ 1) :
    Matrix.det sourceMetric ≠ Matrix.det targetMetric := by
  intro hSameAreaDensity
  have hUnit := unit_area_jacobian_squared_of_equal_area_density
    A sourceMetric targetMetric hPullback hSameAreaDensity hTargetPositive
  exact hNonunit hUnit

#print axioms det_congruence_2d
#print axioms source_metric_det_of_pullback
#print axioms unit_area_jacobian_squared_of_equal_area_density
#print axioms nonunit_area_jacobian_forces_area_density_mismatch


/-- A real number whose square is one has one of the two orientation signs. -/
theorem real_sq_eq_one_sign_cases (x : ℝ) (h : x ^ 2 = 1) :
    x = 1 ∨ x = -1 := by
  rcases le_total x 0 with hnonpos | hnonneg
  · right
    nlinarith
  · left
    nlinarith

/-- Equal positive area densities under a supplied pullback metric constrain
the differential to unit absolute area Jacobian, but do not choose orientation. -/
theorem equal_area_density_leaves_orientation_parity
    (A sourceMetric targetMetric : Mat2)
    (hPullback : A.transpose * targetMetric * A = sourceMetric)
    (hSameAreaDensity : Matrix.det sourceMetric = Matrix.det targetMetric)
    (hTargetPositive : 0 < Matrix.det targetMetric) :
    Matrix.det A = 1 ∨ Matrix.det A = -1 := by
  have hUnit := unit_area_jacobian_squared_of_equal_area_density
    A sourceMetric targetMetric hPullback hSameAreaDensity hTargetPositive
  exact real_sq_eq_one_sign_cases (Matrix.det A) hUnit

/-- A separately supplied positive orientation selects the +1 branch. -/
theorem positive_orientation_selects_area_jacobian_one
    (A sourceMetric targetMetric : Mat2)
    (hPullback : A.transpose * targetMetric * A = sourceMetric)
    (hSameAreaDensity : Matrix.det sourceMetric = Matrix.det targetMetric)
    (hTargetPositive : 0 < Matrix.det targetMetric)
    (hOrientationPreserving : 0 < Matrix.det A) :
    Matrix.det A = 1 := by
  have hCases := equal_area_density_leaves_orientation_parity
    A sourceMetric targetMetric hPullback hSameAreaDensity hTargetPositive
  rcases hCases with hPos | hNeg
  · exact hPos
  · linarith

/-- A separately supplied negative orientation selects the -1 branch. -/
theorem negative_orientation_selects_area_jacobian_neg_one
    (A sourceMetric targetMetric : Mat2)
    (hPullback : A.transpose * targetMetric * A = sourceMetric)
    (hSameAreaDensity : Matrix.det sourceMetric = Matrix.det targetMetric)
    (hTargetPositive : 0 < Matrix.det targetMetric)
    (hOrientationReversing : Matrix.det A < 0) :
    Matrix.det A = -1 := by
  have hCases := equal_area_density_leaves_orientation_parity
    A sourceMetric targetMetric hPullback hSameAreaDensity hTargetPositive
  rcases hCases with hPos | hNeg
  · linarith
  · exact hNeg

#print axioms real_sq_eq_one_sign_cases
#print axioms equal_area_density_leaves_orientation_parity
#print axioms positive_orientation_selects_area_jacobian_one
#print axioms negative_orientation_selects_area_jacobian_neg_one

end HsHVerification.AldusBoundaryAreaJacobian
