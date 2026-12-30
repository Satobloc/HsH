import Mathlib

/-
# Unit-normal derivative is tangent to the unit sphere

This module proves a conditional kinematic identity for a differentiable
curve in a real positive-definite inner-product space.

It does not define a connection, affine torsion tensor, matter coupling,
physical time-normal field, or H(s)H readout map.
-/

namespace HsHVerification.AldusTimeNormalTangent

/-- A differentiable curve with constant squared norm has derivative
orthogonal to its current value. -/
theorem inner_eq_zero_of_constant_norm_sq
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {f : ℝ → E} {f' : E} {x c : ℝ}
    (hf : HasDerivAt f f' x)
    (hnorm : ∀ t, ‖f t‖ ^ 2 = c) :
    inner ℝ (f x) f' = 0 := by
  have hconst : HasDerivAt (fun t : ℝ => ‖f t‖ ^ 2) 0 x := by
    have hEq : (fun t : ℝ => ‖f t‖ ^ 2) = fun _ : ℝ => c := by
      funext t
      exact hnorm t
    rw [hEq]
    exact hasDerivAt_const x c
  have hderiv := hf.norm_sq.unique hconst
  linarith

/-- Unit-normal specialization: the derivative of a unit director is
orthogonal to that director in the declared positive-definite inner product. -/
theorem unit_normal_derivative_is_tangent
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {n : ℝ → E} {n' : E} {x : ℝ}
    (hn : ∀ t, ‖n t‖ ^ 2 = 1)
    (hderiv : HasDerivAt n n' x) :
    inner ℝ (n x) n' = 0 :=
  inner_eq_zero_of_constant_norm_sq hderiv hn

#print axioms inner_eq_zero_of_constant_norm_sq
#print axioms unit_normal_derivative_is_tangent

end HsHVerification.AldusTimeNormalTangent


/-
# Rank-one normal bundle: no independent infinitesimal normal rotation

This is a conditional algebraic result for a one-dimensional real
inner-product fiber. A metric-compatible infinitesimal rotation of that
fiber is represented by a skew-adjoint endomorphism. Such an endomorphism
must vanish on a real line.

This does NOT say that a unit normal field cannot change direction in the
ambient manifold. Its ambient covariant derivative can be tangent to a
hypersurface and encode extrinsic curvature. The result only excludes a
nonzero continuous rotation *within the rank-one normal fiber*. It does not
identify the user's source-level "torsion" phrase with a normal-bundle
connection, nor establish that an H(s)H timesheet is a hypersurface.
-/

namespace HsHVerification.AldusNormalLineRotation

/-- Skew-adjointness for an endomorphism of the standard real inner-product line. -/
def IsSkewAdjointOnRealLine (A : ℝ →ₗ[ℝ] ℝ) : Prop :=
  ∀ x y : ℝ, x * A y = -(A x) * y

/-- Every skew-adjoint endomorphism of a one-dimensional real inner-product
space is zero: the Lie algebra so(1) is trivial. -/
theorem skew_adjoint_endomorphism_of_real_line_eq_zero
    (A : ℝ →ₗ[ℝ] ℝ)
    (hA : IsSkewAdjointOnRealLine A) : A = 0 := by
  apply LinearMap.ext
  intro x
  have h1 : A 1 = 0 := by
    have h := hA 1 1
    norm_num at h
    linarith
  have hx : A x = x * A 1 := by
    simpa using (A.map_smul x (1 : ℝ))
  simp [hx, h1]

#print axioms skew_adjoint_endomorphism_of_real_line_eq_zero

end HsHVerification.AldusNormalLineRotation


/-!
# Tangency-to-projector composition

The preceding unit-normal derivative theorem and the orthogonal
projection onto the normal's orthogonal complement compose directly.
This records that the projector fixes the actual derivative of a
unit-normal curve. It remains a conditional kinematic statement:
it supplies no matter-coupling law, connection, torsion tensor,
timesheet identification, or physical readout.
-/

namespace HsHVerification.AldusTimeNormalTangent

/-- Orthogonal projection onto the hyperplane perpendicular to u. -/
def orthogonalProjector
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u v : E) : E :=
  v - inner ℝ u v • u

/-- The orthogonal projector fixes the derivative of a differentiable
unit-normal curve, because that derivative is tangent to the unit sphere. -/
theorem unit_normal_derivative_is_fixed_by_projector
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {n : ℝ → E} {n' : E} {x : ℝ}
    (hn : ∀ t, ‖n t‖ ^ 2 = 1)
    (hderiv : HasDerivAt n n' x) :
    orthogonalProjector (n x) n' = n' := by
  have htan := unit_normal_derivative_is_tangent hn hderiv
  simp [orthogonalProjector, htan]

#print axioms unit_normal_derivative_is_fixed_by_projector

end HsHVerification.AldusTimeNormalTangent
