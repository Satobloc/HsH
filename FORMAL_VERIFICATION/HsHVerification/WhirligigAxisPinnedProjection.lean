import Mathlib

/-!
# Whirligig axis-pinned construction: equatorial projection non-vanishing

Assistant reconstruction, 2026-12-15. This module formalizes the algebraic
core of the candidate construction in
WORKSPACES/COMMON/WHIRLIGIG_AXIS_PINNED_CONSTRUCTION_2026-12-13.md.

In the candidate's body frame, write the crossbar midpoint as M = m u,
the perpendicular elbow as E = cos(gamma) u + sin(gamma) v, and let c =
cos(delta) > 0. During the homotopy that moves the midpoint to the origin,
replace m by x = t*m. The positive sphere-intersection parameter is

  lam = -x*cos(gamma)
        + sqrt((x*cos(gamma))^2 + 1 - x^2).

The equatorial projection has coordinates
  (-c * (x + lam*cos(gamma)), lam*sin(gamma)).

This theorem proves that those two coordinates cannot vanish together.
It is conditional on the stated frame decomposition and root formula; it
does not prove the source geometry, the homotopy's physical realization,
or global injectivity of the final pen trace.
-/

namespace HsHVerification.WhirligigAxisPinnedProjection

/-- The equatorial projection of the positive-ray sphere intersection is
    nonzero under the candidate's orthonormal-angle and frame assumptions. -/
theorem equatorial_projection_nonzero
    (c x cg sg lam : ℝ)
    (hc : 0 < c)
    (hunit : cg ^ 2 + sg ^ 2 = 1)
    (hlam : lam = -x * cg + Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2)) :
    (-c * (x + lam * cg), lam * sg) ≠ (0, 0) := by
  intro h
  have hfirst : -c * (x + lam * cg) = 0 := by
    simpa using congrArg Prod.fst h
  have hsecond : lam * sg = 0 := by
    simpa using congrArg Prod.snd h
  rcases mul_eq_zero.mp hsecond with hlamzero | hsgzero
  · have hxzero : x = 0 := by
      rw [hlamzero] at hfirst
      nlinarith [hc]
    have hlamone : lam = 1 := by
      calc
        lam = -x * cg + Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) := hlam
        _ = 1 := by simp [hxzero]
    norm_num [hlamzero] at hlamone
  · have hcg2 : cg ^ 2 = 1 := by
      nlinarith [hunit, hsgzero]
    have hrad : (x * cg) ^ 2 + 1 - x ^ 2 = 1 := by
      nlinarith [hunit, hsgzero, hcg2]
    have hlam_eq : lam = 1 - x * cg := by
      calc
        lam = -x * cg + Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) := hlam
        _ = -x * cg + 1 := by rw [hrad]; simp
        _ = 1 - x * cg := by ring
    have hsum : x + lam * cg = cg := by
      rw [hlam_eq]
      nlinarith [hcg2]
    rw [hsum] at hfirst
    have hcne : c ≠ 0 := ne_of_gt hc
    have hcgne : cg ≠ 0 := by nlinarith [hcg2]
    have hprod : -c * cg ≠ 0 :=
      mul_ne_zero (neg_ne_zero.mpr hcne) hcgne
    exact hprod hfirst

#print axioms HsHVerification.WhirligigAxisPinnedProjection.equatorial_projection_nonzero


/-- Exact norm identity for the equatorial projection. The sphere-root
    equation and the unit-angle identity collapse the two-coordinate norm
    to c^2 + (1-c^2) * (lam*sin(gamma))^2. -/
