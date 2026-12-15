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

end HsHVerification.WhirligigAxisPinnedProjection
