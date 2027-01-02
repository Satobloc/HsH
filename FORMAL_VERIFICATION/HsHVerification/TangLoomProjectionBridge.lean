import Mathlib

/-!
# Tang 2023 / Loom projection-angle bridge

Tang et al. (Nature Communications 14, 2941 (2023), Methods:
"Positions and radiuses of trapped particles") use an angle θ_T between
the vortex-ring normal and the camera plane, giving projected semiaxes
(R, R sin θ_T).

The Loom 4D ring-projection construction uses the complementary convention
θ_L, giving (R, R cos θ_L). This module proves the exact convention bridge
θ_L = π/2 - θ_T, and the mirror ambiguity left by a single camera projection.

These are conditional Euclidean projection statements. They do not identify
a helium vortex with an H(s)H worldtube, nor validate the paper's dynamical
model or its reconstructed 3D coordinates.
-/

namespace HsHVerification.TangLoomProjectionBridge

noncomputable section

/-- Tang et al.'s minor semiaxis under their angle convention. -/
def tangMinorAxis (R θT : ℝ) : ℝ := R * Real.sin θT

/-- Loom's minor semiaxis under its complementary angle convention. -/
def loomMinorAxis (R θL : ℝ) : ℝ := R * Real.cos θL

/-- The two angle conventions are complementary. -/
theorem sine_complement_identity (θ : ℝ) :
    Real.sin θ = Real.cos (Real.pi / 2 - θ) := by
  rw [Real.cos_sub]
  simp

/-- Tang's and Loom's projected minor semiaxes agree after the explicit
complementary-angle conversion. -/
theorem complementary_minor_axis_bridge (R θT : ℝ) :
    tangMinorAxis R θT =
      loomMinorAxis R (Real.pi / 2 - θT) := by
  simp [tangMinorAxis, loomMinorAxis, Real.cos_sub]

/-- Camera-plane coordinates of a circular ring with radius R.
The camera observes x and z and discards the y-depth coordinate. -/
def projectedX (R φ : ℝ) : ℝ := R * Real.cos φ

def projectedZ (R θT φ : ℝ) : ℝ :=
  R * Real.sin φ * Real.sin θT

/-- The discarded coordinate in this frame. -/
def hiddenDepth (R θT φ : ℝ) : ℝ :=
  R * Real.sin φ * Real.cos θT

/-- For nonzero R and nonzero sin θT, the normalized camera image
lies on the ellipse with semiaxes R and R sin θT. -/
theorem normalized_ellipse_equation
    (R θT φ : ℝ) (hR : R ≠ 0) (hS : Real.sin θT ≠ 0) :
    (projectedX R φ / R) ^ 2
      + (projectedZ R θT φ / (R * Real.sin θT)) ^ 2 = 1 := by
  have hx : projectedX R φ / R = Real.cos φ := by
    unfold projectedX
    field_simp [hR]
  have hz :
      projectedZ R θT φ / (R * Real.sin θT) = Real.sin φ := by
    unfold projectedZ
    field_simp [hR, hS]
  rw [hx, hz]
  nlinarith [Real.sin_sq_add_cos_sq φ]

/-- Reflection of the ring across the camera plane leaves its projected
z-coordinate unchanged. -/
theorem projected_z_mirror_invariant (R θT φ : ℝ) :
    projectedZ R θT φ =
      projectedZ R (Real.pi - θT) φ := by
  simp [projectedZ, Real.sin_sub]

/-- The same reflection reverses the unobserved depth coordinate. -/
theorem hidden_depth_mirror_reversal (R θT φ : ℝ) :
    hiddenDepth R (Real.pi - θT) φ =
      - hiddenDepth R θT φ := by
  simp [hiddenDepth, Real.cos_sub]

/-- If the hidden depth is nonzero, the two mirror-related 3D points
are distinct despite having identical camera-plane coordinates. -/
theorem projection_does_not_identify_depth_sign
    (R θT φ : ℝ) (h : hiddenDepth R θT φ ≠ 0) :
    hiddenDepth R (Real.pi - θT) φ ≠ hiddenDepth R θT φ := by
  intro hEq
  rw [hidden_depth_mirror_reversal] at hEq
  have hZero : hiddenDepth R θT φ = 0 := by linarith
  exact h hZero

#print axioms sine_complement_identity
#print axioms complementary_minor_axis_bridge
#print axioms normalized_ellipse_equation
#print axioms projected_z_mirror_invariant
#print axioms hidden_depth_mirror_reversal
#print axioms projection_does_not_identify_depth_sign

end
end HsHVerification.TangLoomProjectionBridge
