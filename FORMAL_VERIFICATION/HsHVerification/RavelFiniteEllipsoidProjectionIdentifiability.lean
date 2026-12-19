import Mathlib

/-!
# Ravel: finite-view identifiability for a restricted ellipsoidal core family

A centered ellipsoid is represented by a symmetric positive-definite shape
matrix Q. For an orthonormal plane frame U, the orthographic projection of
the ellipsoid has shape matrix Uᵀ Q U. This module records the six independent
entries of Q and the entries exposed by three projection planes.

Coordinates:
  q 0 = Qxx, q 1 = Qxy, q 2 = Qyy,
  q 3 = Qyz, q 4 = Qzz, q 5 = Qxz.

The z-normal and x-normal views expose five entries and leave Qxz unseen.
The third view has normal (ex + ez)/sqrt 2 and in-plane frame
(ey, (ex - ez)/sqrt 2). Its third shape entry is proportional to
Qxx + Qzz - 2 Qxz, which recovers Qxz from the first two views.

Formal scope: injectivity of the stated finite-dimensional coordinate
observation map. The code does not formalize the derivation from an arbitrary
physical density to an ellipsoid, experimental calibration, noise, or a
worldtube/timesheet map. Positive-definiteness of the displayed one-parameter
family Qρ is the elementary condition |ρ| < 1; that physical-model condition
is not used by the coordinate injectivity theorem.
-/

namespace HsHVerification.RavelFiniteEllipsoidProjectionIdentifiability

/-- Orthographic shape data for the plane normal to z, in the (x,y) frame. -/
def viewZ (q : Fin 6 → ℝ) : Fin 3 → ℝ := ![q 0, q 1, q 2]

/-- Orthographic shape data for the plane normal to x, in the (y,z) frame. -/
def viewX (q : Fin 6 → ℝ) : Fin 3 → ℝ := ![q 2, q 3, q 4]

/-- Scaled shape data for the plane normal to (x+z)/sqrt 2, in the
    (y,(x-z)/sqrt 2) frame. Scaling the last two entries avoids introducing
    square-root denominators without changing identifiability. -/
def viewDiagonal (q : Fin 6 → ℝ) : Fin 3 → ℝ :=
  ![q 2, q 1 - q 3, q 0 + q 4 - 2 * q 5]

/-- The three-view observation map is injective on symmetric 3D ellipsoid
    shape matrices, represented by their six independent entries. -/
