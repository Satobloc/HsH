import Mathlib

/-!
Source-grounded design formalization for:
Li et al., "Improving Group Deliberation through AI-Guided Self-Reflection",
arXiv:2610.37862v1 (2026-10-27).

The paper's three-person discussion groups were formed from participants in
the same experimental condition. The AI interaction occurred before the
human-only group discussion. The three conditions are AIR, static reflection,
and control.

This module formalizes:
* an exact three-member weighted-mean identity, assuming all three member
  means are defined and the total message count is nonzero; and
* a finite support counterexample: observing only the three homogeneous
  group assignments cannot identify potential outcomes for a mixed assignment.

It does NOT formalize the paper's observed treatment effects, validate its
causal assumptions, or establish a general property of human or LLM cognition.
The mixed-assignment result is a design-support theorem, not an empirical
finding or a P1 protocol amendment.
-/

namespace HsHVerification.HumanGroupDeliberationSupport

/-- For three members with defined member means, the message-weighted
    group mean minus the equal-member mean is the pairwise count-score
    concordance sum divided by three times the total message count. -/
theorem three_member_weighted_mean_difference_eq_pairwise_concordance
    (n₁ n₂ n₃ q₁ q₂ q₃ : ℝ)
    (hN : n₁ + n₂ + n₃ ≠ 0) :
    (n₁ * q₁ + n₂ * q₂ + n₃ * q₃) / (n₁ + n₂ + n₃)
      - (q₁ + q₂ + q₃) / 3
    =
    ((n₁ - n₂) * (q₁ - q₂)
      + (n₁ - n₃) * (q₁ - q₃)
      + (n₂ - n₃) * (q₂ - q₃))
      / (3 * (n₁ + n₂ + n₃)) := by
  have hDen : 3 * (n₁ + n₂ + n₃) ≠ 0 := by
    exact mul_ne_zero (by norm_num) hN
  field_simp [hN, hDen]
  ring

/-- The study's three pre-deliberation conditions. -/
inductive Condition
  | air
  | staticReflection
  | control
  deriving DecidableEq, Repr

/-- A treatment assignment to the three members of one discussion group. -/
abbrev Assignment := Fin 3 → Condition

/-- A computable flag for the three-member homogeneous-assignment support. -/
def homogeneousFlag (a : Assignment) : Bool :=
  decide (a 0 = a 1 ∧ a 1 = a 2)

/-- Every member receives the same pre-deliberation condition. -/
def Homogeneous (a : Assignment) : Prop :=
  homogeneousFlag a = true

/-- One mixed assignment: one member receives AIR and two receive control. -/
def mixedAssignment : Assignment :=
  fun i => if i = 0 then Condition.air else Condition.control

/-- An outcome model constant across all group compositions. -/
def constantOutcome : Assignment → ℕ :=
  fun _ => 0

/-- A second outcome model that agrees on homogeneous assignments but
    differs on mixed compositions. This is a logical counterexample only. -/
def compositionSensitiveOutcome (a : Assignment) : ℕ :=
  if homogeneousFlag a then 0 else 1

theorem mixed_assignment_is_not_homogeneous :
    ¬ Homogeneous mixedAssignment := by
  change homogeneousFlag mixedAssignment ≠ true
  simp [homogeneousFlag, mixedAssignment]

/-- Two potential-outcome functions can agree on every assignment represented
    by the study's three homogeneous treatment arms while disagreeing on a
    mixed AIR/control assignment. Thus mixed-composition spillover outcomes
    are not identified by homogeneous-arm support alone. -/
theorem homogeneous_support_does_not_identify_mixed_outcome :
    (∀ a : Assignment, Homogeneous a →
      constantOutcome a = compositionSensitiveOutcome a)
      ∧ constantOutcome mixedAssignment ≠
        compositionSensitiveOutcome mixedAssignment := by
  constructor
  · intro a ha
    change homogeneousFlag a = true at ha
    simp [constantOutcome, compositionSensitiveOutcome, ha]
  · have hm : homogeneousFlag mixedAssignment = false := by
      simp [homogeneousFlag, mixedAssignment]
    simp [constantOutcome, compositionSensitiveOutcome, hm]


/-- For any nonempty finite group, the difference between a message-weighted
    mean of member scores and the equal-member mean is exactly the centered
    message-count/score cross-product divided by total message count.

    Message counts are natural numbers, so negative weights are excluded.
    The theorem assumes a defined score for every included member and a
    nonzero total message count. It is an algebraic aggregation identity,
    not a measured effect or a causal claim. -/
theorem finite_message_weighted_mean_minus_member_mean_eq_centered_count_score
    (k : ℕ) (hk : 0 < k)
    (messageCount : Fin k → ℕ)
    (memberScore : Fin k → ℝ)
    (hTotal : (∑ i : Fin k, messageCount i) ≠ 0) :
    (∑ i : Fin k, (messageCount i : ℝ) * memberScore i) /
        (∑ i : Fin k, (messageCount i : ℝ))
      - (∑ i : Fin k, memberScore i) / (k : ℝ)
    =
    (∑ i : Fin k,
      ((messageCount i : ℝ) -
        (∑ j : Fin k, (messageCount j : ℝ)) / (k : ℝ)) *
        memberScore i) /
      (∑ i : Fin k, (messageCount i : ℝ)) := by
  have hkR : (k : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hk)
  have hTotalR : (∑ i : Fin k, (messageCount i : ℝ)) ≠ 0 := by
    exact_mod_cast hTotal
  have hCentered :
      (∑ i : Fin k,
        ((messageCount i : ℝ) -
          (∑ j : Fin k, (messageCount j : ℝ)) / (k : ℝ)) *
          memberScore i)
      =
      (∑ i : Fin k, (messageCount i : ℝ) * memberScore i)
        - ((∑ j : Fin k, (messageCount j : ℝ)) / (k : ℝ)) *
          (∑ i : Fin k, memberScore i) := by
    simp_rw [sub_mul]
    rw [Finset.sum_sub_distrib, Finset.mul_sum]
  rw [hCentered]
  field_simp [hTotalR, hkR] <;> ring

#eval (constantOutcome mixedAssignment,
  compositionSensitiveOutcome mixedAssignment)

#print axioms three_member_weighted_mean_difference_eq_pairwise_concordance
#print axioms homogeneous_support_does_not_identify_mixed_outcome
#print axioms finite_message_weighted_mean_minus_member_mean_eq_centered_count_score

end HsHVerification.HumanGroupDeliberationSupport