theorem equatorial_projection_norm_sq_identity
    (c x cg sg lam : ℝ)
    (hxlo : -1 < x)
    (hxhi : x < 1)
    (hunit : cg ^ 2 + sg ^ 2 = 1)
    (hlam : lam = -x * cg + Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2)) :
    c ^ 2 * (x + lam * cg) ^ 2 + (lam * sg) ^ 2 =
      c ^ 2 + (1 - c ^ 2) * (lam * sg) ^ 2 := by
  have hx2 : x ^ 2 < 1 := by nlinarith
  have hrad : 0 ≤ (x * cg) ^ 2 + 1 - x ^ 2 := by
    nlinarith [sq_nonneg (x * cg)]
  have hsqrt : lam + x * cg =
      Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) := by
    linarith [hlam]
  have hroot : lam ^ 2 + 2 * x * cg * lam = 1 - x ^ 2 := by
    have hsq := Real.sq_sqrt hrad
    have hsquare : (lam + x * cg) ^ 2 = (x * cg) ^ 2 + 1 - x ^ 2 := by
      rw [hsqrt]
      exact hsq
    nlinarith [hsquare]
  have hsum : (x + lam * cg) ^ 2 + (lam * sg) ^ 2 = 1 := by
    calc
      (x + lam * cg) ^ 2 + (lam * sg) ^ 2
          = x ^ 2 + 2 * x * lam * cg + lam ^ 2 * (cg ^ 2 + sg ^ 2) := by ring
      _ = x ^ 2 + 2 * x * lam * cg + lam ^ 2 := by rw [hunit]; ring
      _ = 1 := by nlinarith [hroot]
  calc
    c ^ 2 * (x + lam * cg) ^ 2 + (lam * sg) ^ 2
        = c ^ 2 * ((x + lam * cg) ^ 2 + (lam * sg) ^ 2)
            + (1 - c ^ 2) * (lam * sg) ^ 2 := by ring
    _ = c ^ 2 + (1 - c ^ 2) * (lam * sg) ^ 2 := by rw [hsum]; ring

/-- If 0 < c <= 1, the equatorial projection has norm at least c.
    This is a uniform non-singularity margin, not merely pointwise
    non-vanishing. -/
theorem equatorial_projection_norm_sq_lower_bound
    (c x cg sg lam : ℝ)
    (hc : 0 < c)
    (hc1 : c ≤ 1)
    (hxlo : -1 < x)
    (hxhi : x < 1)
    (hunit : cg ^ 2 + sg ^ 2 = 1)
    (hlam : lam = -x * cg + Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2)) :
    c ^ 2 ≤ c ^ 2 * (x + lam * cg) ^ 2 + (lam * sg) ^ 2 := by
  rw [equatorial_projection_norm_sq_identity c x cg sg lam hxlo hxhi hunit hlam]
  have hfactor : 0 ≤ 1 - c ^ 2 := by nlinarith
  have hterm : 0 ≤ (1 - c ^ 2) * (lam * sg) ^ 2 :=
    mul_nonneg hfactor (sq_nonneg (lam * sg))
  linarith

#print axioms HsHVerification.WhirligigAxisPinnedProjection.equatorial_projection_norm_sq_identity
#print axioms HsHVerification.WhirligigAxisPinnedProjection.equatorial_projection_norm_sq_lower_bound


/-- The quadratic sphere-intersection root is strictly positive throughout
    the admissible midpoint homotopy |x| < 1. This discharges the "positive
    ray" part of the geometric interpretation, rather than merely assuming
    the root formula. -/
theorem sphere_intersection_parameter_pos
    (x cg lam : ℝ)
    (hxlo : -1 < x)
    (hxhi : x < 1)
    (hlam : lam = -x * cg + Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2)) :
    0 < lam := by
  have hx2 : x ^ 2 < 1 := by nlinarith
  have hrad : 0 ≤ (x * cg) ^ 2 + 1 - x ^ 2 := by
    nlinarith [sq_nonneg (x * cg)]
  have hsqrt_nonneg : 0 ≤ Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) :=
    Real.sqrt_nonneg _
  have hsqrt_sq := Real.sq_sqrt hrad
  by_contra hnot
  have hlam_nonpos : lam ≤ 0 := le_of_not_gt hnot
  have hle : Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) ≤ x * cg := by
    linarith [hlam]
  have hxcg : 0 ≤ x * cg := le_trans hsqrt_nonneg hle
  have hprod :
      (Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) - x * cg) *
        (Real.sqrt ((x * cg) ^ 2 + 1 - x ^ 2) + x * cg) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle)
      (add_nonneg hsqrt_nonneg hxcg)
  nlinarith [hsqrt_sq, hprod]

#print axioms HsHVerification.WhirligigAxisPinnedProjection.sphere_intersection_parameter_pos

end HsHVerification.WhirligigAxisPinnedProjection
