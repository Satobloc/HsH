import Mathlib

namespace HsHVerification

/-- The earlier reciprocal-sine slice factor and the later secant factor
coincide when their angle variables are explicitly complementary.

The complement relation is an assumption: this theorem does not prove that a
physical timesheet propagation vector is normal to a particular sheet, nor
that either historical local-slice approximation describes an observed system. -/
theorem reciprocal_sine_slice_scale (D α β : ℝ)
    (hComplement : β = Real.pi / 2 - α) :
    D / Real.sin β = D / Real.cos α := by
  rw [hComplement, Real.sin_pi_div_two_sub]

end HsHVerification

#print axioms HsHVerification.reciprocal_sine_slice_scale
