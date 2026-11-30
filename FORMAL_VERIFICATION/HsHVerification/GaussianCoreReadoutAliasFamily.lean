import HsHVerification.GaussianCoreReadoutAlias

/-!
# Multi-instrument Gaussian core/readout variance alias

This module generalizes the existing two-instrument common-shift result to
an arbitrary nonempty family of instruments.  Each instrument has its own
unfixed readout-blur variance, while the core variance is shared.

The theorem is conditional on one positive shift being smaller than every
instrument's blur variance.  For a finite family of strictly positive blur
variances such a shift exists by a finite-minimum argument; that separate
existence lemma is not asserted here.

This is algebra about the encoded additive-variance model only.  It does not
establish Gaussian instrument kernels, physical calibration, or an H(s)H
worldtube thickness.
-/

namespace HsHVerification.GaussianCoreReadoutAlias

/-- The complete vector of observed variances for an indexed instrument
family with one shared core variance and independently free blur variances. -/
def familyVarianceMap {ι : Type*} (coreVariance : ℝ)
    (blurVariance : ι → ℝ) : ι → ℝ :=
  fun j => observedVariance coreVariance (blurVariance j)

/-- A common shift preserves every instrument's observed variance, for any
index type and without assuming a finite number of instruments. -/
theorem family_common_shift_alias
    {ι : Type*} (coreVariance δ : ℝ) (blurVariance : ι → ℝ) :
    familyVarianceMap coreVariance blurVariance =
      familyVarianceMap (coreVariance + δ)
        (fun j => blurVariance j - δ) := by
  funext j
  simp [familyVarianceMap, observedVariance]
  ring

/-- If the instrument family is nonempty and one positive shift is smaller
than every free blur variance, then the shifted parameterization remains
positive, changes the shared core variance, and leaves the entire observation
family unchanged. -/
theorem positive_family_alias
    {ι : Type*} [Nonempty ι]
    (coreVariance δ : ℝ) (blurVariance : ι → ℝ)
    (hcore : 0 < coreVariance)
    (hδ : 0 < δ)
    (hblur : ∀ j, δ < blurVariance j) :
    familyVarianceMap coreVariance blurVariance =
      familyVarianceMap (coreVariance + δ)
        (fun j => blurVariance j - δ) ∧
    0 < coreVariance + δ ∧
    (∀ j, 0 < blurVariance j - δ) ∧
    (∃ j, 0 < blurVariance j) ∧
    coreVariance ≠ coreVariance + δ := by
  refine ⟨family_common_shift_alias coreVariance δ blurVariance,
    ?_, ?_, ?_, ?_⟩
  · linarith
  · intro j
    linarith [hblur j]
  · obtain ⟨j⟩ := ‹Nonempty ι›
    exact ⟨j, lt_trans hδ (hblur j)⟩
  · intro hEq
    linarith

#print axioms family_common_shift_alias
#print axioms positive_family_alias

end HsHVerification.GaussianCoreReadoutAlias