theorem three_views_injective
    (q r : Fin 6 → ℝ)
    (hZ : viewZ q = viewZ r)
    (hX : viewX q = viewX r)
    (hD : viewDiagonal q = viewDiagonal r) : q = r := by
  funext i
  fin_cases i
  · have h := congrFun hZ 0
    simpa [viewZ] using h
  · have h := congrFun hZ 1
    simpa [viewZ] using h
  · have h := congrFun hZ 2
    simpa [viewZ] using h
  · have h := congrFun hX 1
    simpa [viewX] using h
  · have h := congrFun hX 2
    simpa [viewX] using h
  · have h0 : q 0 = r 0 := by
      have h := congrFun hZ 0
      simpa [viewZ] using h
    have h4 : q 4 = r 4 := by
      have h := congrFun hX 2
      simpa [viewX] using h
    have hD' := congrFun hD 2
    simp [viewDiagonal] at hD'
    rw [h0, h4] at hD'
    have hmul : (2 : ℝ) * q 5 = 2 * r 5 := by
      calc
        2 * q 5 = (r 0 + r 4) - (r 0 + r 4 - 2 * q 5) := by ring
        _ = (r 0 + r 4) - (r 0 + r 4 - 2 * r 5) := by rw [hD']
        _ = 2 * r 5 := by ring
    exact mul_left_cancel₀ (by norm_num : (2 : ℝ) ≠ 0) hmul

/-- A one-parameter family of symmetric shape matrices whose only varying
    entry is Qxz. -/
def qRho (rho : ℝ) : Fin 6 → ℝ := ![1, 0, 1, 0, 1, rho]

/-- The two orthogonal views cannot distinguish different Qxz values. -/
theorem two_orthogonal_views_same_for_qRho (rho : ℝ) :
    viewZ (qRho rho) = viewZ (qRho 0) ∧
    viewX (qRho rho) = viewX (qRho 0) := by
  constructor
  · ext i
    fin_cases i <;> simp [viewZ, qRho]
  · ext i
    fin_cases i <;> simp [viewX, qRho]

/-- Distinct nonzero Qxz values give distinct ellipsoid shape matrices. -/
theorem qRho_distinct_from_zero (rho : ℝ) (hRho : rho ≠ 0) :
    qRho rho ≠ qRho 0 := by
  intro h
  have h5 := congrFun h 5
  simp [qRho] at h5
  exact hRho h5

/-- The diagonal view detects the previously invisible Qxz coordinate. -/
theorem diagonal_view_recovers_rho (rho : ℝ) :
    viewDiagonal (qRho rho) 2 = 2 - 2 * rho := by
  norm_num [viewDiagonal, qRho]

/-- Variance objective for recovering the hidden cross-term from a tilted
    third view. A and C are the variances of the two endpoint-minus-diagonal
    error channels; K is their covariance. The parameter t is tan²(theta). -/
noncomputable def crossTermVarianceObjective (A C K t : ℝ) : ℝ :=
  (A / t + 2 * K + C * t) / 4

/-- Exact square-completion identity. If C*tStar²=A, the excess variance
    at t over the value at tStar is C*(t-tStar)²/(4*t). The covariance K
    cancels from the comparison. -/
theorem crossTermVarianceDifference
    (A C K t tStar : ℝ)
    (ht : 0 < t)
    (htStar : 0 < tStar)
    (hstar : C * tStar ^ 2 = A) :
    crossTermVarianceObjective A C K t -
      crossTermVarianceObjective A C K tStar =
      C * (t - tStar) ^ 2 / (4 * t) := by
  unfold crossTermVarianceObjective
  have ht0 : t ≠ 0 := ne_of_gt ht
  have htStar0 : tStar ≠ 0 := ne_of_gt htStar
  field_simp [ht0, htStar0]
  nlinarith [hstar]

/-- The covariance-aware view-design objective is globally minimized at
    tStar = sqrt(A)/sqrt(C), equivalently tan²(thetaStar)=sqrt(A/C),
    whenever A and C are strictly positive. -/
theorem crossTermVariance_minimizer
    (A C K t : ℝ)
    (hA : 0 < A)
    (hC : 0 < C)
    (ht : 0 < t) :
    crossTermVarianceObjective A C K (Real.sqrt A / Real.sqrt C) ≤
      crossTermVarianceObjective A C K t := by
  have hsqrtA : 0 < Real.sqrt A := Real.sqrt_pos.2 hA
  have hsqrtC : 0 < Real.sqrt C := Real.sqrt_pos.2 hC
  have hstarPos : 0 < Real.sqrt A / Real.sqrt C :=
    div_pos hsqrtA hsqrtC
  have hstarSq : C * (Real.sqrt A / Real.sqrt C) ^ 2 = A := by
    rw [div_pow, Real.sq_sqrt (le_of_lt hA), Real.sq_sqrt (le_of_lt hC)]
    field_simp [ne_of_gt hC]
  have hdiff := crossTermVarianceDifference A C K t
    (Real.sqrt A / Real.sqrt C) ht hstarPos hstarSq
  have hnonneg :
      0 ≤ C * (t - Real.sqrt A / Real.sqrt C) ^ 2 / (4 * t) := by
    positivity
  have hvar :
      0 ≤ crossTermVarianceObjective A C K t -
        crossTermVarianceObjective A C K (Real.sqrt A / Real.sqrt C) := by
    rw [hdiff]
    exact hnonneg
  exact sub_nonneg.mp hvar

end HsHVerification.RavelFiniteEllipsoidProjectionIdentifiability
