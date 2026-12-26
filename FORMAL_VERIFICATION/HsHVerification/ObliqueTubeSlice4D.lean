import Mathlib

/-!
# Conditional Euclidean 4D tube / oblique 3D slice

This is an assistant reconstruction of the BEDROCK-recorded ideal straight,
uniform, infinite solid-tube slice statement. It is deliberately separate
from the Nathan Direct 2024 moving-plane helix source and from the 3D
helix-projection theorems.

The 4D tube axis is e₄. The slice plane has unit normal (c,0,0,s), with
s²+c²=1. A slice-coordinate embedding is
  y ↦ (-s y₂, y₀, y₁, c y₂).
The radial projector removes the e₄ component. Its induced quadratic form
is y₀²+y₁²+s² y₂², so for s ≠ 0 the cross-section is an ellipsoid whose
coordinate scale factors from the unit ball are a, a, a/|s|.

These are formal conditional geometry statements only. They do not establish
that a physical H(s)H core is straight, uniform, infinite, Euclidean, or
described by this slice. No physical data or prediction is encoded.
-/

namespace HsHVerification.ObliqueTubeSlice4D

noncomputable section

/-- Euclidean pairing on four real coordinates. -/
def dot4 (x y : Fin 4 → ℝ) : ℝ :=
  x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3

