import Mathlib

/-!
# Forgetting-aware memory score: conditional arithmetic properties

Primary source: Md Nayem Uddin et al., "From Recall to Forgetting:
Benchmarking Long-Term Memory for Personalized Agents," Findings of ACL 2026,
pp. 26814–26841, especially §4.2. The paper defines
FAMA = max(0, MPA - lambda * (1 - FAA)) and
lambda = N_forget / (N_presence + N_forget), per question.

This module formalizes only arithmetic consequences of that published
definition. It does not validate the benchmark, its LLM judges, its
conversation-generation pipeline, or the interpretation of FAMA as a
measure of cognition. Inputs MPA and FAA are abstract real-valued scores.
-/

namespace HsHVerification.OrsonFAMAProperties

/-- Per-question forgetting weight from the published criterion counts. -/
noncomputable def forgettingWeight (nPresence nForget : ℕ) : ℝ :=
  (nForget : ℝ) / ((nPresence + nForget : ℕ) : ℝ)

/-- The forgetting weight is nonnegative. -/
theorem forgettingWeight_nonneg (nPresence nForget : ℕ) :
    0 ≤ forgettingWeight nPresence nForget := by
  unfold forgettingWeight
  positivity

/-- A positive presence-criterion count makes the denominator positive. -/
theorem forgettingWeight_lt_one (nPresence nForget : ℕ)
    (hPresence : 0 < nPresence) :
    forgettingWeight nPresence nForget < 1 := by
  unfold forgettingWeight
  have hdenNat : 0 < nPresence + nForget := by omega
  have hden : 0 < ((nPresence + nForget : ℕ) : ℝ) := by
    exact_mod_cast hdenNat
  rw [div_lt_one hden]
  exact_mod_cast (show nForget < nPresence + nForget by omega)

/-- The source-defined per-question FAMA expression. -/
def fama (mpa faa lambda : ℝ) : ℝ :=
  max 0 (mpa - lambda * (1 - faa))

/-- Clipping at zero makes FAMA nonnegative for all real inputs. -/
theorem fama_nonneg (mpa faa lambda : ℝ) :
    0 ≤ fama mpa faa lambda := by
  unfold fama
  exact le_max_left _ _

/-- Under the source's unit-interval score domain and nonnegative weight,
    FAMA cannot exceed one. -/
theorem fama_le_one
    (mpa faa lambda : ℝ)
    (hMpa : mpa ≤ 1)
    (hFaa : faa ≤ 1)
    (hLambda : 0 ≤ lambda) :
    fama mpa faa lambda ≤ 1 := by
  unfold fama
  apply max_le
  · norm_num
  · have hPenalty : 0 ≤ lambda * (1 - faa) :=
      mul_nonneg hLambda (sub_nonneg.mpr hFaa)
    linarith

/-- FAMA is nondecreasing in memory-presence accuracy, holding the other
    quantities fixed. -/
theorem fama_mono_mpa
    (mpa₁ mpa₂ faa lambda : ℝ)
    (h : mpa₁ ≤ mpa₂) :
    fama mpa₁ faa lambda ≤ fama mpa₂ faa lambda := by
  unfold fama
  apply max_le_max
  · exact le_rfl
  · linarith

/-- FAMA is nondecreasing in forgetting-absence accuracy when the forgetting
    weight is nonnegative. -/
theorem fama_mono_faa
    (mpa faa₁ faa₂ lambda : ℝ)
    (hLambda : 0 ≤ lambda)
    (h : faa₁ ≤ faa₂) :
    fama mpa faa₁ lambda ≤ fama mpa faa₂ lambda := by
  unfold fama
  apply max_le_max
  · exact le_rfl
  · have hPenalty :
        lambda * (1 - faa₂) ≤ lambda * (1 - faa₁) :=
      mul_le_mul_of_nonneg_left (sub_le_sub_left h 1) hLambda
    linarith

/-- Increasing the forgetting weight cannot increase FAMA when FAA is at
    most one. -/
theorem fama_antitone_lambda
    (mpa faa lambda₁ lambda₂ : ℝ)
    (hFaa : faa ≤ 1)
    (h : lambda₁ ≤ lambda₂) :
    fama mpa faa lambda₂ ≤ fama mpa faa lambda₁ := by
  unfold fama
  apply max_le_max
  · exact le_rfl
  · have hPenalty :
        lambda₁ * (1 - faa) ≤ lambda₂ * (1 - faa) :=
      mul_le_mul_of_nonneg_right h (sub_nonneg.mpr hFaa)
    linarith

end HsHVerification.OrsonFAMAProperties
