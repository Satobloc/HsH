import Mathlib

/-!
# SAT-O O1: phase-locking kinematics

The archived O1 ansatz assigns a wavenumber k_i and phase phi_i to each
transverse coordinate. Its phase-locking paragraph quantizes the constant
offset phi_i - phi_j, but does not state a condition on the wavenumbers.

This module formalizes the conditional statement that a *persistent constant
relative phase along the full affine parameter* requires equal wavenumbers.
It does not decide whether the historical phrase "phase-locked" intended this
continuous-time meaning or a weaker sampled/periodic relation.
-/

namespace HsHVerification.SATO1PhaseLocking

/-- Phase of one transverse mode along the common affine parameter. -/
def modePhase (k phi lambda : ℝ) : ℝ := k * lambda + phi

/-- Relative phase of two modes evaluated at the same affine parameter. -/
def relativePhase
    (k₁ k₂ phi₁ phi₂ lambda : ℝ) : ℝ :=
  modePhase k₁ phi₁ lambda - modePhase k₂ phi₂ lambda

/-- The relative phase changes by (k₁-k₂) times the parameter increment. -/
theorem relativePhase_drift
    (k₁ k₂ phi₁ phi₂ lambda₁ lambda₂ : ℝ) :
    relativePhase k₁ k₂ phi₁ phi₂ lambda₂ -
      relativePhase k₁ k₂ phi₁ phi₂ lambda₁ =
      (k₁ - k₂) * (lambda₂ - lambda₁) := by
  simp [relativePhase, modePhase]
  ring

/-- If relative phase is constant for every affine-parameter value, the
    two wavenumbers must be equal. -/
theorem persistent_constant_phase_requires_equal_wavenumbers
    (k₁ k₂ phi₁ phi₂ delta : ℝ)
    (hlock : ∀ lambda : ℝ,
      relativePhase k₁ k₂ phi₁ phi₂ lambda = delta) :
    k₁ = k₂ := by
  have h0 := hlock 0
  have h1 := hlock 1
  simp [relativePhase, modePhase] at h0 h1
  linarith

/-- Equal wavenumbers make the relative phase exactly the constant initial
    offset, so the quantized offset condition can then persist. -/
theorem equal_wavenumbers_give_constant_relative_phase
    (k phi₁ phi₂ lambda : ℝ) :
    relativePhase k k phi₁ phi₂ lambda = phi₁ - phi₂ := by
  simp [relativePhase, modePhase]
  ring

#print axioms relativePhase_drift
#print axioms persistent_constant_phase_requires_equal_wavenumbers
#print axioms equal_wavenumbers_give_constant_relative_phase

end HsHVerification.SATO1PhaseLocking