/-- Orthogonal projection away from the tube axis e₄. -/
def axisProject (x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  fun i => if i.val = 3 then 0 else x i

/-- Unit-normal candidate for the oblique slice, parameterized by s and c. -/
def sliceNormal (s c : ℝ) : Fin 4 → ℝ :=
  fun i => if i.val = 0 then c else if i.val = 3 then s else 0

/-- Coordinates of the embedded 3D slice in Euclidean four-space. -/
def slicePoint (s c : ℝ) (y : Fin 3 → ℝ) : Fin 4 → ℝ :=
  fun i =>
    if i.val = 0 then -s * y 2
    else if i.val = 1 then y 0
    else if i.val = 2 then y 1
    else c * y 2

/-- The embedded point lies on the hyperplane with normal (c,0,0,s). -/
theorem slicePoint_on_hyperplane (s c : ℝ) (y : Fin 3 → ℝ) :
    dot4 (sliceNormal s c) (slicePoint s c y) = 0 := by
  simp [dot4, sliceNormal, slicePoint]
  ring

/-- The full Euclidean norm of the slice embedding. -/
theorem slicePoint_norm_sq (s c : ℝ) (y : Fin 3 → ℝ) :
    dot4 (slicePoint s c y) (slicePoint s c y)
      = y 0 ^ 2 + y 1 ^ 2 + (s ^ 2 + c ^ 2) * y 2 ^ 2 := by
  simp [dot4, slicePoint]
  ring

/-- For a unit slice normal, the embedding is an isometry on slice coordinates. -/
theorem slicePoint_isometry (s c : ℝ) (hunit : s ^ 2 + c ^ 2 = 1)
    (y : Fin 3 → ℝ) :
    dot4 (slicePoint s c y) (slicePoint s c y)
      = y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 := by
  rw [slicePoint_norm_sq]
  rw [hunit]
  ring

/-- Squared radial distance from the projected point to the tube axis. -/
def radialSquared (x : Fin 4 → ℝ) : ℝ :=
  dot4 (axisProject x) (axisProject x)

/-- The radial quadratic form induced on the oblique slice. -/
def sliceQuadratic (s : ℝ) (y : Fin 3 → ℝ) : ℝ :=
  y 0 ^ 2 + y 1 ^ 2 + s ^ 2 * y 2 ^ 2

/-- Pulling the tube's radial projector back to the slice gives the diagonal form. -/
theorem radialSquared_slicePoint (s c : ℝ) (y : Fin 3 → ℝ) :
    radialSquared (slicePoint s c y) = sliceQuadratic s y := by
  simp [radialSquared, dot4, axisProject, slicePoint, sliceQuadratic]
  ring

/-- Coordinate basis vectors for the three-dimensional slice. -/
def basis3 (j : Fin 3) : Fin 3 → ℝ :=
  fun i => if i = j then 1 else 0

/-- The bilinear form induced by radial projection onto the tube cross-section. -/
def sliceBilinear (s c : ℝ) (y z : Fin 3 → ℝ) : ℝ :=
  dot4 (axisProject (slicePoint s c y))
       (axisProject (slicePoint s c z))

/-- Gram-matrix entry of the projected slice embedding. -/
def sliceGram (s c : ℝ) (i j : Fin 3) : ℝ :=
  sliceBilinear s c (basis3 i) (basis3 j)

/-- The pulled-back Gram matrix is diag(1,1,s²). -/
theorem sliceGram_diagonal (s c : ℝ) (i j : Fin 3) :
    sliceGram s c i j =
      if i = j then (if i.val = 2 then s ^ 2 else 1) else 0 := by
  fin_cases i <;> fin_cases j <;>
    simp [sliceGram, sliceBilinear, basis3, dot4, axisProject, slicePoint] <;>
    ring

/-- Scaling the unit ball into the slice ellipsoid. -/
def ellipsoidScale (a s : ℝ) (z : Fin 3 → ℝ) : Fin 3 → ℝ :=
  fun i => if i.val = 2 then (a / |s|) * z i else a * z i

/-- The squared radius of the unit ball in slice coordinates. -/
def unitBallQuadratic (z : Fin 3 → ℝ) : ℝ :=
  z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2

/-- Under s ≠ 0, the ellipsoid scaling has coordinate factors a, a, a/|s|. -/
theorem sliceQuadratic_ellipsoidScale (a s : ℝ) (hs : s ≠ 0)
    (z : Fin 3 → ℝ) :
    sliceQuadratic s (ellipsoidScale a s z)
      = a ^ 2 * unitBallQuadratic z := by
  have hAbs : |s| ≠ 0 := abs_ne_zero.mpr hs
  have hAbsSq : |s| ^ 2 = s ^ 2 := by rw [sq_abs]
  simp [sliceQuadratic, ellipsoidScale, unitBallQuadratic]
  field_simp [hAbs]
  rw [← hAbsSq]
  ring

/-- For a > 0, the scaling maps the unit ball exactly onto the slice ellipsoid. -/
theorem ellipsoidScale_membership_iff (a s : ℝ) (ha : 0 < a)
    (hs : s ≠ 0) (z : Fin 3 → ℝ) :
    sliceQuadratic s (ellipsoidScale a s z) ≤ a ^ 2
      ↔ unitBallQuadratic z ≤ 1 := by
  rw [sliceQuadratic_ellipsoidScale a s hs z]
  have ha2 : 0 < a ^ 2 := by positivity
  constructor <;> intro h <;> nlinarith

/-- In the parallel limit s = 0, the radial quadratic form does not bound y₂. -/
theorem parallel_slice_unbounded_direction (t : ℝ) :
    sliceQuadratic 0 (fun i => if i.val = 2 then t else 0) = 0 := by
  simp [sliceQuadratic]

/-- The trigonometric slice normal is unit. -/
theorem trigonometric_slice_normal_unit (θ : ℝ) :
    (Real.sin θ) ^ 2 + (Real.cos θ) ^ 2 = 1 := by
  nlinarith [Real.sin_sq_add_cos_sq θ]

/-- Orthogonal projection onto the hyperplane perpendicular to the slice normal.
    It is an orthogonal projector when s^2 + c^2 = 1. -/
def normalProject (s c : ℝ) (x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  fun i => x i - dot4 (sliceNormal s c) x * sliceNormal s c i

/-- The unit tube-axis direction e₄. -/
def tubeAxisUnit : Fin 4 → ℝ :=
  fun i => if i.val = 3 then 1 else 0

/-- The tube-axis projection and the oblique-slice normal projection commute
    on every vector exactly when the product of the normal's axis and
    transverse components vanishes. The unit-normal hypothesis makes both
    maps orthogonal projections. -/
theorem normal_axis_projectors_commute_iff
    (s c : ℝ) (hunit : s ^ 2 + c ^ 2 = 1) :
    (∀ x : Fin 4 → ℝ,
      axisProject (normalProject s c x) =
        normalProject s c (axisProject x)) ↔ s * c = 0 := by
  constructor
  · intro h
    have h0 := congrFun (h tubeAxisUnit) 0
    have hprod : -(s * c) = 0 := by
      simpa [axisProject, normalProject, sliceNormal, dot4, tubeAxisUnit]
        using h0
    exact neg_eq_zero.mp hprod
  · intro hprod x
    rcases mul_eq_zero.mp hprod with hs | hc
    · have hc2 : c ^ 2 = 1 := by nlinarith [hunit, hs]
      funext i
      fin_cases i <;>
        simp [axisProject, normalProject, sliceNormal, dot4, tubeAxisUnit, hs, hc2] <;>
        ring
    · have hs2 : s ^ 2 = 1 := by nlinarith [hunit, hc]
      funext i
      fin_cases i <;>
        simp [axisProject, normalProject, sliceNormal, dot4, tubeAxisUnit, hc, hs2] <;>
        ring

/-- For a unit oblique-slice normal, the two projection orders differ
    whenever the slice is genuinely oblique (s*c ≠ 0). -/
theorem normal_axis_projectors_do_not_commute
    (s c : ℝ) (hunit : s ^ 2 + c ^ 2 = 1) (hsc : s * c ≠ 0) :
    ¬ (∀ x : Fin 4 → ℝ,
      axisProject (normalProject s c x) =
        normalProject s c (axisProject x)) := by
  intro h
  have hcomm := (normal_axis_projectors_commute_iff s c hunit).mp h
  exact hsc hcomm

#print axioms normal_axis_projectors_commute_iff
#print axioms normal_axis_projectors_do_not_commute


#print axioms slicePoint_on_hyperplane
#print axioms slicePoint_isometry
#print axioms radialSquared_slicePoint
#print axioms sliceGram_diagonal
#print axioms sliceQuadratic_ellipsoidScale
#print axioms ellipsoidScale_membership_iff
#print axioms parallel_slice_unbounded_direction
#print axioms trigonometric_slice_normal_unit

end

end HsHVerification.ObliqueTubeSlice4D