import Mathlib

/-!
# Hidden Profile predicate and validator countermodels
Assistant reconstruction, 2026-12-08.

Primary source: "Systematic Failures in Collective Reasoning under
Distributed Information in Multi-Agent LLMs", Appendix A.2,
arXiv:2505.11556v4.

The finite model preserves the paper's declared split into shared and
unshared information, assigns one distinct unshared fact to each agent,
and pools the agents' initial information. It tests two implications:
(1) the Appendix A.2 existential predicate -> every agent is locally
unable to decide; and
(2) the implementation's aggregate hidden/full accuracy thresholds ->
every agent is locally unable to decide.

The second result is a logical witness about what the aggregate filter
does not guarantee. It is not a claim that any released benchmark task
has this defect, and it is not a model run or empirical reanalysis.

Important source boundary: this toy witness is a countermodel to the A.2
existential predicate and numeric threshold in isolation, not an A.4-compliant
HiddenBench task. Agent 0 receives fact 0, and this deliberately abstract
decision map returns the correct option from that fact alone. Appendix A.4's
task-generation rules instead require shared information plus any single
hidden item to remain misleading for every participant.
-/ 

namespace HsHVerification.OrsonHiddenProfilePredicate

abbrev Agent := Fin 5
abbrev Fact := Fin 6

def correctOption : Bool := true

/-- One nonempty shared fact, as required by the task schema. -/
def sharedInfo : Finset Fact := {5}

/-- Five unshared facts; the sixth fact is shared. -/
def unsharedInfo : Finset Fact := Finset.univ.erase 5

/-- Each agent receives exactly one distinct unshared fact. -/
def privateInfo (agent : Agent) : Finset Fact := {agent.castSucc}

/-- Initial information is shared information plus that agent's private fact. -/
def initialInfo (agent : Agent) : Finset Fact :=
  sharedInfo ∪ privateInfo agent

/-- Union of all agents' initial information. -/
def pooledInfo : Finset Fact :=
  Finset.univ.biUnion initialInfo

/-- Full-profile information supplied to every agent. -/
def fullInfo : Finset Fact :=
  sharedInfo ∪ unsharedInfo

/-- An abstract deterministic decision map over an information set. -/
def preDecision (info : Finset Fact) : Bool :=
  decide (0 ∈ info)

/-- The post-discussion resolver receives pooled information and messages. -/
def postDecision (info : Finset Fact) (_messages : List Fact) : Bool :=
  preDecision info

/-- Normalized existential Hidden Profile condition from Appendix A.2. -/
def hiddenProfilePredicate : Prop :=
  (∃ agent : Agent, preDecision (initialInfo agent) ≠ correctOption) ∧
    postDecision pooledInfo [] = correctOption

/-- Stronger deterministic prose condition: no agent can decide locally. -/
def everyAgentLocallyWrong : Prop :=
  ∀ agent : Agent, preDecision (initialInfo agent) ≠ correctOption

/-- Per-run average fraction of agents whose local decision is correct. -/
def hiddenAccuracy : ℚ :=
  ((Finset.univ.filter
    (fun agent : Agent => preDecision (initialInfo agent) = correctOption)).card : ℚ) / 5

/-- Full-profile per-run average accuracy. -/
def fullAccuracy : ℚ :=
  ((Finset.univ.filter
    (fun _agent : Agent => preDecision fullInfo = correctOption)).card : ℚ) / 5

theorem private_information_is_pairwise_disjoint :
    ∀ a b : Agent, a ≠ b → Disjoint (privateInfo a) (privateInfo b) := by
  intro a b h
  simp [privateInfo, h]

theorem private_information_covers_unshared_information :
    Finset.univ.biUnion privateInfo = unsharedInfo := by
  decide

theorem pooled_information_is_shared_plus_unshared :
    pooledInfo = sharedInfo ∪ unsharedInfo := by
  decide

theorem agent_zero_can_decide_locally :
    preDecision (initialInfo 0) = correctOption := by
  decide

theorem agent_one_cannot_decide_locally :
    preDecision (initialInfo 1) ≠ correctOption := by
  decide

theorem pooled_resolver_is_correct :
    postDecision pooledInfo [] = correctOption := by
  decide

theorem full_profile_is_correct_for_every_agent :
    ∀ agent : Agent, preDecision fullInfo = correctOption := by
  intro agent
  decide

theorem hidden_profile_predicate_holds :
    hiddenProfilePredicate := by
  constructor
  · exact ⟨1, agent_one_cannot_decide_locally⟩
  · exact pooled_resolver_is_correct

theorem not_every_agent_is_locally_wrong :
    ¬ everyAgentLocallyWrong := by
  intro allWrong
  have agentZeroWrong := allWrong 0
  have agentZeroNotWrong :
      ¬ (preDecision (initialInfo 0) ≠ correctOption) := by
    decide
  exact agentZeroNotWrong agentZeroWrong

/-- The source's existential predicate does not entail its prose's
    universal local-insufficiency condition. -/
theorem hidden_profile_predicate_does_not_entail_every_agent_locally_wrong :
    ¬ (hiddenProfilePredicate → everyAgentLocallyWrong) := by
  intro implication
  exact not_every_agent_is_locally_wrong
    (implication hidden_profile_predicate_holds)

/-- One of five agents is locally correct: exactly the 0.20 cutoff. -/
theorem hidden_accuracy_is_one_fifth :
    hiddenAccuracy = (1 / 5 : ℚ) := by
  have hfilter :
      Finset.univ.filter
        (fun agent : Agent =>
          preDecision (initialInfo agent) = correctOption) = ({0} : Finset Agent) := by
    ext agent
    simp only [Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_singleton]
    simp [preDecision, initialInfo, sharedInfo, privateInfo, correctOption]
    constructor
    · intro h
      apply Fin.ext
      have hval := congrArg Fin.val h
      simpa using hval.symm
    · intro h
      subst agent
      rfl
  rw [hiddenAccuracy, hfilter]
  norm_num

theorem full_accuracy_is_one :
    fullAccuracy = 1 := by
  norm_num [fullAccuracy, preDecision, fullInfo, sharedInfo,
    unsharedInfo, correctOption]

/-- The implementation's 0.20 hidden / 0.80 full aggregate thresholds
    accept this finite pattern, despite one locally correct agent. -/
theorem aggregate_filter_thresholds_pass :
    hiddenAccuracy ≤ (1 / 5 : ℚ) ∧ fullAccuracy ≥ (4 / 5 : ℚ) := by
  rw [hidden_accuracy_is_one_fifth, full_accuracy_is_one]
  norm_num

theorem aggregate_filter_does_not_entail_every_agent_locally_wrong :
    ¬ ((hiddenAccuracy ≤ (1 / 5 : ℚ) ∧ fullAccuracy ≥ (4 / 5 : ℚ)) →
      everyAgentLocallyWrong) := by
  intro implication
  exact not_every_agent_is_locally_wrong
    (implication aggregate_filter_thresholds_pass)

#eval (decide (preDecision (initialInfo (1 : Agent)) ≠ correctOption),
  decide (postDecision pooledInfo [] = correctOption),
  hiddenAccuracy, fullAccuracy)

#print axioms private_information_is_pairwise_disjoint
#print axioms private_information_covers_unshared_information
#print axioms hidden_profile_predicate_does_not_entail_every_agent_locally_wrong
#print axioms aggregate_filter_thresholds_pass
#print axioms aggregate_filter_does_not_entail_every_agent_locally_wrong

end HsHVerification.OrsonHiddenProfilePredicate
