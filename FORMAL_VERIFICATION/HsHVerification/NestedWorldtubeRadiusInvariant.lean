import Mathlib

/-!
# Nested worldtube radius invariant (conditional)

The candidate H(s)H generator has the form
  X(λ,χ) = C(λ) + R_n(λ,χ) ρ₀,
with R_n a composition of nested 4D rotations.

This module proves the exact kinematic consequence that the offset radius
is invariant when every factor in the composition is norm-preserving.

It does NOT prove that exp(φ J) is norm-preserving for skew-symmetric J,
derive the generator from the SAT archive, define the independent timesheet,
or derive the reciprocal worldtube–timesheet coupling/action.
-/

namespace HsHVerification.NestedWorldtubeRadiusInvariant

abbrev Ambient4 := EuclideanSpace ℝ (Fin 4)

/-- Apply a finite ordered nest of transformations, innermost first. -/
def nestedApply : List (Ambient4 → Ambient4) → Ambient4 → Ambient4
  | [], x => x
  | R :: Rs, x => R (nestedApply Rs x)

/-- If each nested factor preserves norm, their composition preserves norm. -/
theorem nested_norm_invariant
    (rotations : List (Ambient4 → Ambient4))
    (hIso : ∀ R ∈ rotations, ∀ x, ‖R x‖ = ‖x‖)
    (ρ₀ : Ambient4) :
    ‖nestedApply rotations ρ₀‖ = ‖ρ₀‖ := by
  induction rotations with
  | nil =>
      rfl
  | cons R Rs ih =>
      change ‖R (nestedApply Rs ρ₀)‖ = ‖ρ₀‖
      rw [hIso R (by simp) (nestedApply Rs ρ₀)]
      apply ih
      intro R' hR' x
      exact hIso R' (by simp [hR']) x

/-- A worldtube point built by adding the nested offset to its centerline. -/
def worldtubePoint
    (C : Ambient4)
    (rotations : List (Ambient4 → Ambient4))
    (ρ₀ : Ambient4) : Ambient4 :=
  C + nestedApply rotations ρ₀

/-- Conditional constant-radius property of the nested worldtube. -/
theorem nested_worldtube_radius
    (C ρ₀ : Ambient4)
    (rotations : List (Ambient4 → Ambient4))
    (hIso : ∀ R ∈ rotations, ∀ x, ‖R x‖ = ‖x‖) :
    ‖worldtubePoint C rotations ρ₀ - C‖ = ‖ρ₀‖ := by
  simpa [worldtubePoint, add_sub_cancel_left] using
    nested_norm_invariant rotations hIso ρ₀

#print axioms nested_norm_invariant
#print axioms nested_worldtube_radius

end HsHVerification.NestedWorldtubeRadiusInvariant
