import Mathlib

/-!
SAT scalar / unit-flow Lagrangian audit.

Historical source:
  Satobloc/SAT_THEORY_ARCHIVE_2023-25/
  2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt
  Git blob: 9d5db44f16f1f2d853332efd8d91995a37e8d394

The source writes the interaction
  beta * (partial_mu Theta4) * (nabla^mu U^nu) * U_nu
alongside the unit-timelike constraint U_mu U^mu = -1.

In a metric-compatible connection this contraction is
  (beta/2) * partial_mu Theta4 * nabla^mu (U_nu U^nu).
Thus it vanishes on fields satisfying the differentiated unit constraint.
After integration by parts it is a boundary term minus
  (beta/2) * (U_nu U^nu + 1) * box(Theta4),
which can be absorbed into a freely varying local multiplier field,
up to the remaining field-independent total-divergence term.

This module formalizes only the finite-dimensional, pointwise algebraic
consequence and the multiplier-coefficient rearrangement. It does not
formalize covariant differentiation, boundary conditions, the full
Euler-Lagrange system, a 4D worldtube geometry, or physical validity.
-/

namespace HsHVerification.SATTheta4UnitFlow

variable {ι : Type*} [Fintype ι]

/-- Derivative of the diagonal-metric norm of a vector field in one
    coordinate direction, in an orthonormal diagonal frame. -/
def normDerivative (eps U : ι → ℝ) (dU : ι → ι → ℝ) (mu : ι) : ℝ :=
  2 * ∑ nu, eps nu * U nu * dU mu nu

/-- The archived beta interaction, represented in an orthonormal
    diagonal frame with metric signs eps. -/
def betaCoupling (eps dTheta U : ι → ℝ)
    (dU : ι → ι → ℝ) (beta : ℝ) : ℝ :=
  beta * ∑ mu, eps mu * dTheta mu *
    (∑ nu, eps nu * dU mu nu * U nu)

/-- If the differentiated unit-norm constraint vanishes in every
    coordinate direction, the archived beta coupling vanishes. -/
theorem beta_coupling_vanishes_on_unit_constraint
    (eps dTheta U : ι → ℝ) (dU : ι → ι → ℝ) (beta : ℝ)
    (hUnitDerivative : ∀ mu, normDerivative eps U dU mu = 0) :
    betaCoupling eps dTheta U dU beta = 0 := by
  have hProjection : ∀ mu, (∑ nu, eps nu * dU mu nu * U nu) = 0 := by
    intro mu
    have h := hUnitDerivative mu
    have h' : (2 : ℝ) * (∑ nu, eps nu * U nu * dU mu nu) = 0 := by
      simpa [normDerivative] using h
    rcases mul_eq_zero.mp h' with htwo | hsum
    · norm_num at htwo
    · exact hsum
  simp [betaCoupling, hProjection]

/-- The bulk multiplier coefficient after integration by parts can
    be rewritten by redefining the local constraint multiplier.
    The boundary-term step itself is not formalized here. -/
theorem beta_multiplier_redefinition
    (lambda beta boxTheta constraint : ℝ) :
    lambda * constraint - (beta / 2) * boxTheta * constraint =
      (lambda - (beta / 2) * boxTheta) * constraint := by
  ring

end HsHVerification.SATTheta4UnitFlow
