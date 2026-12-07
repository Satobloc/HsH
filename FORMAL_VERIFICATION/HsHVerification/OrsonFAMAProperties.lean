import Mathlib

/-!
# Forgetting-aware memory score: conditional arithmetic properties

Primary source: Md Nayem Uddin et al., "From Recall to Forgetting:
Benchmarking Long-Term Memory for Personalized Agents," Findings of ACL 2026,
pp. 26814–26841, §4.2. The paper defines
FAMA = max(0, MPA - lambda * (1 - FAA)) and
lambda = N_forget / (N_presence + N_forget), per question.

This module uses exact rational arithmetic because the source defines MPA,
FAA, and lambda as ratios of finite criterion counts. It formalizes only
arithmetic consequences of the published definition. It does not validate
the benchmark, its LLM judges, its conversation-generation pipeline, or the
interpretation of FAMA as a measure of cognition.
-/

namespace HsHVerification.OrsonFAMAProperties

/-- Per-question forgetting weight from the published criterion counts. -/
def forgettingWeight (nPresence nForget : ℕ) : ℚ :=
  (nForget : ℚ) / ((nPresence + nForget : ℕ) : ℚ)

/-- The forgetting weight is nonnegative, including the zero-denominator
    convention of rational division; the source itself does not specify that
    zero-total-criteria case. -/
theorem forgettingWeight_nonneg (nPresence nForget : ℕ) :
    0 ≤ forgettingWeight nPresence nForget := by
  unfold forgettingWeight
  positivity

/-- A positive presence-criterion count makes the source-defined denominator
    positive and the forgetting weight strictly less than one. -/
theorem forgettingWeight_lt_one (nPresence nForget : ℕ)
    (hPresence : 0 < nPresence) :
    forgettingWeight nPresence nForget < 1 := by
  unfold forgettingWeight
  have hdenNat : 0 < nPresence + nForget := by omega
  have hden : 0 < ((nPresence + nForget : ℕ) : ℚ) := by
    exact_mod_cast hdenNat
  rw [div_lt_one hden]
  exact_mod_cast (show nForget < nPresence + nForget by omega)

/-- The source-defined per-question FAMA expression. -/
def fama (mpa faa lambda : ℚ) : ℚ :=
  max 0 (mpa - lambda * (1 - faa))

/-- Clipping at zero makes FAMA nonnegative for all rational inputs. -/
theorem fama_nonneg (mpa faa lambda : ℚ) :
    0 ≤ fama mpa faa lambda := by
  unfold fama
  exact le_max_left _ _

/-- Under the source's unit-interval score domain and nonnegative weight,
    FAMA cannot exceed one. -/
theorem fama_le_one
    (mpa faa lambda : ℚ)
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
    (mpa₁ mpa₂ faa lambda : ℚ)
    (h : mpa₁ ≤ mpa₂) :
    fama mpa₁ faa lambda ≤ fama mpa₂ faa lambda := by
  unfold fama
  apply max_le_max
  · exact le_rfl
  · linarith

/-- FAMA is nondecreasing in forgetting-absence accuracy when the forgetting
    weight is nonnegative. -/
theorem fama_mono_faa
    (mpa faa₁ faa₂ lambda : ℚ)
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
    (mpa faa lambda₁ lambda₂ : ℚ)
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

/-- Exact rational smoke run: lambda=2/5, FAMA=3/5, and a clipped zero. -/
#eval (forgettingWeight 3 2, fama (4 / 5) (1 / 2) (2 / 5),
  fama (1 / 10) 0 (2 / 5))

#print axioms forgettingWeight_lt_one
#print axioms fama_nonneg
#print axioms fama_le_one
#print axioms fama_mono_mpa
#print axioms fama_mono_faa
#print axioms fama_antitone_lambda

end HsHVerification.OrsonFAMAProperties
