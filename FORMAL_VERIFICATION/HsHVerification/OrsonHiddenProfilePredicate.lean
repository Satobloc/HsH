import Mathlib

/-!
# Hidden Profile predicate counterexample
Assistant reconstruction, 2026-12-08.

Source: Li, Naito & Shirado, "Systematic Failures in Collective Reasoning
under Distributed Information in Multi-Agent LLMs", ICML 2026,
Appendix A.2 (arXiv:2505.11556v4).

The normalized source predicate requires that at least one agent's
pre-discussion decision is wrong while a pooled resolver returns the
correct option. This finite model shows that the predicate does not
entail that every agent's local decision is wrong.

This is a logical counterexample to an implication between the
formalized predicates. It is not benchmark data, a reproduction,
or evidence about any model's cognition.
-/

namespace HsHVerification.OrsonHiddenProfilePredicate

abbrev Agent := Fin 2

def correctOption : Bool := true

/-- Agent 0 already selects the correct option; agent 1 does not. -/
def localDecision (agent : Agent) : Bool :=
  if agent.val = 0 then true else false

/-- The pooled resolver returns the correct option. -/
def pooledDecision : Bool := true

/-- Normalized existential Hidden Profile condition from Appendix A.2. -/
def hiddenProfilePredicate : Prop :=
  (∃ agent : Agent, localDecision agent ≠ correctOption) ∧
    pooledDecision = correctOption

/-- Stronger deterministic local-insufficiency condition. -/
def everyAgentLocallyWrong : Prop :=
  ∀ agent : Agent, localDecision agent ≠ correctOption

theorem hidden_profile_predicate_holds :
    hiddenProfilePredicate := by
  constructor
  · exact ⟨1, by decide⟩
  · rfl

theorem hidden_profile_does_not_entail_every_agent_wrong :
    ¬ (hiddenProfilePredicate → everyAgentLocallyWrong) := by
  intro implication
  have allWrong : everyAgentLocallyWrong :=
    implication hidden_profile_predicate_holds
  have agentZeroWrong := allWrong 0
  have agentZeroNotWrong :
      ¬ (localDecision 0 ≠ correctOption) := by
    decide
  exact agentZeroNotWrong agentZeroWrong

theorem countermodel :
    hiddenProfilePredicate ∧ ¬ everyAgentLocallyWrong := by
  constructor
  · exact hidden_profile_predicate_holds
  · intro allWrong
    have agentZeroWrong := allWrong 0
    have agentZeroNotWrong :
        ¬ (localDecision 0 ≠ correctOption) := by
      decide
    exact agentZeroNotWrong agentZeroWrong

#eval (hiddenProfilePredicate, everyAgentLocallyWrong)

#print axioms hidden_profile_predicate_holds
#print axioms hidden_profile_does_not_entail_every_agent_wrong
#print axioms countermodel

end HsHVerification.OrsonHiddenProfilePredicate
