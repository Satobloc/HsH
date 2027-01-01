import Mathlib

/-!
# A06 constant-affine parameter scaling

Conditional algebraic consequence of the displayed A06 path action in
SAT_HSH_EQUATION_REFERENCE.txt.

Assume an orientation-preserving constant reparameterization λ = a u with
a > 0, so dλ = a du and H_{λλ} = a⁻² H_{uu}. The squared bending norm
therefore scales by a⁻⁴, while the measure contributes a. The potential
terms, if composed with λ = a u, acquire the measure factor a.

These lemmas check only the resulting coefficient algebra. They do not
formalize the chain rule, boundary conditions, source transcription,
geometric fidelity, or physical interpretation of A06.
-/

namespace HsHVerification.A06ParameterScaling

/-- The bending contribution acquires a⁻³ under λ = a u,
assuming the second derivative scales as a⁻². -/
theorem bending_action_coefficient_scale
    (κ a q : ℝ) (ha : 0 < a) :
    a * (κ / 2) * (q / a ^ 4) = (κ / 2) * q / a ^ 3 := by
  field_simp [ne_of_gt ha]

/-- A measure-weighted potential coefficient scales as a, so its ratio
to the bending coefficient scales as a⁴. -/
theorem potential_to_bending_ratio_scale
    (p κ a : ℝ) (ha : 0 < a) (hκ : κ ≠ 0) :
    (a * p) / (κ / a ^ 3) = a ^ 4 * (p / κ) := by
  field_simp [ne_of_gt ha, hκ]

#print axioms bending_action_coefficient_scale
#print axioms potential_to_bending_ratio_scale

end HsHVerification.A06ParameterScaling

namespace HsHVerification.A06ParameterScaling

/-- At a point of a smooth reparameterization λ = φ(u), write
p = φ'(u) ≠ 0 and q = φ''(u). The encoded chain-rule relations are
H_u = p H_λ and H_uu = q H_λ + p² H_λλ. Eliminating H_λ gives
H_λλ = (H_uu - (q/p) H_u) / p².

This theorem checks the algebraic elimination only; it does not prove
the analytic chain rule or regularity assumptions. -/
theorem second_derivative_reparameterization
    (p q hu huu hl hll : ℝ) (hp : p ≠ 0)
    (h1 : hu = p * hl)
    (h2 : huu = q * hl + p ^ 2 * hll) :
    hll = (huu - (q / p) * hu) / p ^ 2 := by
  rw [h1, h2]
  field_simp [hp] <;> ring

/-- The scalar bending-density identity induced by the same local
reparameterization. For an orientation-preserving change (p > 0),
dλ = p du and the action density becomes κ/(2 p³) times the square of
H_uu - (q/p) H_u. The algebraic identity below only requires p ≠ 0.

The scalar component is used here; a vector-valued norm identity follows
componentwise but is not formalized by this declaration. -/
theorem bending_density_reparameterization
    (κ p q hu huu hl hll : ℝ) (hp : p ≠ 0)
    (h1 : hu = p * hl)
    (h2 : huu = q * hl + p ^ 2 * hll) :
    p * (κ / 2) * hll ^ 2 =
      (κ / (2 * p ^ 3)) * (huu - (q / p) * hu) ^ 2 := by
  have hcurv : huu - (q / p) * hu = p ^ 2 * hll := by
    rw [h1, h2]
    field_simp [hp] <;> ring
  rw [hcurv]
  field_simp [hp] <;> ring

#print axioms second_derivative_reparameterization
#print axioms bending_density_reparameterization

end HsHVerification.A06ParameterScaling
