import Mathlib

/-!
# Uniform reduction limits over a frozen parameter domain

This module formalizes one conditional requirement for a finite-core model
claimed to recover a declared centerline/standard limit.

The parameter type is abstract. The natural-number index is only a mathematical
sequence index; it is not assigned a physical thickness, scale, or unit.
No physical map, dataset, instrument, or H(s)H equation is instantiated here.

The key result is that uniform convergence over one fixed parameter domain
controls every parameter path through that domain. Pointwise convergence is a
weaker, separately defined condition and is not silently substituted for the
uniform condition.
-/

namespace HsHVerification.UniformReductionLimitGate

/-- Uniform convergence of an observable family over a fixed parameter domain. -/
def UniformlyConverges
    {Θ Y : Type*} [PseudoMetricSpace Y]
    (F : ℕ → Θ → Y)
    (F₀ : Θ → Y) : Prop :=
  ∀ δ : ℝ, 0 < δ →
    ∀ᶠ n : ℕ in Filter.atTop, ∀ θ : Θ, dist (F n θ) (F₀ θ) < δ

/-- Pointwise convergence on the same parameter domain. -/
def PointwiseConverges
    {Θ Y : Type*} [PseudoMetricSpace Y]
    (F : ℕ → Θ → Y)
    (F₀ : Θ → Y) : Prop :=
  ∀ θ : Θ, ∀ δ : ℝ, 0 < δ →
    ∀ᶠ n : ℕ in Filter.atTop, dist (F n θ) (F₀ θ) < δ

/-- Uniform convergence implies pointwise convergence. -/
theorem uniform_implies_pointwise
    {Θ Y : Type*} [PseudoMetricSpace Y]
    (F : ℕ → Θ → Y)
    (F₀ : Θ → Y)
    (h : UniformlyConverges F F₀) :
    PointwiseConverges F F₀ := by
  intro θ δ hδ
  filter_upwards [h δ hδ] with n hn
  exact hn θ

/-- Uniform convergence controls every parameter path in the frozen domain:
the limit remains valid even when the parameter value varies with the sequence
index. -/
theorem uniform_limit_controls_parameter_path
    {Θ Y : Type*} [PseudoMetricSpace Y]
    (F : ℕ → Θ → Y)
    (F₀ : Θ → Y)
    (θ : ℕ → Θ)
    (h : UniformlyConverges F F₀) :
    ∀ δ : ℝ, 0 < δ →
      ∀ᶠ n : ℕ in Filter.atTop, dist (F n (θ n)) (F₀ (θ n)) < δ := by
  intro δ hδ
  filter_upwards [h δ hδ] with n hn
  exact hn (θ n)

end HsHVerification.UniformReductionLimitGate

#print axioms HsHVerification.UniformReductionLimitGate.uniform_implies_pointwise
#print axioms HsHVerification.UniformReductionLimitGate.uniform_limit_controls_parameter_path
