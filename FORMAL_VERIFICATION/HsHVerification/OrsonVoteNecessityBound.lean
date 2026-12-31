import Mathlib

/-!
# A conditional lower bound on vote necessity

Source: Rogoza, "Do LLM Debaters Mention the Votes That Change Their Answers?"
(arXiv:2612.37633v1, 2026-12-22), §3.2.

The paper's lower bound is a probability inequality over potential outcomes.
This module formalizes the conditional algebra only. It does not estimate
the probabilities, establish comparability of replay conditions, identify
individual counterfactuals, validate the paper's sampling design, or infer
a causal mechanism from a group-level bound.
-/

namespace HsHVerification.OrsonVoteNecessityBound

/-- Lower bound on the fraction of adoptions under peer votes that would
    not have occurred without the vote message. -/
noncomputable def necessityLowerBound (p0 pv : ℝ) : ℝ :=
  max 0 (1 - p0 / pv)

/-- Let p0 be the adoption probability without votes, pv the adoption
    probability with votes, and p11 the joint probability of adoption
    under both conditions. If pv is positive and p11 is bounded by the
    no-vote marginal p0, then the necessity share among vote-condition
    adoptions is at least max(0, 1 - p0/pv).

    This is a marginal-probability bound, not identification of which
    individual decisions required the votes. -/
theorem necessity_lower_bound_from_joint
    (p0 pv p11 : ℝ)
    (hpv : 0 < pv)
    (hp11p0 : p11 ≤ p0)
    (hp11pv : p11 ≤ pv) :
    necessityLowerBound p0 pv ≤ (pv - p11) / pv := by
  have hrewrite : 1 - p0 / pv = (pv - p0) / pv := by
    field_simp [ne_of_gt hpv]
  have hnum : (pv - p0) / pv ≤ (pv - p11) / pv :=
    div_le_div_of_nonneg_right (by linarith) (le_of_lt hpv)
  have hzero : 0 ≤ (pv - p11) / pv :=
    div_nonneg (by linarith) (le_of_lt hpv)
  unfold necessityLowerBound
  rw [hrewrite]
  exact max_le_iff.mpr ⟨hzero, hnum⟩

#print axioms necessity_lower_bound_from_joint

end HsHVerification.OrsonVoteNecessityBound
