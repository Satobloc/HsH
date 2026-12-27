import Mathlib

/-!
# Indistinguishability of correctness from answer-distribution-only signals

Source: Kim, Lee & Lee, "Agreement Is Not Truth: Characterizing and
Controlling Consistent-but-Wrong Reasoning in LLMs," EMNLP 2026,
Theorem 1 and Corollary 1, pp. 14484–14495
(ACL Anthology ID 2026.emnlp-main.631).

Assistant reconstruction of the deterministic extensional core:
if two labeled task instances expose exactly the same answer distribution,
then a certifier whose only input is that distribution must return the
same accept/abstain decision and the same modal answer for both. If the
modal answer is correct on one instance and wrong on the other, acceptance
necessarily errs on the second.

This module does not formalize the paper's finite-sample empirical
signature grouping, its wrong-mode-share probability bound, Learn-then-Test
calibration, or any empirical model result. It does not establish that a
particular deployed model or benchmark contains exact equal-distribution
pairs. No model calls or trials are represented.
-/

namespace HsHVerification.OrsonAnswerDistributionIndistinguishability

/-- A task instance carries an observable answer distribution and a
    separately specified gold answer. -/
structure TaskInstance (Distribution Answer : Type*) where
  answerDistribution : Distribution
  gold : Answer
  deriving DecidableEq, Repr

/-- An SC-only certifier sees the distribution and either accepts or
    abstains. On acceptance it commits to the distribution's mode. -/
def scOnlyPrediction {Distribution Answer : Type*}
    (certify : Distribution → Bool)
    (mode : Distribution → Answer)
    (task : TaskInstance Distribution Answer) : Option Answer :=
  if certify task.answerDistribution then
    some (mode task.answerDistribution)
  else
    none

/-- Exact equal-distribution inputs force identical SC-only outputs. -/
theorem same_distribution_same_decision
    {Distribution Answer : Type*}
    (certify : Distribution → Bool)
    (mode : Distribution → Answer)
    (left right : TaskInstance Distribution Answer)
    (hDistribution : left.answerDistribution = right.answerDistribution) :
    scOnlyPrediction certify mode left =
      scOnlyPrediction certify mode right := by
  simp [scOnlyPrediction, hDistribution]

/-- If the shared modal answer is correct for the first task but wrong
    for the second, any SC-only rule that accepts the shared distribution
    is correct on the first and wrong on the second. -/
theorem accepted_indistinguishable_pair_has_opposite_correctness
    {Distribution Answer : Type*}
    (certify : Distribution → Bool)
    (mode : Distribution → Answer)
    (left right : TaskInstance Distribution Answer)
    (hDistribution : left.answerDistribution = right.answerDistribution)
    (hAccept : certify left.answerDistribution = true)
    (hModeCorrect : mode left.answerDistribution = left.gold)
    (hModeWrong : mode right.answerDistribution ≠ right.gold) :
    scOnlyPrediction certify mode left = some left.gold ∧
      scOnlyPrediction certify mode right ≠ some right.gold := by
  have hAcceptRight : certify right.answerDistribution = true := by
    rw [← hDistribution]
    exact hAccept
  have hModeRight : mode right.answerDistribution = left.gold := by
    rw [← hDistribution]
    exact hModeCorrect
  have hGoldNe : left.gold ≠ right.gold := by
    intro hEq
    apply hModeWrong
    calc
      mode right.answerDistribution = left.gold := hModeRight
      _ = right.gold := hEq
  constructor
  · simp [scOnlyPrediction, hAccept, hModeCorrect]
  · simp [scOnlyPrediction, hAcceptRight, hModeRight, hGoldNe]

#print axioms same_distribution_same_decision
#print axioms accepted_indistinguishable_pair_has_opposite_correctness

end HsHVerification.OrsonAnswerDistributionIndistinguishability
