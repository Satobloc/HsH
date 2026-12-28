import Mathlib

/-!
# Verification-aware peer-belief drift: algebraic core

Assistant reconstruction of the scalar reduction in Theorem 1 of
Zhang, Chen, Hu & Chen, "Consensus Without Verification: When Does
Multi-Agent Debate Outperform Majority Voting?" arXiv:2612.20577v1
(2026-12-13), pp. 4–5.

Let p be the current agent's belief in the correct answer, q the mean
peer belief, r the expected correct-evidence recovery per incorrect
peer response, h the expected correct-evidence loss per correct peer
response, w the update strength, d the number of peer responses, and
S the pre-update total evidence.

This module formalizes only the scalar algebraic reduction
  Δp = (w*d)/(S+w*d) * ((q-p) + r*(1-q) - h*q)
and its positive-drift condition, over an arbitrary linearly ordered
field. A rational #eval below is an executable exact instance.

It does NOT formalize the Dirichlet conditional-expectation derivation,
verify the source-to-model translation, or establish that any measured
LLM group satisfies the assumptions. No experiment or model output is
represented here.
-/

namespace HsHVerification.OrsonDebateBeliefDrift

/-- Expected correct-evidence mass per peer response under the
    paper's two conditional cases: recovery from an incorrect response,
    and retention after a correct response. -/
def expectedCorrectEvidence {α : Type*} [Field α] [LinearOrder α] [IsStrictOrderedRing α]
    (q recovery loss : α) : α :=
  q * (1 - loss) + (1 - q) * recovery

/-- Scalar one-round belief drift under the verification-aware update. -/
def verificationAwareDrift {α : Type*} [Field α] [LinearOrder α] [IsStrictOrderedRing α]
    (p q recovery loss weight degree totalEvidence : α) : α :=
  (weight * degree) / (totalEvidence + weight * degree) *
    (expectedCorrectEvidence q recovery loss - p)

/-- Expand the expected peer evidence into social aggregation,
    correction inflow, and correct-evidence loss. -/
theorem peer_evidence_decomposition {α : Type*} [Field α] [LinearOrder α] [IsStrictOrderedRing α]
    (p q recovery loss : α) :
    expectedCorrectEvidence q recovery loss - p =
      (q - p) + recovery * (1 - q) - loss * q := by
  unfold expectedCorrectEvidence
  ring

/-- With positive pre-update evidence and positive update mass,
    positive belief drift is equivalent to correction inflow minus
    correct-evidence loss exceeding the adverse social-aggregation gap.

    This is the exact scalar inequality stated after Theorem 1 in the
    cited paper. -/
theorem positive_drift_iff_verification_condition
    {α : Type*} [Field α] [LinearOrder α] [IsStrictOrderedRing α]
    (p q recovery loss weight degree totalEvidence : α)
    (hEvidence : 0 < totalEvidence)
    (hUpdate : 0 < weight * degree) :
    0 < verificationAwareDrift
      p q recovery loss weight degree totalEvidence ↔
      recovery * (1 - q) - loss * q > p - q := by
  unfold verificationAwareDrift
  have hDenominator : 0 < totalEvidence + weight * degree :=
    add_pos hEvidence hUpdate
  have hFactor :
      0 < (weight * degree) / (totalEvidence + weight * degree) :=
    div_pos hUpdate hDenominator
  rw [mul_pos_iff_of_pos_left hFactor]
  rw [peer_evidence_decomposition]
  constructor <;> intro h <;> linarith

/-- With no content-sensitive recovery or loss, positive drift follows
    the difference between peer mean belief and the current belief.
    This is social aggregation, not a truth-directed guarantee. -/
theorem no_verification_drift_follows_peer_mean
    {α : Type*} [Field α] [LinearOrder α] [IsStrictOrderedRing α]
    (p q weight degree totalEvidence : α)
    (hEvidence : 0 < totalEvidence)
    (hUpdate : 0 < weight * degree) :
    0 < verificationAwareDrift
      p q 0 0 weight degree totalEvidence ↔ q > p := by
  have h := positive_drift_iff_verification_condition
    p q 0 0 weight degree totalEvidence hEvidence hUpdate
  constructor
  · intro hpos
    have hcondition := h.mp hpos
    linarith
  · intro hpeer
    have hcondition : 0 * (1 - q) - 0 * q > p - q := by
      linarith
    exact h.mpr hcondition

/-- Exact rational execution example for the scalar formula:
    p=2/5, q=3/5, recovery=1/2, loss=1/10,
    weight=1, degree=4, total evidence=10. -/
#eval verificationAwareDrift (α := ℚ) (2/5) (3/5) (1/2) (1/10) 1 4 10

#print axioms peer_evidence_decomposition
#print axioms positive_drift_iff_verification_condition
#print axioms no_verification_drift_follows_peer_mean

end HsHVerification.OrsonDebateBeliefDrift
