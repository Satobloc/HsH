import Mathlib

/-!
Source-bounded algebraic formalization of the three-member message-weighted
versus equal-member-weighted group-score identity recorded in HsH issue #2907.

The member weights are positive real abstractions of scored-message counts.
Each member score is assumed to be defined, so zero-message members are outside
this module's domain. The formalization checks only the algebra under these
conditions. It does not resolve the paper's reported missing-DQI handling,
validate the source transcription, or establish any empirical treatment effect.
-/

namespace HsHVerification.GroupAggregationIdentity

noncomputable section

def messageWeightedGroupScore
    (n1 n2 n3 q1 q2 q3 : ℝ) : ℝ :=
  (n1 * q1 + n2 * q2 + n3 * q3) / (n1 + n2 + n3)

def equalMemberGroupScore (q1 q2 q3 : ℝ) : ℝ :=
  (q1 + q2 + q3) / 3

def pairwiseCountScoreConcordanceNumerator
    (n1 n2 n3 q1 q2 q3 : ℝ) : ℝ :=
  (n1 - n2) * (q1 - q2) +
    (n1 - n3) * (q1 - q3) +
    (n2 - n3) * (q2 - q3)

theorem message_member_difference_identity
    (n1 n2 n3 q1 q2 q3 : ℝ)
    (hn1 : 0 < n1) (hn2 : 0 < n2) (hn3 : 0 < n3) :
    messageWeightedGroupScore n1 n2 n3 q1 q2 q3 -
        equalMemberGroupScore q1 q2 q3 =
      pairwiseCountScoreConcordanceNumerator n1 n2 n3 q1 q2 q3 /
        (3 * (n1 + n2 + n3)) := by
  unfold messageWeightedGroupScore equalMemberGroupScore
    pairwiseCountScoreConcordanceNumerator
  have hTotal : n1 + n2 + n3 ≠ 0 := by
    linarith
  have hThree : (3 : ℝ) ≠ 0 := by
    norm_num
  field_simp [hTotal, hThree]
  ring

theorem message_member_equal_iff_zero_concordance
    (n1 n2 n3 q1 q2 q3 : ℝ)
    (hn1 : 0 < n1) (hn2 : 0 < n2) (hn3 : 0 < n3) :
    messageWeightedGroupScore n1 n2 n3 q1 q2 q3 =
        equalMemberGroupScore q1 q2 q3 ↔
      pairwiseCountScoreConcordanceNumerator n1 n2 n3 q1 q2 q3 = 0 := by
  have hTotal : n1 + n2 + n3 ≠ 0 := by
    linarith
  have hDen : 3 * (n1 + n2 + n3) ≠ 0 := by
    exact mul_ne_zero (by norm_num) hTotal
  have hDiff :=
    message_member_difference_identity n1 n2 n3 q1 q2 q3 hn1 hn2 hn3
  constructor
  · intro hEqual
    have hZero :
        messageWeightedGroupScore n1 n2 n3 q1 q2 q3 -
          equalMemberGroupScore q1 q2 q3 = 0 :=
      sub_eq_zero.mpr hEqual
    rw [hDiff] at hZero
    exact (div_eq_zero_iff.mp hZero).resolve_right hDen
  · intro hConcordance
    apply sub_eq_zero.mp
    rw [hDiff]
    simp [hConcordance]

theorem equal_counts_imply_equal_group_scores
    (n q1 q2 q3 : ℝ) (hn : 0 < n) :
    messageWeightedGroupScore n n n q1 q2 q3 =
      equalMemberGroupScore q1 q2 q3 := by
  unfold messageWeightedGroupScore equalMemberGroupScore
  have hTotal : n + n + n ≠ 0 := by
    linarith
  have hThree : (3 : ℝ) ≠ 0 := by
    norm_num
  field_simp [hTotal, hThree]
  ring

#print axioms message_member_difference_identity
#print axioms message_member_equal_iff_zero_concordance
#print axioms equal_counts_imply_equal_group_scores

end

end HsHVerification.GroupAggregationIdentity
