import Mathlib

/-!
# Three-member group-DQI aggregation identity

Source context: Ravel h1230:s4, HsH issue #2907, auditing arXiv:2610.37862v1
(Table 6 and Appendix G.3).

For three members, let `nᵢ` be the number of relevant/scored messages and
`qᵢ` the member's mean message score. This module formalizes the exact
difference between message-weighted group aggregation and equal-member
aggregation.

The theorem is conditional on all three `qᵢ` being defined and on a nonzero
total scored-message count. It does not resolve the paper's four participants
with no relevant messages or the paper's unstated handling of undefined
member-level DQI values in the sensitivity model.

This is an algebraic measurement/aggregation identity, not a physical model,
causal proof, raw-data reanalysis, or validation of the paper's empirical
results. The paper's AI Reflector interaction precedes the discussion; the
three-person group deliberations themselves are human-only. This is not an
LLM-agent-in-the-group experiment.
-/

namespace HsHVerification.RavelGroupAggregationIdentity

variable {K : Type*} [Field K] [CharZero K]

/-- Message-weighted mean across three members. -/
def messageWeighted (n₁ n₂ n₃ : ℕ) (q₁ q₂ q₃ : K) : K :=
  ((n₁ : K) * q₁ + (n₂ : K) * q₂ + (n₃ : K) * q₃) /
    ((n₁ : K) + (n₂ : K) + (n₃ : K))

/-- Equal-member mean across three defined member-level scores. -/
def memberWeighted (q₁ q₂ q₃ : K) : K :=
  (q₁ + q₂ + q₃) / 3

/-- Pairwise count-score concordance numerator. -/
def countScoreConcordance
    (n₁ n₂ n₃ : ℕ) (q₁ q₂ q₃ : K) : K :=
  ((n₁ : K) - (n₂ : K)) * (q₁ - q₂) +
    ((n₁ : K) - (n₃ : K)) * (q₁ - q₃) +
    ((n₂ : K) - (n₃ : K)) * (q₂ - q₃)

/-- Exact difference between the two aggregation maps. -/
theorem messageWeighted_sub_memberWeighted_eq_concordance
    (n₁ n₂ n₃ : ℕ) (q₁ q₂ q₃ : K)
    (hTotal : n₁ + n₂ + n₃ ≠ 0) :
    messageWeighted n₁ n₂ n₃ q₁ q₂ q₃ -
        memberWeighted q₁ q₂ q₃ =
      countScoreConcordance n₁ n₂ n₃ q₁ q₂ q₃ /
        (3 * ((n₁ : K) + (n₂ : K) + (n₃ : K))) := by
  have hCount : (n₁ : K) + (n₂ : K) + (n₃ : K) ≠ 0 := by
    intro hZero
    apply hTotal
    exact_mod_cast hZero
  have hThree : (3 : K) ≠ 0 := by
    norm_num
  unfold messageWeighted memberWeighted countScoreConcordance
  field_simp [hCount, hThree]
  ring

/-- The two aggregations agree exactly when the pairwise count-score
concordance numerator vanishes. -/
theorem messageWeighted_eq_memberWeighted_iff_concordance_eq_zero
    (n₁ n₂ n₃ : ℕ) (q₁ q₂ q₃ : K)
    (hTotal : n₁ + n₂ + n₃ ≠ 0) :
    messageWeighted n₁ n₂ n₃ q₁ q₂ q₃ =
        memberWeighted q₁ q₂ q₃ ↔
      countScoreConcordance n₁ n₂ n₃ q₁ q₂ q₃ = 0 := by
  have hCount : (n₁ : K) + (n₂ : K) + (n₃ : K) ≠ 0 := by
    intro hZero
    apply hTotal
    exact_mod_cast hZero
  have hDen : (3 : K) *
      ((n₁ : K) + (n₂ : K) + (n₃ : K)) ≠ 0 :=
    mul_ne_zero (by norm_num) hCount
  constructor
  · intro hEq
    have hDiff :
        messageWeighted n₁ n₂ n₃ q₁ q₂ q₃ -
          memberWeighted q₁ q₂ q₃ = 0 :=
      sub_eq_zero.mpr hEq
    rw [messageWeighted_sub_memberWeighted_eq_concordance
      n₁ n₂ n₃ q₁ q₂ q₃ hTotal] at hDiff
    exact (div_eq_zero_iff).mp hDiff |>.resolve_right hDen
  · intro hZero
    have hDiff :
        messageWeighted n₁ n₂ n₃ q₁ q₂ q₃ -
          memberWeighted q₁ q₂ q₃ = 0 := by
      rw [messageWeighted_sub_memberWeighted_eq_concordance
        n₁ n₂ n₃ q₁ q₂ q₃ hTotal]
      simp [hZero]
    exact sub_eq_zero.mp hDiff

/-- Equal message counts are sufficient for agreement when the total is
nonzero; they are not necessary. -/
theorem equal_counts_suffice
    (n₁ n₂ n₃ : ℕ) (q₁ q₂ q₃ : K)
    (h12 : n₁ = n₂) (h13 : n₁ = n₃)
    (hTotal : n₁ + n₂ + n₃ ≠ 0) :
    messageWeighted n₁ n₂ n₃ q₁ q₂ q₃ =
      memberWeighted q₁ q₂ q₃ := by
  apply (messageWeighted_eq_memberWeighted_iff_concordance_eq_zero
    n₁ n₂ n₃ q₁ q₂ q₃ hTotal).2
  simp [countScoreConcordance, h12, h13]

/-! Concrete rational executions are algebra checks only, not study data. -/

#eval messageWeighted (K := ℚ) 1 2 4 1 2 3
#eval memberWeighted (K := ℚ) 1 2 3
#eval countScoreConcordance (K := ℚ) 1 2 4 1 2 3
#eval messageWeighted (K := ℚ) 1 2 4 2 2 2
#eval memberWeighted (K := ℚ) 2 2 2

example :
    messageWeighted (K := ℚ) 1 2 4 2 2 2 =
      memberWeighted (K := ℚ) 2 2 2 := by
  norm_num [messageWeighted, memberWeighted]

#print axioms messageWeighted_sub_memberWeighted_eq_concordance
#print axioms messageWeighted_eq_memberWeighted_iff_concordance_eq_zero
#print axioms equal_counts_suffice

end HsHVerification.RavelGroupAggregationIdentity
