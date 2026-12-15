import Mathlib

/-!
# Surface/integration probability factorization audit
Assistant reconstruction from Toxtli & Delaflor (CSCW Companion '26),
"Hidden Profile Decision Making in Multi-Agent LLM Groups", DOI
10.1145/3785651.3831525.

The paper motivates a two-stage description of group decision quality:
information must be surfaced, then integrated. This module checks a precise
probability boundary for a multiplicative shorthand. In a finite uniform
sample space, P(correct) is not generally P(surfaced) * P(correct | surfaced):
that product omits correct outcomes occurring without the defined surfaced
condition. The witness is purely mathematical, not study data or a model run.
-/

namespace HsHVerification.OrsonSurfaceIntegrationFactorization

abbrev Outcome := Fin 3

def surfaced : Finset Outcome := {0, 1}
def correct : Finset Outcome := {0, 2}

def probability (event : Finset Outcome) : ℚ :=
  (event.card : ℚ) / 3

def conditionalProbability
    (event condition : Finset Outcome) : ℚ :=
  ((event ∩ condition).card : ℚ) / (condition.card : ℚ)

theorem correct_probability_is_two_thirds :
    probability correct = 2 / 3 := by
  norm_num [probability, correct]

theorem surfaced_probability_is_two_thirds :
    probability surfaced = 2 / 3 := by
  norm_num [probability, surfaced]

theorem correct_given_surfaced_is_one_half :
    conditionalProbability correct surfaced = 1 / 2 := by
  norm_num [conditionalProbability, correct, surfaced]

/-- A correct outcome can occur outside the sufficient-information condition. -/
theorem correct_outcome_exists_without_surface :
    (correct \\ surfaced).Nonempty := by
  decide

/-- The familiar two-factor product fails unless the missing outside-surface
    contribution is ruled out by an additional assumption. -/
theorem surface_times_conditional_is_not_total_correct_probability :
    probability correct ≠
      probability surfaced * conditionalProbability correct surfaced := by
  norm_num [probability, conditionalProbability, correct, surfaced]

end HsHVerification.OrsonSurfaceIntegrationFactorization
