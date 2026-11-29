import Mathlib
import HsHVerification.AldusHelixPitchSourceFidelity

/-!
# Conditional circular-helix curvature under an explicit pitch convention

Convention: P is axial advance per complete 2π turn, so the rise per
radian is b = P/(2π). This matches the full-turn parameterization used by
the existing NadirHelixSliceGeometry.circularHelix definition and the
AldusHelixPitchSourceFidelity.rise_for_pitch_per_turn theorem.

The curvature formula below is the standard Euclidean circular-helix
formula, treated here as a conditional algebraic definition. These theorems
do not derive that formula from a four-dimensional H(s)H filament, establish
a physical pitch, identify an author of the archived epsilon sketch, or
validate a physical epsilon.

The main result is that at fixed full-turn pitch P, curvature is maximized
at R=P/(2π), with κmax=π/P and minimum curvature radius P/π. Therefore
κmax=1/(2ℓ₀) at the maximizing radius requires P=2πℓ₀, not P=ℓ₀.
-/

namespace HsHVerification.AldusHelixCurvaturePitchConvention

noncomputable section

/-- Euclidean curvature of a circular helix with radius R and
    axial advance P per complete 2π turn. -/
def helixCurvature (R P : ℝ) : ℝ :=
  R / (R ^ 2 + (P / (2 * Real.pi)) ^ 2)

/-- Reciprocal curvature radius under the same full-turn convention. -/
def helixCurvatureRadius (R P : ℝ) : ℝ :=
  (R ^ 2 + (P / (2 * Real.pi)) ^ 2) / R

/-- Squared radial-plus-axial excursion per radian. -/
def helixExcursionSquared (R P : ℝ) : ℝ :=
  R ^ 2 + (P / (2 * Real.pi)) ^ 2

/-- The existing source-fidelity pitch gate says one complete phase turn
    advances by P when the axial coefficient is P/(2π). -/
theorem full_turn_pitch_identity (P φ : ℝ) :
    (P / (2 * Real.pi)) * (φ + 2 * Real.pi)
      - (P / (2 * Real.pi)) * φ = P := by
  exact HsHVerification.AldusHelixPitchSourceFidelity.rise_for_pitch_per_turn P φ

/-- At fixed positive full-turn pitch P, curvature is bounded above by π/P.
    Equality occurs when the radius equals the rise per radian P/(2π). -/
theorem curvature_le_pi_over_full_turn_pitch
    (R P : ℝ) (hR : 0 < R) (hP : 0 < P) :
    helixCurvature R P ≤ Real.pi / P := by
  let b : ℝ := P / (2 * Real.pi)
  have hb : 0 < b := by
    dsimp [b]
    positivity
  have hden : 0 < R ^ 2 + b ^ 2 := by
    positivity
  have htwo : 0 < 2 * b := by
    positivity
  have hbound : R / (R ^ 2 + b ^ 2) ≤ 1 / (2 * b) := by
    apply (div_le_div_iff₀ hden htwo).2
    nlinarith [sq_nonneg (R - b)]
  have hconvert : 1 / (2 * b) = Real.pi / P := by
    dsimp [b]
    field_simp [Real.pi_ne_zero, hP]
    <;> ring
  simpa [helixCurvature, b] using hbound.trans_eq hconvert

/-- The upper bound is attained at R=P/(2π). -/
theorem curvature_attains_pi_over_full_turn_pitch
    (P : ℝ) (hP : 0 < P) :
    helixCurvature (P / (2 * Real.pi)) P = Real.pi / P := by
  let b : ℝ := P / (2 * Real.pi)
  have hb : 0 < b := by
    dsimp [b]
    positivity
  have hb0 : b ≠ 0 := ne_of_gt hb
  have htwo : 2 * b ≠ 0 := ne_of_gt (by positivity)
  have hvalue : b / (b ^ 2 + b ^ 2) = 1 / (2 * b) := by
    field_simp [hb0, htwo]
    <;> ring
  have hconvert : 1 / (2 * b) = Real.pi / P := by
    dsimp [b]
    field_simp [Real.pi_ne_zero, hP]
    <;> ring
  simpa [helixCurvature, b] using hvalue.trans hconvert

/-- With R=P=ℓ₀ and P interpreted as full-turn pitch, the squared
    excursion is ℓ₀²(1+1/(4π²)), not 2ℓ₀². -/
theorem excursion_squared_at_equal_full_turn_pitch (ell : ℝ) :
    helixExcursionSquared ell ell =
      ell ^ 2 * (1 + 1 / (4 * Real.pi ^ 2)) := by
  unfold helixExcursionSquared
  ring

/-- The curvature radius at R=P=ℓ₀ under full-turn pitch is
    ℓ₀(1+1/(4π²)), provided ℓ₀ is nonzero. -/
theorem curvature_radius_at_equal_full_turn_pitch
    (ell : ℝ) (hell : ell ≠ 0) :
    helixCurvatureRadius ell ell =
      ell * (1 + 1 / (4 * Real.pi ^ 2)) := by
  unfold helixCurvatureRadius
  field_simp [Real.pi_ne_zero, hell]
  <;> ring

/-- A squared excursion of 2ℓ₀² requires full-turn pitch magnitude
    |P|=2π|ℓ₀| under the stated formula. -/
theorem sqrt_two_excursion_requires_full_turn_pitch
    (ell P : ℝ)
    (hExcursion : helixExcursionSquared ell P = 2 * ell ^ 2) :
    P ^ 2 = (2 * Real.pi * ell) ^ 2 := by
  unfold helixExcursionSquared at hExcursion
  field_simp [Real.pi_ne_zero] at hExcursion
  nlinarith [hExcursion]

/-- A curvature value 1/(2ℓ₀) at R=ℓ₀ requires full-turn pitch
    magnitude |P|=2π|ℓ₀|. This is a necessary condition, not a physical
    derivation of ℓ₀ or κmax. -/
theorem half_inverse_length_curvature_requires_full_turn_pitch
    (ell P : ℝ) (hell : ell ≠ 0)
    (hCurvature : helixCurvature ell P = 1 / (2 * ell)) :
    P ^ 2 = (2 * Real.pi * ell) ^ 2 := by
  unfold helixCurvature at hCurvature
  field_simp [Real.pi_ne_zero, hell] at hCurvature
  nlinarith [hCurvature]

#print axioms full_turn_pitch_identity
#print axioms curvature_le_pi_over_full_turn_pitch
#print axioms curvature_attains_pi_over_full_turn_pitch
#print axioms excursion_squared_at_equal_full_turn_pitch
#print axioms curvature_radius_at_equal_full_turn_pitch
#print axioms sqrt_two_excursion_requires_full_turn_pitch
#print axioms half_inverse_length_curvature_requires_full_turn_pitch

end

end HsHVerification.AldusHelixCurvaturePitchConvention
